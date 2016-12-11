From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: add runPhase function
Date: Sun, 11 Dec 2016 11:11:33 +0000
Message-ID: <21060.patch.5f5d18199903@nixpkgs.nixlore.dev>
In-Reply-To: <21060@nixpkgs.nixlore.dev>
References: <21060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21060/commits/5f5d18199903ef7c17615d8ac48f6de1ca753900
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is useful for running phases inside a nix-shell
---
 pkgs/stdenv/generic/setup.sh | 51 ++++++++++++++++++++----------------
 1 file changed, 29 insertions(+), 22 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 154fdefd789c..aaebcd02e747 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -832,6 +832,34 @@ showPhaseHeader() {
 }
 
 
+runPhase() {
+    local phase="$1"
+
+    if [ -n "$tracePhases" ]; then
+        echo
+        echo "@ phase-started $out $phase"
+    fi
+
+    showPhaseHeader "$phase"
+    dumpVars
+
+    # Evaluate the variable named $phase if it exists, otherwise the
+    # function named $phase.
+    eval "${!phase:-$phase}"
+
+    if [ "$phase" = unpackPhase ]; then
+        cd "${sourceRoot:-.}"
+    fi
+
+    if [ -n "$tracePhases" ]; then
+        echo
+        echo "@ phase-succeeded $out $phase"
+    fi
+
+    stopNest
+}
+
+
 genericBuild() {
     if [ -f "$buildCommandPath" ]; then
         . "$buildCommandPath"
@@ -857,28 +885,7 @@ genericBuild() {
         if [ "$curPhase" = installCheckPhase -a -z "$doInstallCheck" ]; then continue; fi
         if [ "$curPhase" = distPhase -a -z "$doDist" ]; then continue; fi
 
-        if [ -n "$tracePhases" ]; then
-            echo
-            echo "@ phase-started $out $curPhase"
-        fi
-
-        showPhaseHeader "$curPhase"
-        dumpVars
-
-        # Evaluate the variable named $curPhase if it exists, otherwise the
-        # function named $curPhase.
-        eval "${!curPhase:-$curPhase}"
-
-        if [ "$curPhase" = unpackPhase ]; then
-            cd "${sourceRoot:-.}"
-        fi
-
-        if [ -n "$tracePhases" ]; then
-            echo
-            echo "@ phase-succeeded $out $curPhase"
-        fi
-
-        stopNest
+        runPhase "$curPhase"
     done
 }
 
