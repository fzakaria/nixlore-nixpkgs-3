From: "Samuel Leathers" <samuel.leathers@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: add hydra-metrics phase time collection
Date: Wed, 29 Aug 2018 12:23:08 +0000
Message-ID: <45744.patch.c14f5dd48422@nixpkgs.nixlore.dev>
In-Reply-To: <45744@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744/commits/c14f5dd48422fdab8c240b4bee075523e993a98f
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 8af369b1d17d..61486849b2c6 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -144,6 +144,12 @@ exitHandler() {
         # - system time for all child processes
         echo "build time elapsed: " "${times[@]}"
     fi
+    cat $NIX_BUILD_TOP/hydra-metrics | while read line;
+    do
+        if [[ -n $NIX_LOG_FD ]]; then
+            echo "@nix { \"action\": \"setMetadata\", \"value\": \"$line\" }" >&$NIX_LOG_FD
+        fi
+    done
 
     if (( "$exitCode" != 0 )); then
         runHook failureHook
@@ -237,6 +243,15 @@ printWords() {
     printf '%s ' "$@"
 }
 
+performance-hydra-metrics() {
+    thingname=$1
+    shift
+    TIMEFORMAT="time.$thingname.user %U
+    time.$thingname.system %S
+    time.$thingname.real %R"
+    exec {fd}<&2; time ( "$@" 2>&$fd; ) 2>> "$NIX_BUILD_TOP/hydra-metrics"; exec {fd}<&-
+}
+
 ######################################################################
 # Initialisation.
 
@@ -1019,7 +1034,7 @@ buildPhase() {
         )
 
         echoCmd 'build flags' "${flagsArray[@]}"
-        make ${makefile:+-f $makefile} "${flagsArray[@]}"
+        performance-hydra-metrics "build" make ${makefile:+-f $makefile} "${flagsArray[@]}"
         unset flagsArray
     fi
 
@@ -1054,7 +1069,7 @@ checkPhase() {
             ${enableParallelChecking:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}}
             $makeFlags ${makeFlagsArray+"${makeFlagsArray[@]}"}
             ${checkFlags:-VERBOSE=y} ${checkFlagsArray+"${checkFlagsArray[@]}"}
-            ${checkTarget}
+            performance-hydra-metrics ${checkTarget}
         )
 
         echoCmd 'check flags' "${flagsArray[@]}"
@@ -1083,7 +1098,7 @@ installPhase() {
     )
 
     echoCmd 'install flags' "${flagsArray[@]}"
-    make ${makefile:+-f $makefile} "${flagsArray[@]}"
+    performance-hydra-metrics "install" make ${makefile:+-f $makefile} "${flagsArray[@]}"
     unset flagsArray
 
     runHook postInstall
@@ -1263,6 +1278,7 @@ genericBuild() {
     fi
 
     for curPhase in $phases; do
+        phase_start_time=$(date '+%s')
         if [[ "$curPhase" = buildPhase && -n "${dontBuild:-}" ]]; then continue; fi
         if [[ "$curPhase" = checkPhase && -z "${doCheck:-}" ]]; then continue; fi
         if [[ "$curPhase" = installPhase && -n "${dontInstall:-}" ]]; then continue; fi
@@ -1287,6 +1303,9 @@ genericBuild() {
         if [ "$curPhase" = unpackPhase ]; then
             cd "${sourceRoot:-.}"
         fi
+        phase_end_time=$(date '+%s')
+        duration=$((phase_end_time - phase_start_time))
+        echo "time.$curPhase $duration" >> "$NIX_BUILD_TOP/hydra-metrics"
     done
 }
 
