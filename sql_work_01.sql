-- 실순서3. SELECT > 사번, 성명, 급여, 입사일자, 이메일주소를 출력하시오.
SELECT employee_id, first_name, last_name, salary, hire_date, email
  FROM employees -- 실순서1. FROM
 WHERE salary >= 10000 -- 실순서2. WHERE > 급여가 10000이상이어야합니다
   AND commission_pct IS NOT NULL  -- 커미션지급대상이어야합니다. NULL 빈칸을 뜻해서 IS NOT NULL 빈칸이 아니다 뜻
   AND (department_id = 80 OR 100)  -- 부서가 80이거나 100이어야 합니다.
   AND manager_id IS NOT NULL -- 그리고 관리자가 있어야 합니다. NULL 빈칸을 뜻해서 IS NOT NULL 빈칸이 아니다 뜻
   AND job_id LIKE 'P%' -- 직무가 'P'로 시작되는 직무여야 합니다. LIKE 'P%' 'P'로 시작하는 모든 문자열을 의미
 ORDER BY hire_date ASC; -- 입사일자가 빠른 순서로 '정렬 = ORDER BY' 합니다. ASC 오름차순
