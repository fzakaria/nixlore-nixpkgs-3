From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] bash: backport the upstream test runner
Date: Fri, 01 Jan 2027 19:35:59 +0000
Message-ID: <610257.patch.ce37142c0a5c@nixpkgs.nixlore.dev>
In-Reply-To: <610257@nixpkgs.nixlore.dev>
References: <610257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610257/commits/ce37142c0a5c9e7221fe040f40e726efe1a8617b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream adopted both nixpkgs patches and renamed BASH_TSTOUT_KEEPDIR
to BASH_TSTOUT_SAVEDIR.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 pkgs/shells/bash/5.nix                     | 21 ++++++--
 pkgs/shells/bash/fail-tests.patch          | 58 ----------------------
 pkgs/shells/bash/failed-tests-output.patch | 40 ---------------
 3 files changed, 16 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/shells/bash/fail-tests.patch
 delete mode 100644 pkgs/shells/bash/failed-tests-output.patch

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index d005601f6c55..b8d963d57762 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -3,6 +3,7 @@
   stdenv,
   stdenvAdapters,
   buildPackages,
+  fetchpatch,
   fetchurl,
   updateAutotoolsGnuConfigScriptsHook,
   bison,
@@ -200,10 +201,20 @@ lib.warnIf (withDocs != null)
         };
 
         patches = attrs.patches or [ ] ++ [
-          # See commit comment, also submitted upstream: https://lists.gnu.org/archive/html/bug-bash/2025-10/msg00054.html
-          ./fail-tests.patch
-          # See commit comment, also submitted upstream: https://lists.gnu.org/archive/html/bug-bash/2025-10/msg00055.html
-          ./failed-tests-output.patch
+          (fetchpatch {
+            name = "report-test-failures.patch";
+            url = "https://github.com/mirror/bash/commit/2a645237d3a0de3c758cd0df322973ce9446b94f.patch";
+            hash = "sha256-uMWNO22WR+8sN7b7qvZTLam/XHGleWDb8zzF/0enAWI=";
+            stripLen = 1;
+            includes = [ "run-all" ];
+          })
+          (fetchpatch {
+            name = "fix-test-exit-status.patch";
+            url = "https://github.com/mirror/bash/commit/c299f535be51179b1e0c989ad9ba4365e182ec28.patch";
+            hash = "sha256-b36kfH2gC8UHLUSzBSgZAg1biU7/cFdOzdiVhTWxoeI=";
+            stripLen = 1;
+            includes = [ "run-all" ];
+          })
           # The run-builtins test _almost_ succeeds, only has a bit of PATH trouble
           # and some odd terminal column mismatch
           ./fix-builtins-tests.patch
@@ -213,7 +224,7 @@ lib.warnIf (withDocs != null)
 
         preCheck = attrs.preCheck or "" + ''
           # Allows looking at actual outputs for failed tests
-          export BASH_TSTOUT_KEEPDIR=$(mktemp -d)
+          export BASH_TSTOUT_SAVEDIR=$(mktemp -d)
           export HOME=$(mktemp -d)
           export NIX_REDIRECTS=${
             lib.concatMapAttrsStringSep ":" (name: value: "${name}=${value}") {
diff --git a/pkgs/shells/bash/fail-tests.patch b/pkgs/shells/bash/fail-tests.patch
deleted file mode 100644
index c50c41553bee..000000000000
--- a/pkgs/shells/bash/fail-tests.patch
+++ /dev/null
@@ -1,58 +0,0 @@
-From 750cfd9af2174e1fa8164e433be1379e3e367c78 Mon Sep 17 00:00:00 2001
-From: Silvan Mosberger <silvan.mosberger@moduscreate.com>
-Date: Tue, 7 Oct 2025 15:01:00 +0200
-Subject: [PATCH 1/2] Fail run-all on non-zero exit codes and summarise the
- results
-
-Previously it was hard to determine whether the tests passed or not.
-With this change, run-all exiting with 0 means that no tests failed.
-
-This allows us to set up CI for our bash package in the NixOS distribution:
-https://github.com/NixOS/nixpkgs/pull/435033
-
-We hope that it will also be useful for other distributions to make sure
-their packaging is correct.
-
-Co-Authored-By: Silvan Mosberger <silvan.mosberger@tweag.io>
-Co-Authored-By: Aleksander Bantyev <alexander.bantyev@tweag.io>
----
- tests/run-all | 17 ++++++++++++++++-
- 1 file changed, 16 insertions(+), 1 deletion(-)
-
-diff --git tests/run-all tests/run-all
-index f9dfa604..c8f503a2 100644
---- tests/run-all
-+++ tests/run-all
-@@ -58,13 +58,28 @@ rm -f ${BASH_TSTOUT}
- 
- echo Any output from any test, unless otherwise noted, indicates a possible anomaly
- 
-+passed=0
-+total=0
- for x in run-*
- do
- 	case $x in
- 	$0|run-minimal|run-gprof)	;;
- 	*.orig|*~) ;;
--	*)	echo $x ; sh $x ; rm -f ${BASH_TSTOUT} ;;
-+	*)
-+		echo $x
-+		total=$(( total + 1 ))
-+		if sh $x; then
-+			passed=$(( passed + 1 ))
-+		else
-+			echo "$x EXITED NON-ZERO ($?) - possible anomaly unless otherwise noted"
-+		fi
-+		rm -f "${BASH_TSTOUT}"
-+		;;
- 	esac
- done
- 
-+echo "$passed/$total tests had exit code zero"
-+if [ "$passed" -ne "$total" ]; then
-+	exit 1
-+fi
- exit 0
--- 
-2.49.0
-
diff --git a/pkgs/shells/bash/failed-tests-output.patch b/pkgs/shells/bash/failed-tests-output.patch
deleted file mode 100644
index a2783422778c..000000000000
--- a/pkgs/shells/bash/failed-tests-output.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-From 30c4d7fb34a09cf0a711c43231bd13fc380844d0 Mon Sep 17 00:00:00 2001
-From: Silvan Mosberger <silvan.mosberger@moduscreate.com>
-Date: Tue, 7 Oct 2025 15:08:49 +0200
-Subject: [PATCH 2/2] allow keeping output of potentially failed tests
-
-Previously if a test produced a diff, the only way to fix it was to
-inspect the test output.
-
-We introduce the BASH_TSTOUT_KEEPDIR environment variable which is
-expected to point to a directory.
-If set, that directory will be populated with output from all failed
-tests, with test names as file names.
-
-This makes debugging or updating the expected test outputs easier.
-
-Co-Authored-By: Silvan Mosberger <silvan.mosberger@tweag.io>
-Co-Authored-By: Aleksander Bantyev <alexander.bantyev@tweag.io>
----
- tests/run-all | 5 +++++
- 1 file changed, 5 insertions(+)
-
-diff --git tests/run-all tests/run-all
-index c8f503a2..5d769d0f 100644
---- tests/run-all
-+++ tests/run-all
-@@ -72,6 +72,11 @@ do
- 			passed=$(( passed + 1 ))
- 		else
- 			echo "$x EXITED NON-ZERO ($?) - possible anomaly unless otherwise noted"
-+			if [ "${BASH_TSTOUT_KEEPDIR+set}" = "set" ]; then
-+				cp "${BASH_TSTOUT}" "${BASH_TSTOUT_KEEPDIR}/$x"
-+			else
-+				echo "Hint: set BASH_TSTOUT_KEEPDIR environment variable to a directory to keep test output there"
-+			fi
- 		fi
- 		rm -f "${BASH_TSTOUT}"
- 		;;
--- 
-2.49.0
-
