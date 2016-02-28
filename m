From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] make-wrapper.sh bash style
Date: Sun, 28 Feb 2016 13:53:05 +0000
Message-ID: <13543.patch.5642c8eb4e05@nixpkgs.nixlore.dev>
In-Reply-To: <13543@nixpkgs.nixlore.dev>
References: <13543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13543/commits/5642c8eb4e0502c6f601743e1a2ca81a792f8fee
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/setup-hooks/make-wrapper.sh | 42 +++++++++++--------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index cb0293c388d1..c58a71ae330f 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -13,34 +13,35 @@ makeWrapper() {
     for ((n = 2; n < ${#params[*]}; n += 1)); do
         p=${params[$n]}
 
-        if test "$p" = "--set"; then
+        case "$p" in
+          --set)
             varName=${params[$((n + 1))]}
             value=${params[$((n + 2))]}
             n=$((n + 2))
             echo "export $varName=$value" >> "$wrapper"
-        fi
+            ;;
 
-        if test "$p" = "--run"; then
+          --run)
             command=${params[$((n + 1))]}
             n=$((n + 1))
             echo "$command" >> "$wrapper"
-        fi
+            ;;
 
-        if test "$p" = "--suffix" -o "$p" = "--prefix"; then
+          --suffix|--prefix)
             varName=${params[$((n + 1))]}
             separator=${params[$((n + 2))]}
             value=${params[$((n + 3))]}
             n=$((n + 3))
-            if test -n "$value"; then
-                if test "$p" = "--suffix"; then
+            if [[ -n $value ]]; then
+                if [[ $p = --suffix ]]; then
                     echo "export $varName=\$$varName\${$varName:+$separator}$value" >> "$wrapper"
                 else
                     echo "export $varName=$value\${$varName:+$separator}\$$varName" >> "$wrapper"
                 fi
             fi
-        fi
+            ;;
 
-        if test "$p" = "--suffix-each"; then
+          --suffix-each)
             varName=${params[$((n + 1))]}
             separator=${params[$((n + 2))]}
             values=${params[$((n + 3))]}
@@ -48,37 +49,42 @@ makeWrapper() {
             for value in $values; do
                 echo "export $varName=\$$varName\${$varName:+$separator}$value" >> "$wrapper"
             done
-        fi
+            ;;
 
-        if test "$p" = "--suffix-contents" -o "$p" = "--prefix-contents"; then
+          --suffix-contents|--prefix-contents)
             varName=${params[$((n + 1))]}
             separator=${params[$((n + 2))]}
             fileNames=${params[$((n + 3))]}
             n=$((n + 3))
             for fileName in $fileNames; do
-                if test "$p" = "--suffix-contents"; then
+                if [[ $p = --suffix-contents ]]; then
                     echo "export $varName=\$$varName\${$varName:+$separator}$(< "$fileName")" >> "$wrapper"
                 else
                     echo "export $varName=$(< "$fileName")\${$varName:+$separator}\$$varName" >> "$wrapper"
                 fi
             done
-        fi
+            ;;
 
-        if test "$p" = "--add-flags"; then
+          --add-flags)
             flags=${params[$((n + 1))]}
             n=$((n + 1))
             flagsBefore="$flagsBefore $flags"
-        fi
+            ;;
 
-        if test "$p" = "--argv0"; then
+          --argv0)
             argv0=${params[$((n + 1))]}
             n=$((n + 1))
-        fi
+            ;;
+
+          *)
+            echo "Unknown option $p"
+            exit 1
+        esac
     done
 
     # Note: extraFlagsArray is an array containing additional flags
     # that may be set by --run actions.
-    echo exec ${argv0:+-a $argv0} "$original" \
+    echo "exec ${argv0:+-a $argv0 }$original" \
          "$flagsBefore" '"${extraFlagsArray[@]}"' '"$@"' >> "$wrapper"
 
     chmod +x "$wrapper"
