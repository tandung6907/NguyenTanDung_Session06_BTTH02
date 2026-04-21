use homework_ss6;

create table employees_2(
	empid			int primary key,
    fullname		varchar(255),
    department		varchar(255)
);

insert into employees_2 (empid, fullname, department) 
values
	(101, 'Nguyễn Văn Tuấn', 'IT'),
	(102, 'Trần Mai Phương', 'IT'),
	(103, 'Lê Quốc Bảo', 'Sales'),
	(104, 'Phạm Hải Yến', 'Sales'),
	(105, 'Hoàng Minh Trí', 'Sales'),
	(106, 'Đặng Thị Hoa', 'Marketing'),
	(107, 'Vũ Trọng Phụng', NULL);
    
-- Bước 1 - Đếm số lượng theo nhóm:
-- Viết câu lệnh SELECT lấy ra cột Department và sử dụng hàm COUNT để đếm tổng số nhân viên
-- Sử dụng mệnh đề GROUP BY để nhóm dữ liệu theo cột phòng ban.
-- Đặt định danh (Alias) cho cột đếm số lượng là TotalEmployees.
select 
	department,
	count(*) 		as totalemployees
from employees_2
group by department;

-- Bước 2 - Lọc dữ liệu rỗng (Dùng WHERE):
-- Bổ sung mệnh đề WHERE, sử dụng điều kiện IS NOT NULL đối với cột để loại bỏ nhân viên chưa được phân phòng ban.
select 
	department,
	count(*) 		as totalemployees
from employees_2
where department is not null
group by department;

-- Bước 3 - Lọc dữ liệu nhóm (Dùng HAVING):
-- Bổ sung mệnh đề HAVING, để thiết lập điều kiện chỉ lấy ra những phòng ban có số lượng nhân viên lớn hơn hoặc bằng 2 (TotalEmployees >= 2)
select 
	department,
	count(*) 		as totalemployees
from employees_2
group by department
having (totalemployees >= 2);