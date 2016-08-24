From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Wed, 24 Aug 2016 04:03:26 +0000
Message-ID: <12895.c241951784@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-241951784
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated my `hardened-stdenv` branch to get hold of today's commit(s) (I was up to date with it yesterday) and the huge rebuild is failing at the `pcre` package with:
```
----->8------->8----

FAIL: pcre_jit_test
===================

Running JIT regression tests
  target CPU of SLJIT compiler: x86 64bit (little endian + unaligned)
  in  8 bit mode with UTF-8  enabled and ucp enabled:

8 bit: JIT compiler does not support: AbC
8 bit: Test should match: [1] 'AbC' @ 'AbAbC'
FAIL pcre_jit_test (exit status: 139)

FAIL: RunTest
=============


PCRE C library tests using test data from ./testdata
PCRE version 8.38 2015-11-23

---- Testing 8-bit library ----

Test 1: Main functionality (Compatible with Perl >= 5.10)
  OK
  OK with study
  OK with JIT study
Test 2: API, errors, internals, and non-Perl stuff (not UTF-8)
  OK
  OK with study
  OK with JIT study
Cannot test locale-specific features - none of the 'fr_FR', 'fr' or
'french' locales exist, or the "locale" command is not available
to check for them.

Test 4: UTF-8 support (Compatible with Perl >= 5.10)
  OK
  OK with study
  OK with JIT study
Test 5: API, internals, and non-Perl stuff for UTF-8 support
  OK
  OK with study
  OK with JIT study
Test 6: Unicode property support (Compatible with Perl >= 5.10)
  OK
  OK with study
  OK with JIT study
Test 7: API, internals, and non-Perl stuff for Unicode property support
  OK
  OK with study
  OK with JIT study
Test 8: DFA matching main functionality
  OK
  OK with study
Test 9: DFA matching with UTF-8
  OK
  OK with study
Test 10: DFA matching with Unicode properties
  OK
  OK with study
Test 11: Internal offsets and code size tests
  OK
  OK with study
Test 12: JIT-specific features (when JIT is available)
--- ./testdata/testoutput12 2015-09-02 08:53:57.000000000 +0000
+++ testtry 2016-08-24 03:59:09.652704792 +0000
@@ -9,7 +9,7 @@
 Need char = 'c'
 Subject length lower bound = 3
 No starting char list
-JIT study was successful
+JIT study was not successful

 /(?(?C1)(?=a)a)/S+I
 Capturing subpattern count = 0
@@ -46,7 +46,7 @@
 Need char = 'c'
 Subject length lower bound = 3
 No starting char list
-JIT study was successful
+JIT study was not successful
 Compiled pattern written to testsavedregex
 Study data written to testsavedregex

@@ -66,45 +66,45 @@

 /(?(R)a*(?1)|((?R))b)/S+
     aaaabcde
-Error -27 (JIT stack limit reached)
+Error -26 (nested recursion at the same subject position)

 /-- Test various compile modes --/ 

 /abcd/S++
     abcd
- 0: abcd (JIT)
+ 0: abcd
     xyz  
-No match (JIT)
+No match

 /abcd/S+
     abcd
- 0: abcd (JIT)
+ 0: abcd
     ab\P
-Partial match: ab (JIT)
+Partial match: ab
     ab\P\P
-Partial match: ab (JIT)
+Partial match: ab
     xyz
-No match (JIT)
+No match

 /abcd/S++
     abcd
- 0: abcd (JIT)
+ 0: abcd
     ab\P
-Partial match: ab (JIT)
+Partial match: ab
     ab\P\P
-Partial match: ab (JIT)
+Partial match: ab
     xyz
-No match (JIT)
+No match

 /abcd/S++1
     abcd
- 0: abcd (JIT)
+ 0: abcd
     ab\P
 Partial match: ab
     ab\P\P
 Partial match: ab
     xyz
-No match (JIT)
+No match
     xyz\P
 No match

@@ -112,7 +112,7 @@
     abcd
  0: abcd
     ab\P
-Partial match: ab (JIT)
+Partial match: ab
     ab\P\P
 Partial match: ab
     xyz
@@ -120,13 +120,13 @@

 /abcd/S++3
     abcd
- 0: abcd (JIT)
+ 0: abcd
     ab\P
-Partial match: ab (JIT)
+Partial match: ab
     ab\P\P
 Partial match: ab
     xyz
-No match (JIT)
+No match

 /abcd/S++4
     abcd
@@ -134,39 +134,39 @@
     ab\P
 Partial match: ab
     ab\P\P
-Partial match: ab (JIT)
+Partial match: ab
     xyz
 No match

 /abcd/S++5
     abcd
- 0: abcd (JIT)
+ 0: abcd
     ab\P
 Partial match: ab
     ab\P\P
-Partial match: ab (JIT)
+Partial match: ab
     xyz
-No match (JIT)
+No match

 /abcd/S++6
     abcd
  0: abcd
     ab\P
-Partial match: ab (JIT)
+Partial match: ab
     ab\P\P
-Partial match: ab (JIT)
+Partial match: ab
     xyz
 No match

 /abcd/S++7
     abcd
- 0: abcd (JIT)
+ 0: abcd
     ab\P
-Partial match: ab (JIT)
+Partial match: ab
     ab\P\P
-Partial match: ab (JIT)
+Partial match: ab
     xyz
-No match (JIT)
+No match

 /abcd/S++2I 
 Capturing subpattern count = 0
@@ -175,15 +175,15 @@
 Need char = 'd'
 Subject length lower bound = 4
 No starting char list
-JIT study was successful
+JIT study was not successful

 /(*NO_START_OPT)a(*:m)b/KS++
     a
-No match, mark = m (JIT)
+No match, mark = m

 /^12345678abcd/mS++
     12345678abcd
- 0: 12345678abcd (JIT)
+ 0: 12345678abcd

 /-- Test pattern compilation --/ 

FAIL RunTest (exit status: 1)

============================================================================
Testsuite summary for PCRE 8.38
============================================================================
# TOTAL: 3
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log
============================================================================
Makefile:2612: recipe for target 'test-suite.log' failed
make[3]: *** [test-suite.log] Error 1
make[3]: Leaving directory '/tmp/nix-build-pcre-8.38.drv-0/pcre-8.38'
Makefile:2718: recipe for target 'check-TESTS' failed
make[2]: *** [check-TESTS] Error 2
make[2]: Leaving directory '/tmp/nix-build-pcre-8.38.drv-0/pcre-8.38'
Makefile:2957: recipe for target 'check-am' failed
make[1]: *** [check-am] Error 2
make[1]: Leaving directory '/tmp/nix-build-pcre-8.38.drv-0/pcre-8.38'
Makefile:2960: recipe for target 'check' failed
make: *** [check] Error 2
gcc -DHAVE_CONFIG_H -I. -I../..  -DLOCALEDIR=\"/nix/store/xgrdpjxaavnrqqdbxkdpa2rlbbqw0dnv-xz-5.2.2/share/locale\" -I../../src/common -I../../src/liblzma/api -I../../lib  -pthread -fvisibility=hidden -Wall -Wextra -Wvla -Wformat=2 -Winit-self -Wmissing-include-dirs -Wstrict-aliasing -Wfloat-equal -Wundef -Wshadow -Wpointer-arith -Wbad-function-cast -Wwrite-strings -Wlogical-op -Waggregate-return -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-declarations -Wmissing-noreturn -Wredundant-decls -g -O2 -c -o xz-tuklib_open_stdxxx.o `test -f '../common/tuklib_open_stdxxx.c' || echo './'`../common/tuklib_open_stdxxx.c
builder for ‘/nix/store/xs41msw0gz3wb62k6px78nx4mn317g0k-pcre-8.38.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/84hrf7w9ga2jhk1rb2pmld4qcysjzdcq-gnugrep-2.25.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/53198hfgxgzik3ji7rfc9jx8p7w7b1np-stdenv.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/g37vl831cmj1qwzcz8ay1zym2ww934ay-nix-1.11.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/g37vl831cmj1qwzcz8ay1zym2ww934ay-nix-1.11.2.drv’ failed
```
I also get the following the my dmesg (I'm using a grsecurity kernel):
```
[Tue Aug 23 20:53:48 2016] grsec: denied resource overstep by requesting 4096 for RLIMIT_NOFILE against limit 4096 for /tmp/nix-build-patch-2.7.5.drv-0/patch-2.7.5/conftest[conftest:18810] uid/euid:30010/30010 gid/egid:30000/30000, parent /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/bash[bash:18809] uid/euid:30010/30010 gid/egid:30000/30000
[Tue Aug 23 20:53:48 2016] grsec: denied resource overstep by requesting 4294967295 for RLIMIT_NOFILE against limit 4096 for /tmp/nix-build-patch-2.7.5.drv-0/patch-2.7.5/conftest[conftest:18810] uid/euid:30010/30010 gid/egid:30000/30000, parent /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/bash[bash:18809] uid/euid:30010/30010 gid/egid:30000/30000
[Tue Aug 23 20:53:48 2016] grsec: denied resource overstep by requesting 4294967295 for RLIMIT_NOFILE against limit 4096 for /tmp/nix-build-patch-2.7.5.drv-0/patch-2.7.5/conftest[conftest:19209] uid/euid:30010/30010 gid/egid:30000/30000, parent /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/bash[bash:19207] uid/euid:30010/30010 gid/egid:30000/30000
[Tue Aug 23 20:53:48 2016] grsec: denied resource overstep by requesting 4096 for RLIMIT_NOFILE against limit 4096 for /tmp/nix-build-patch-2.7.5.drv-0/patch-2.7.5/conftest[conftest:19209] uid/euid:30010/30010 gid/egid:30000/30000, parent /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/bash[bash:19207] uid/euid:30010/30010 gid/egid:30000/30000
[Tue Aug 23 20:53:48 2016] grsec: denied resource overstep by requesting 4096 for RLIMIT_NOFILE against limit 4096 for /tmp/nix-build-patch-2.7.5.drv-0/patch-2.7.5/conftest[conftest:19589] uid/euid:30010/30010 gid/egid:30000/30000, parent /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/bash[bash:19588] uid/euid:30010/30010 gid/egid:30000/30000
[Tue Aug 23 20:53:56 2016] grsec: denied RWX mmap of <anonymous mapping> by /tmp/nix-build-pcre-8.38.drv-0/pcre-8.38/.libs/lt-pcre_jit_test[lt-pcre_jit_tes:28278] uid/euid:30003/30003 gid/egid:30000/30000, parent /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/bash[bash:28273] uid/euid:30003/30003 gid/egid:30000/30000
[Tue Aug 23 20:53:56 2016] lt-pcre_jit_tes[28278]: segfault at 28 ip 000003effca90148 sp 000003fe76b7a760 error 4 in libc-2.23.so[3effca1b000+198000]
[Tue Aug 23 20:53:56 2016] grsec: Segmentation fault occurred at 0000000000000028 in /tmp/nix-build-pcre-8.38.drv-0/pcre-8.38/.libs/lt-pcre_jit_test[lt-pcre_jit_tes:28278] uid/euid:30003/30003 gid/egid:30000/30000, parent /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/bash[bash:28273] uid/euid:30003/30003 gid/egid:30000/30000
[Tue Aug 23 20:53:56 2016] audit: type=1701 audit(1472010785.889:123): auid=4294967295 uid=30003 gid=30000 ses=4294967295 pid=28278 comm="lt-pcre_jit_tes" exe="/tmp/nix-build-pcre-8.38.drv-0/pcre-8.38/.libs/lt-pcre_jit_test" sig=11
```
This make sense to anyone here?
