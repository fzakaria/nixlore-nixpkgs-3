From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] chromium: Fix our ld wrapper to support @rspfiles
Date: Thu, 03 Nov 2016 02:45:21 +0000
Message-ID: <20120.patch.583cdeaf130c@nixpkgs.nixlore.dev>
In-Reply-To: <20120@nixpkgs.nixlore.dev>
References: <20120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20120/commits/583cdeaf130cc5fbbf2ceedc1efb8b9761a73cf3
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see NixOS#19680
---
 .../chromium/cc-wrapper/ld-wrapper.sh         | 24 +++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/cc-wrapper/ld-wrapper.sh b/pkgs/applications/networking/browsers/chromium/cc-wrapper/ld-wrapper.sh
index 44d9a047936a..6ed6e87ba05c 100644
--- a/pkgs/applications/networking/browsers/chromium/cc-wrapper/ld-wrapper.sh
+++ b/pkgs/applications/networking/browsers/chromium/cc-wrapper/ld-wrapper.sh
@@ -14,9 +14,29 @@ fi
 
 source @out@/nix-support/utils.sh
 
+# Expand @command-files on parameters
+
+readFile() {
+    while IFS='' read -r line || [[ -n "$line" ]]; do
+        echo "$line"
+    done < "$1"
+}
+
+expandRsps() {
+    for param in $@; do
+        if [[ "$param" =~ @.* ]]; then
+            readParams=( $(readFile "${param:1}") )
+            expandRsps "${readParams[@]}"
+        else
+            echo "$param"
+        fi
+    done
+}
+
+rspflags=( $(expandRsps "$@") )
 
 # Optionally filter out paths not refering to the store.
-params=("$@")
+params=( "$@" )
 if [ "$NIX_ENFORCE_PURITY" = 1 -a -n "$NIX_STORE" \
         -a \( -z "$NIX_IGNORE_LD_THROUGH_GCC" -o -z "$NIX_LDFLAGS_SET" \) ]; then
     rest=()
@@ -101,7 +121,7 @@ if [ "$NIX_DONT_SET_RPATH" != 1 ]; then
     rpath=""
 
     # First, find all -L... switches.
-    allParams=("${params[@]}" ${extra[@]})
+    allParams=("${params[@]}" "${extra[@]}" "${rspflags[@]}")
     n=0
     while [ $n -lt ${#allParams[*]} ]; do
         p=${allParams[n]}
