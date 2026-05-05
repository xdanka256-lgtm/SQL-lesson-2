CREATE TABLE workshop_roster (
	roster_id INTEGER PRIMARY KEY,
	contact_email TEXT NOT NULL UNIQUE,
	display_name TEXT NOT NULL,
	wants_certificate INTEGER NOT NULL DEFAULT 0,
	start_date TEXT NOT NULL,
	last_activity TEXT NOT NULL,
	completion_score REAL CHECK (completion_score BETWEEN 0 AND 100),
	group_label TEXT NOT NULL DEFAULT 'starter'
);

INSERT INTO workshop_roster (
	roster_id,
	contact_email,
	display_name,
	wants_certificate,
	start_date,
	last_activity,
	completion_score,
	group_label
)
VALUES
(1,'mika@campus.com','Mika',1,'2026-04-01','2026-04-14 08:15:00',94.5,'advanced'),
(2,'matan@campus.com','Matan',1,'2026-04-05','2026-04-12 18:20:00',82.0,'advanced'),
(3,'nora@campus.com','Nora',0,'2026-04-07','2026-04-09 10:00:00',74.0,'starter'),
(4,'liam@campus.com','Liam',1,'2026-04-10','2026-04-15 07:45:00',88.0,'regular'),
(5,'dana@campus.com','Dana',0,'2026-04-11','2026-04-11 21:05:00',69.5,'starter');

SELECT *
FROM workshop_roster;

SELECT display_name, contact_email, completion_score
FROM workshop_roster;

SELECT * 
FROM workshop_roster
WHERE wants_certificate = 0
AND last_activity < '2026-04-10';

SELECT *
FROM workshop_roster
WHERE display_name LIKE 'm%'
AND contact_email LIKE 'm%';

SELECT *
FROM workshop_roster
WHERE completion_score < 85;

INSERT INTO workshop_roster (
	roster_id,
	contact_email,
	display_name,
	wants_certificate,
	start_date,
	last_activity,
	completion_score,
	group_label
)
VALUES (
6,'mika@campus.com','Mika 2',0,'2026-04-16','2026-04-16 07:00:25',72.0,'starter'
);
--- cant create the same mail more than once

INSERT INTO workshop_roster (
	roster_id,
	contact_email,
	display_name,
	wants_certificate,
	start_date,
	last_activity,
	completion_score,
	group_label
)
VALUES (
6,'daniel@campus.com','Daniel',0,'2026-04-18','2026-04-20 11:45:00',120,'advanced'
);
--- score between 0-100 blocks it
