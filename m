From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] make-wrapper: add argument to skip assertion
Date: Fri, 06 Oct 2017 17:46:43 +0000
Message-ID: <30161.patch.9648b39021ac@nixpkgs.nixlore.dev>
In-Reply-To: <30161@nixpkgs.nixlore.dev>
References: <30161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30161/commits/9648b39021ac4fea6a4dce965ce533d4013eba58
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/make-wrapper.sh | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index f9d435df655b..ab1a6c02f1db 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -11,6 +11,7 @@ assertExecutable() {
 # makeWrapper EXECUTABLE ARGS
 
 # ARGS:
+# --no-assert       : skip assertion that the file is readable/exists/is executable
 # --argv0 NAME      : set name of executed process to NAME
 #                     (otherwise it’s called …-wrapped)
 # --set   VAR VAL   : add VAR with value VAL to the executable’s environment
@@ -33,7 +34,9 @@ makeWrapper() {
     local params varName value command separator n fileNames
     local argv0 flagsBefore flags
 
-    assertExecutable "$original"
+    if ! [[ "${@}" == *"--no-assert"* ]]; then
+      assertExecutable "$original"
+    fi
 
     mkdir -p "$(dirname "$wrapper")"
 
@@ -95,6 +98,8 @@ makeWrapper() {
         elif [[ "$p" == "--argv0" ]]; then
             argv0="${params[$((n + 1))]}"
             n=$((n + 1))
+        elif [[ "$p" == "--no-assert" ]]; then
+            : # processed previously
         else
             die "makeWrapper doesn't understand the arg $p"
         fi
@@ -131,7 +136,9 @@ wrapProgram() {
     local prog="$1"
     local hidden
 
-    assertExecutable "$prog"
+    if ! [[ "${@}" == *"--no-assert"* ]]; then
+      assertExecutable "$prog"
+    fi
 
     hidden="$(dirname "$prog")/.$(basename "$prog")"-wrapped
     while [ -e "$hidden" ]; do
