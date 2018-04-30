From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 2.4.15 -> 3.1-1
Date: Mon, 30 Apr 2018 16:47:49 +0000
Message-ID: <39616.c385457832@nixpkgs.nixlore.dev>
In-Reply-To: <39616@nixpkgs.nixlore.dev>
References: <39616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39616#issuecomment-385457832
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Detailed results of the above 9 failed tests:
```
=== RUN test-gnc-timezone ===
Running main() from gtest_main.cc
[==========] Running 9 tests from 1 test case.
[----------] Global test environment set-up.
[----------] 9 tests from gnc_timezone_constructors
[ RUN      ] gnc_timezone_constructors.test_default_constructor
[       OK ] gnc_timezone_constructors.test_default_constructor (0 ms)
[ RUN      ] gnc_timezone_constructors.test_pacific_time_constructor
/home/mnacamura/repos/nixpkgs/pkgs/applications/office/gnucash/gnucash-3.1/libgnucash/engine/test/gtest-gnc-timezone.cpp:54: Failure
Value of: tz->std_zone_abbrev() == "PST"
  Actual: false
Expected: true
/home/mnacamura/repos/nixpkgs/pkgs/applications/office/gnucash/gnucash-3.1/libgnucash/engine/test/gtest-gnc-timezone.cpp:55: Failure
Value of: tz->dst_zone_abbrev() == "PDT"
  Actual: false
Expected: true
/home/mnacamura/repos/nixpkgs/pkgs/applications/office/gnucash/gnucash-3.1/libgnucash/engine/test/gtest-gnc-timezone.cpp:57: Failure
      Expected: -8
To be equal to: tz->base_utc_offset().hours()
      Which is: 9
/home/mnacamura/repos/nixpkgs/pkgs/applications/office/gnucash/gnucash-3.1/libgnucash/engine/test/gtest-gnc-timezone.cpp:59: Failure
      Expected: -7
To be equal to: dst_offset.hours()
      Which is: 9
unknown file: Failure
C++ exception with description "Year is out of valid range: 1400..10000" thrown in the test body.
[  FAILED  ] gnc_timezone_constructors.test_pacific_time_constructor (0 ms)
[ RUN      ] gnc_timezone_constructors.test_posix_timezone
[       OK ] gnc_timezone_constructors.test_posix_timezone (0 ms)
[ RUN      ] gnc_timezone_constructors.test_gmt_timezone
[       OK ] gnc_timezone_constructors.test_gmt_timezone (0 ms)
[ RUN      ] gnc_timezone_constructors.test_GMT_plus_7_timezone
/home/mnacamura/repos/nixpkgs/pkgs/applications/office/gnucash/gnucash-3.1/libgnucash/engine/test/gtest-gnc-timezone.cpp:96: Failure
      Expected: tz->std_zone_abbrev()
      Which is: "JST"
To be equal to: "-07"

...

[  FAILED  ] gnc_timezone_constructors.test_IANA_Minsk_tz (5 ms)
[ RUN      ] gnc_timezone_constructors.test_bogus_time_constructor
[       OK ] gnc_timezone_constructors.test_bogus_time_constructor (0 ms)
[----------] 9 tests from gnc_timezone_constructors (24 ms total)

[----------] Global test environment tear-down
[==========] 9 tests from 1 test case ran. (24 ms total)
[  PASSED  ] 4 tests.
[  FAILED  ] 5 tests, listed below:
[  FAILED  ] gnc_timezone_constructors.test_pacific_time_constructor
[  FAILED  ] gnc_timezone_constructors.test_GMT_plus_7_timezone
[  FAILED  ] gnc_timezone_constructors.test_IANA_Belize_tz
[  FAILED  ] gnc_timezone_constructors.test_IANA_Perth_tz
[  FAILED  ] gnc_timezone_constructors.test_IANA_Minsk_tz

 5 FAILED TESTS

=== RUN test-load-c ===
<WARNING> (gnc.module) Could not locate module gnucash/foo interface v.0

=== RUN test-modsysver ===
  ok

=== RUN test-incompatdep ===
  ok

=== RUN test-agedver ===
<WARNING> (gnc.module) Could not locate module gnucash/agedver interface v.5
 failed

=== RUN test-gnc-module-swigged-c ===
./test.sh: line 6: ./bin/test-gnc-module-swigged-c: No such file or directory

=== RUN test-gnc-module-load-deps ===
./test.sh: line 6: ./bin/test-gnc-module-load-deps: No such file or directory

=== RUN test-gnc-module-scm-module ===
./test.sh: line 6: ./bin/test-gnc-module-scm-module: No such file or directory

=== RUN test-gnc-module-scm-multi ===
./test.sh: line 6: ./bin/test-gnc-module-scm-multi: No such file or directory
```
