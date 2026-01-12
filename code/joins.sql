CREATE DATABASE company;

CREATE TABLE team (
    team_id INT PRIMARY KEY,
    team_name VARCHAR(50)
);

CREATE TABLE staff (
    staff_id INT PRIMARY KEY,
    staff_name VARCHAR(50),
    team_id INT,
    experience INT
);

INSERT INTO team VALUES
(101, 'Analytics'),
(102, 'Cloud'),
(103, 'Security'),
(104, 'UI_UX');

INSERT INTO staff VALUES
(11, 'Yogesh', 101, 5),
(12, 'David', 102, 3),
(13, 'Bunty', 102, 4),
(14, 'Ritesh', NULL, 1);

SELECT * FROM staff;
SELECT * FROM team;

SELECT
    s.staff_id,
    s.staff_name,
    t.team_name
FROM staff s
INNER JOIN team t
ON s.team_id = t.team_id;

SELECT
    s.staff_id,
    s.staff_name,
    t.team_name
FROM staff s
LEFT JOIN team t
ON s.team_id = t.team_id;

SELECT
    s.staff_id,
    s.staff_name,
    t.team_name
FROM staff s
RIGHT JOIN team t
ON s.team_id = t.team_id;

SELECT
    s.staff_id,
    s.staff_name,
    t.team_name
FROM staff s
LEFT JOIN team t
ON s.team_id = t.team_id

UNION

SELECT
    s.staff_id,
    s.staff_name,
    t.team_name
FROM staff s
RIGHT JOIN team t
ON s.team_id = t.team_id;


USE company;
SHOW TABLES;

DESCRIBE staff;
DESCRIBE team;
SELECT COUNT(*) FROM team;
SELECT COUNT(*) FROM staff;




