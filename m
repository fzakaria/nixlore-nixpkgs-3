From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] make-wrapper: Declare local variables at definition, not not of function
Date: Sun, 10 Dec 2017 23:35:50 +0000
Message-ID: <32552.patch.f2050049a94f@nixpkgs.nixlore.dev>
In-Reply-To: <32552@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552/commits/f2050049a94fd3279d0c8f1ce7a2928d5a9c9d11
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/setup-hooks/make-wrapper.sh | 41 +++++++++----------
 1 file changed, 20 insertions(+), 21 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index 06d248065a18..b874109ba465 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -31,8 +31,7 @@ makeWrapper() {
     local original="$1"
     local wrapper="$2"
     shift 2
-    local varName value command separator fileNames
-    local argv0 flagsBefore flags
+    local flagsBefore
 
     assertExecutable "$original"
 
@@ -43,32 +42,32 @@ makeWrapper() {
     while (( $# )); do
     case "$1" in
         --set)
-            varName="$2"
-            value="$3"
+            local varName="$2"
+            local value="$3"
             shift 3
             echo "export $varName=${value@Q}" >> "$wrapper"
             ;;
         --set-default)
-            varName="$2"
-            value="$3"
+            local varName="$2"
+            local value="$3"
             shift 3
             echo "export $varName=\${$varName-${value@Q}}" >> "$wrapper"
             ;;
         --unset)
-            varName="$2"
+            local varName="$2"
             shift 2
             echo "unset $varName" >> "$wrapper"
             ;;
         --run)
-            command="$2"
+            local command="$2"
             shift 2
             echo "$command" >> "$wrapper"
             ;;
         --suffix | --prefix)
-            flag="$1"
-            varName="$2"
-            separator="$3"
-            value="$4"
+            local flag="$1"
+            local varName="$2"
+            local separator="$3"
+            local value="$4"
             shift 4
             if test -n "$value"; then
                 if test "$flag" = "--suffix"; then
@@ -79,19 +78,19 @@ makeWrapper() {
             fi
             ;;
         --suffix-each)
-            varName="$2"
-            separator="$3"
-            values="$4"
+            local varName="$2"
+            local separator="$3"
+            local values="$4"
             shift 4
             for value in $values; do
                 echo "export $varName=\$$varName\${$varName:+$separator}${value@Q}" >> "$wrapper"
             done
             ;;
         --suffix-contents | --prefix-contents)
-            flag="$1"
-            varName="$2"
-            separator="$3"
-            fileNames="$4"
+            local flag="$1"
+            local varName="$2"
+            local separator="$3"
+            local fileNames="$4"
             shift 4
             for fileName in $fileNames; do
                 contents="$(cat "$fileName")"
@@ -103,12 +102,12 @@ makeWrapper() {
             done
             ;;
         --add-flags)
-            flags="$2"
+            local flags="$2"
             shift 2
             flagsBefore="$flagsBefore $flags"
             ;;
         --argv0)
-            argv0="$2"
+            local argv0="$2"
             shift 2
             ;;
         *)
