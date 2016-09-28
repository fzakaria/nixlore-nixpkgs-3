From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makewrapper: use case statement, fail on bad args
Date: Wed, 28 Sep 2016 22:55:41 +0000
Message-ID: <19061.patch.af838bac536f@nixpkgs.nixlore.dev>
In-Reply-To: <19061@nixpkgs.nixlore.dev>
References: <19061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19061/commits/af838bac536fa948e03debb147c51485e9fdaafc
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no need to call the external `test` binary all those times
if we can just use the bash built-in case statement.

case fallthrough requires bash >= 4.0 (which isn't present
on OSX by default)

fixes #3277
---
 .../build-support/setup-hooks/make-wrapper.sh | 41 +++++++++++--------
 1 file changed, 25 insertions(+), 16 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index d922db5ccf58..8ad7a1398d76 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -12,26 +12,28 @@ makeWrapper() {
     for ((n = 2; n < ${#params[*]}; n += 1)); do
         p=${params[$n]}
 
-        if test "$p" = "--set"; then
+        case "$p" in
+          "--set")
             varName=${params[$((n + 1))]}
             value=${params[$((n + 2))]}
             n=$((n + 2))
             echo "export $varName=\"$value\"" >> $wrapper
-        fi
+            ;;
 
-        if test "$p" = "--unset"; then
+          "--unset")
             varName=${params[$((n + 1))]}
             n=$((n + 1))
             echo "unset $varName" >> "$wrapper"
-        fi
+            ;;
 
-        if test "$p" = "--run"; then
+          "--run")
             command=${params[$((n + 1))]}
             n=$((n + 1))
             echo "$command" >> $wrapper
-        fi
+            ;;
 
-        if test "$p" = "--suffix" -o "$p" = "--prefix"; then
+          "--suffix") ;& # case fallthrough. requires bash >= 4.0
+          "--prefix")
             varName=${params[$((n + 1))]}
             separator=${params[$((n + 2))]}
             value=${params[$((n + 3))]}
@@ -43,9 +45,9 @@ makeWrapper() {
                     echo "export $varName=$value\${$varName:+$separator}\$$varName" >> $wrapper
                 fi
             fi
-        fi
+            ;;
 
-        if test "$p" = "--suffix-each"; then
+          "--suffix-each")
             varName=${params[$((n + 1))]}
             separator=${params[$((n + 2))]}
             values=${params[$((n + 3))]}
@@ -53,9 +55,10 @@ makeWrapper() {
             for value in $values; do
                 echo "export $varName=\$$varName\${$varName:+$separator}$value" >> $wrapper
             done
-        fi
+            ;;
 
-        if test "$p" = "--suffix-contents" -o "$p" = "--prefix-contents"; then
+          "--suffix-contents") ;& # fallthrough
+          "--prefix-contents")
             varName=${params[$((n + 1))]}
             separator=${params[$((n + 2))]}
             fileNames=${params[$((n + 3))]}
@@ -67,18 +70,24 @@ makeWrapper() {
                     echo "export $varName=$(cat $fileName)\${$varName:+$separator}\$$varName" >> $wrapper
                 fi
             done
-        fi
+            ;;
 
-        if test "$p" = "--add-flags"; then
+          "--add-flags")
             flags=${params[$((n + 1))]}
             n=$((n + 1))
             flagsBefore="$flagsBefore $flags"
-        fi
+            ;;
 
-        if test "$p" = "--argv0"; then
+          "--argv0")
             argv0=${params[$((n + 1))]}
             n=$((n + 1))
-        fi
+            ;;
+
+          "--*")
+            printf "Unknown flag passed to makeWrapper: %s\n" "$p"
+            exit 1
+            ;;
+        esac
     done
 
     # Note: extraFlagsArray is an array containing additional flags
