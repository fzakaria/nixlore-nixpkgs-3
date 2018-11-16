From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] elfutils: drop Changelog portions of backtrace-test patches
Date: Fri, 16 Nov 2018 14:18:12 +0000
Message-ID: <50456.patch.07b3f9c828d3@nixpkgs.nixlore.dev>
In-Reply-To: <50456@nixpkgs.nixlore.dev>
References: <50456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50456/commits/07b3f9c828d3474aada2f8cee7db273d6ee332b8
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/elfutils/backtrace-test-fix.patch    | 13 -------------
 .../misc/elfutils/backtrace-test-touchup.patch      | 13 -------------
 2 files changed, 26 deletions(-)

diff --git a/pkgs/development/tools/misc/elfutils/backtrace-test-fix.patch b/pkgs/development/tools/misc/elfutils/backtrace-test-fix.patch
index 7ac81d35edca..22d1ef2e0604 100644
--- a/pkgs/development/tools/misc/elfutils/backtrace-test-fix.patch
+++ b/pkgs/development/tools/misc/elfutils/backtrace-test-fix.patch
@@ -16,19 +16,6 @@ Signed-off-by: Mark Wielaard <mark@klomp.org>
  tests/backtrace-subr.sh | 1 +
  2 files changed, 6 insertions(+)
 
-diff --git a/tests/ChangeLog b/tests/ChangeLog
-index 08358d29..f6b0a672 100644
---- a/tests/ChangeLog
-+++ b/tests/ChangeLog
-@@ -1,3 +1,8 @@
-+2018-11-21  Mark Wielaard  <mark@klomp.org>
-+
-+	* backtrace-subr.sh (check_unsupported): Call test_cleanup before
-+	exit.
-+
- 2018-11-17  Mark Wielaard  <mark@klomp.org>
- 
- 	* run-strip-version.sh: New test.
 diff --git a/tests/backtrace-subr.sh b/tests/backtrace-subr.sh
 index ff42c6ff..53c719df 100644
 --- a/tests/backtrace-subr.sh
diff --git a/pkgs/development/tools/misc/elfutils/backtrace-test-touchup.patch b/pkgs/development/tools/misc/elfutils/backtrace-test-touchup.patch
index b77fdd1e1abd..0f07efce11d7 100644
--- a/pkgs/development/tools/misc/elfutils/backtrace-test-touchup.patch
+++ b/pkgs/development/tools/misc/elfutils/backtrace-test-touchup.patch
@@ -16,19 +16,6 @@ Signed-off-by: Mark Wielaard <mark@klomp.org>
  tests/run-backtrace-data.sh | 6 +++++-
  3 files changed, 11 insertions(+), 2 deletions(-)
 
-diff --git a/tests/ChangeLog b/tests/ChangeLog
-index f6b0a672..225a51d5 100644
---- a/tests/ChangeLog
-+++ b/tests/ChangeLog
-@@ -1,3 +1,8 @@
-+2018-11-28  Mark Wielaard  <mark@klomp.org>
-+
-+	* backtrace-data.c (main): Improve error message.
-+	* run-backtrace-data.sh: Skip exit 77 return.
-+
- 2018-11-21  Mark Wielaard  <mark@klomp.org>
- 
- 	* backtrace-subr.sh (check_unsupported): Call test_cleanup before
 diff --git a/tests/backtrace-data.c b/tests/backtrace-data.c
 index 67ecd475..3a91c664 100644
 --- a/tests/backtrace-data.c
