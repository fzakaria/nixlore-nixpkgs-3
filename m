From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] elfutils: grab two patches from upstream towards fixing backtrace test
Date: Fri, 16 Nov 2018 14:18:11 +0000
Message-ID: <50456.patch.5f24dd0f7f61@nixpkgs.nixlore.dev>
In-Reply-To: <50456@nixpkgs.nixlore.dev>
References: <50456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50456/commits/5f24dd0f7f6128a3c59d34fb178433e9e11eff1c
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/elfutils/backtrace-test-fix.patch    | 46 +++++++++++++
 .../elfutils/backtrace-test-touchup.patch     | 64 +++++++++++++++++++
 .../tools/misc/elfutils/default.nix           |  2 +
 3 files changed, 112 insertions(+)
 create mode 100644 pkgs/development/tools/misc/elfutils/backtrace-test-fix.patch
 create mode 100644 pkgs/development/tools/misc/elfutils/backtrace-test-touchup.patch

diff --git a/pkgs/development/tools/misc/elfutils/backtrace-test-fix.patch b/pkgs/development/tools/misc/elfutils/backtrace-test-fix.patch
new file mode 100644
index 000000000000..7ac81d35edca
--- /dev/null
+++ b/pkgs/development/tools/misc/elfutils/backtrace-test-fix.patch
@@ -0,0 +1,46 @@
+From 628b4a93c6863b9982d817db6acaacbc4e116453 Mon Sep 17 00:00:00 2001
+From: Mark Wielaard <mark@klomp.org>
+Date: Wed, 21 Nov 2018 20:07:14 +0100
+Subject: [PATCH] tests: Call test_cleanup in backtrace-subr.sh
+ check_unsupported.
+
+We want to make sure all (temporary) test files are cleaned up even when
+we exit 77 to skip the testcase.
+
+https://sourceware.org/bugzilla/show_bug.cgi?id=23901
+
+Tested-by: Kurt Roeckx <kurt@roeckx.be>
+Signed-off-by: Mark Wielaard <mark@klomp.org>
+---
+ tests/ChangeLog         | 5 +++++
+ tests/backtrace-subr.sh | 1 +
+ 2 files changed, 6 insertions(+)
+
+diff --git a/tests/ChangeLog b/tests/ChangeLog
+index 08358d29..f6b0a672 100644
+--- a/tests/ChangeLog
++++ b/tests/ChangeLog
+@@ -1,3 +1,8 @@
++2018-11-21  Mark Wielaard  <mark@klomp.org>
++
++	* backtrace-subr.sh (check_unsupported): Call test_cleanup before
++	exit.
++
+ 2018-11-17  Mark Wielaard  <mark@klomp.org>
+ 
+ 	* run-strip-version.sh: New test.
+diff --git a/tests/backtrace-subr.sh b/tests/backtrace-subr.sh
+index ff42c6ff..53c719df 100644
+--- a/tests/backtrace-subr.sh
++++ b/tests/backtrace-subr.sh
+@@ -85,6 +85,7 @@ check_unsupported()
+   testname=$2
+   if grep -q ': Unwinding not supported for this architecture$' $err; then
+     echo >&2 $testname: arch not supported
++    test_cleanup
+     exit 77
+   fi
+ }
+-- 
+2.20.1
+
diff --git a/pkgs/development/tools/misc/elfutils/backtrace-test-touchup.patch b/pkgs/development/tools/misc/elfutils/backtrace-test-touchup.patch
new file mode 100644
index 000000000000..b77fdd1e1abd
--- /dev/null
+++ b/pkgs/development/tools/misc/elfutils/backtrace-test-touchup.patch
@@ -0,0 +1,64 @@
+From 63160fceaaac2f9bd13da7abf929907a5f723aab Mon Sep 17 00:00:00 2001
+From: Mark Wielaard <mark@klomp.org>
+Date: Wed, 28 Nov 2018 13:58:31 +0100
+Subject: [PATCH] tests: Improve backtrace-data SKIP message.
+
+The backtrace-data testcase is x86_64 linux only because it uses its
+own set_initial_registers and scans its own /proc/pid/maps file.
+The SKIP message it gave on other platforms was misleading. It said
+"Unwinding not supported for this architecture". Change it to
+"x86_64 linux only test" to be less confusing.
+
+Signed-off-by: Mark Wielaard <mark@klomp.org>
+---
+ tests/ChangeLog             | 5 +++++
+ tests/backtrace-data.c      | 2 +-
+ tests/run-backtrace-data.sh | 6 +++++-
+ 3 files changed, 11 insertions(+), 2 deletions(-)
+
+diff --git a/tests/ChangeLog b/tests/ChangeLog
+index f6b0a672..225a51d5 100644
+--- a/tests/ChangeLog
++++ b/tests/ChangeLog
+@@ -1,3 +1,8 @@
++2018-11-28  Mark Wielaard  <mark@klomp.org>
++
++	* backtrace-data.c (main): Improve error message.
++	* run-backtrace-data.sh: Skip exit 77 return.
++
+ 2018-11-21  Mark Wielaard  <mark@klomp.org>
+ 
+ 	* backtrace-subr.sh (check_unsupported): Call test_cleanup before
+diff --git a/tests/backtrace-data.c b/tests/backtrace-data.c
+index 67ecd475..3a91c664 100644
+--- a/tests/backtrace-data.c
++++ b/tests/backtrace-data.c
+@@ -47,7 +47,7 @@
+ int
+ main (int argc __attribute__ ((unused)), char **argv)
+ {
+-  fprintf (stderr, "%s: Unwinding not supported for this architecture\n",
++  fprintf (stderr, "%s: x86_64 linux only test\n",
+           argv[0]);
+   return 77;
+ }
+diff --git a/tests/run-backtrace-data.sh b/tests/run-backtrace-data.sh
+index 34a4f01d..3062c304 100755
+--- a/tests/run-backtrace-data.sh
++++ b/tests/run-backtrace-data.sh
+@@ -22,7 +22,11 @@
+ unset VALGRIND_CMD
+ 
+ tempfiles data.{bt,err}
+-(set +ex; testrun ${abs_builddir}/backtrace-data 1>data.bt 2>data.err; true)
++(set +ex;
++ testrun ${abs_builddir}/backtrace-data 1>data.bt 2>data.err;
++ if test $? == 77; then cat data.{bt,err}; exit 77; fi
++ true)
++
+ cat data.{bt,err}
+ check_unsupported data.err data
+ check_all data.{bt,err} data
+-- 
+2.20.1
+
diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
index 9dfb6f6a78aa..fddd44fe1bf9 100644
--- a/pkgs/development/tools/misc/elfutils/default.nix
+++ b/pkgs/development/tools/misc/elfutils/default.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
       sha256 = "06gmpp0mi0i82gi5qpl33a9jai3048s19rd4j9y3crixb3cqbpdh";
       extraPrefix = "";
     })
+    ./backtrace-test-fix.patch
+    ./backtrace-test-touchup.patch
   ];
 
   postPatch = ''
