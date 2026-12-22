From: "Andreas Hartmann" <hartan@7x.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: Use extra make flags when dry-running targets
Date: Tue, 22 Dec 2026 07:02:41 +0000
Message-ID: <605879.patch.df3c384d1171@nixpkgs.nixlore.dev>
In-Reply-To: <605879@nixpkgs.nixlore.dev>
References: <605879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605879/commits/df3c384d117146d7877601be0c265e84f426d590
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extra flags may actually be necessary for successfully running `make` in
the first place. In a situation where the Makefile cannot execute
without specific flags, automatic target detection for `check` and
`installCheck` phases previously failed unconditionally. Since target
probes are run silently, the user never got notified of this problem.
This change ensures that `make` is always run the same, with all flags,
regardless of where in the build process it's called. This should avoid
surprises on the users end.
---
 pkgs/stdenv/generic/setup.sh | 51 ++++++++++++++++++------------------
 1 file changed, 25 insertions(+), 26 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index eed3f63d6144..34e9a08b8b23 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1541,11 +1541,19 @@ checkPhase() {
         return
     fi
 
+    # Old bash empty array hack
+    # shellcheck disable=SC2086
+    local flagsArray=(
+        ${enableParallelChecking:+-j${NIX_BUILD_CORES}}
+        SHELL="$SHELL"
+    )
+
+    concatTo flagsArray makeFlags makeFlagsArray checkFlags=VERBOSE=y checkFlagsArray
+
     if [[ -z "${checkTarget:-}" ]]; then
-        #TODO(@oxij): should flagsArray influence make -n?
-        if make -n ${makefile:+-f $makefile} check >/dev/null 2>&1; then
+        if make -n ${makefile:+-f $makefile} "${flagsArray[@]}" check >/dev/null 2>&1; then
             checkTarget="check"
-        elif make -n ${makefile:+-f $makefile} test >/dev/null 2>&1; then
+        elif make -n ${makefile:+-f $makefile} "${flagsArray[@]}" test >/dev/null 2>&1; then
             checkTarget="test"
         fi
     fi
@@ -1553,20 +1561,12 @@ checkPhase() {
     if [[ -z "${checkTarget:-}" ]]; then
         echo "no check/test target in ${makefile:-Makefile}, doing nothing"
     else
-        # Old bash empty array hack
-        # shellcheck disable=SC2086
-        local flagsArray=(
-            ${enableParallelChecking:+-j${NIX_BUILD_CORES}}
-            SHELL="$SHELL"
-        )
-
-        concatTo flagsArray makeFlags makeFlagsArray checkFlags=VERBOSE=y checkFlagsArray checkTarget
-
+        concatTo flagsArray checkTarget
         echoCmd 'check flags' "${flagsArray[@]}"
         make ${makefile:+-f $makefile} "${flagsArray[@]}"
 
-        unset flagsArray
     fi
+    unset flagsArray
 
     runHook postCheck
 }
@@ -1662,27 +1662,26 @@ fixupPhase() {
 installCheckPhase() {
     runHook preInstallCheck
 
+    # Old bash empty array hack
+    # shellcheck disable=SC2086
+    local flagsArray=(
+        ${enableParallelChecking:+-j${NIX_BUILD_CORES}}
+        SHELL="$SHELL"
+    )
+
+    concatTo flagsArray makeFlags makeFlagsArray \
+      installCheckFlags installCheckFlagsArray installCheckTarget=installcheck
+
     if [[ -z "${foundMakefile:-}" ]]; then
         echo "no Makefile or custom installCheckPhase, doing nothing"
-    #TODO(@oxij): should flagsArray influence make -n?
     elif [[ -z "${installCheckTarget:-}" ]] \
-       && ! make -n ${makefile:+-f $makefile} "${installCheckTarget:-installcheck}" >/dev/null 2>&1; then
+       && ! make -n ${makefile:+-f $makefile} "${flagsArray[@]}" >/dev/null 2>&1; then
         echo "no installcheck target in ${makefile:-Makefile}, doing nothing"
     else
-        # Old bash empty array hack
-        # shellcheck disable=SC2086
-        local flagsArray=(
-            ${enableParallelChecking:+-j${NIX_BUILD_CORES}}
-            SHELL="$SHELL"
-        )
-
-        concatTo flagsArray makeFlags makeFlagsArray \
-          installCheckFlags installCheckFlagsArray installCheckTarget=installcheck
-
         echoCmd 'installcheck flags' "${flagsArray[@]}"
         make ${makefile:+-f $makefile} "${flagsArray[@]}"
-        unset flagsArray
     fi
+    unset flagsArray
 
     runHook postInstallCheck
 }
