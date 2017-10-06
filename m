From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! make-wrapper: add argument to skip assertion
Date: Fri, 06 Oct 2017 17:46:44 +0000
Message-ID: <30161.patch.6893088c3012@nixpkgs.nixlore.dev>
In-Reply-To: <30161@nixpkgs.nixlore.dev>
References: <30161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30161/commits/6893088c3012fe81e2b8133d93d5070a1e3daee8
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/setup-hooks/make-wrapper.sh | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index ab1a6c02f1db..8692d6dd1011 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -11,7 +11,7 @@ assertExecutable() {
 # makeWrapper EXECUTABLE ARGS
 
 # ARGS:
-# --no-assert       : skip assertion that the file is readable/exists/is executable
+# --no-assert-exec  : skip assertion that the file is readable/exists/is executable
 # --argv0 NAME      : set name of executed process to NAME
 #                     (otherwise it’s called …-wrapped)
 # --set   VAR VAL   : add VAR with value VAL to the executable’s environment
@@ -33,10 +33,8 @@ makeWrapper() {
     local wrapper="$2"
     local params varName value command separator n fileNames
     local argv0 flagsBefore flags
-
-    if ! [[ "${@}" == *"--no-assert"* ]]; then
-      assertExecutable "$original"
-    fi
+    local noAssertExec=0
+    local noAssertExecInFlags=0
 
     mkdir -p "$(dirname "$wrapper")"
 
@@ -95,16 +93,23 @@ makeWrapper() {
             flags="${params[$((n + 1))]}"
             n=$((n + 1))
             flagsBefore="$flagsBefore $flags"
+            if [[ "${params[$((n + 1))]}" == *"--no-assert-exec"* ]]; then
+              noAssertExecInFlags=1
+            fi
         elif [[ "$p" == "--argv0" ]]; then
             argv0="${params[$((n + 1))]}"
             n=$((n + 1))
         elif [[ "$p" == "--no-assert" ]]; then
-            : # processed previously
+            noAssertExec=1
         else
             die "makeWrapper doesn't understand the arg $p"
         fi
     done
 
+    if [[ $noAssertExec -ne 1 || $noAssertExecInFlags -eq 1 ]]; then
+      assertExecutable "$original"
+    fi
+
     # Note: extraFlagsArray is an array containing additional flags
     # that may be set by --run actions.
     # Silence warning about unexpanded extraFlagsArray:
@@ -136,10 +141,6 @@ wrapProgram() {
     local prog="$1"
     local hidden
 
-    if ! [[ "${@}" == *"--no-assert"* ]]; then
-      assertExecutable "$prog"
-    fi
-
     hidden="$(dirname "$prog")/.$(basename "$prog")"-wrapped
     while [ -e "$hidden" ]; do
       hidden="${hidden}_"
