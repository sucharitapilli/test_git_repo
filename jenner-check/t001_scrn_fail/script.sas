/* sample SDTM DM standing in for the external kass library */
data work.dm;
length USUBJID $12 ARM $20;
input USUBJID $ ARM & $20.;
datalines;
001-001  SCREEN FAILURE
001-002  TREATMENT A
001-003  SCREEN FAILURE
001-004  PLACEBO
001-005  TREATMENT A
;
run;

libname kass (work);

libname base_data (work);

/* Uploading the data to the project */

data base_data.scrn_fail;
set kass.dm;
if ARM="SCREEN FAILURE";
run;

proc print data=base_data.scrn_fail; run;
