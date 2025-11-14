Day 12 (15/11): NULL Values and IS NULL/IS NOT NULL

Topics: NULL handling, IS NULL, IS NOT NULL, COALESCE


## Practice Questions:

1. Find all weeks in services_weekly where no special event occurred.
2. Count how many records have null or empty event values.
3. List all services that had at least one week with a special event.


SELECT week FROM services_weekly WHERE event IS NULL OR LOWER(event) = 'none';

select count(*) from services_weekly where event is null or event= 'none';


select service,week from services_weekly where event is not null or event  != 'none';


-- Daily Challenge:

--**Question:** Analyze the event impact by comparing weeks with events vs weeks without events.
--: event status ('With Event' or 'No Event'), count of weeks, average patient satisfaction, and average staff morale.
--Order by average patient satisfaction descending



select
case
WHEN event IS NOT NULL AND LOWER(event) <> 'none' THEN 'With Event'
else 'No Event'
End as "event_status",
count(week)as week,avg(patient_satisfaction) as patient_satisfaction,avg(staff_morale)as avg_staff_morale 
from services_weekly 
group by event_status
order by patient_satisfaction desc;














SELECT
    CASE 
        WHEN event IS NOT NULL AND LOWER(event) <> 'none' THEN 'With Event'
        ELSE 'No Event'
    END AS event_status,
    COUNT(DISTINCT week) AS week_count,
    AVG(patient_satisfaction) AS avg_patient_satisfaction,
    AVG(staff_morale) AS avg_staff_morale
FROM 
    services_weekly
GROUP BY 
    event_status
ORDER BY 
    avg_patient_satisfaction DESC;























select
case
WHEN event IS NOT NULL AND LOWER(event) <> 'none' THEN 'With Event'
End as "event_status",
count(week)as week,avg(patient_satisfaction) as patient_satisfaction,avg(staff_morale)as avg_staff_morale 
from services_weekly 
group by event_status
order by patient_satisfaction desc;


















