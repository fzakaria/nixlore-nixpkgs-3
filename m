From: "xbreak" <xbreak@alphaware.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wafHook: Refactored wafHook to use callPackage
Date: Wed, 03 Jul 2019 14:08:43 +0000
Message-ID: <64250.patch.bc0d5d5c575b@nixpkgs.nixlore.dev>
In-Reply-To: <64250@nixpkgs.nixlore.dev>
References: <64250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64250/commits/bc0d5d5c575ba24e774dcd378cfc2ec9c827aad7
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to enable custom wafHook with custom waf via the override
system.
---
 .../tools/build-managers/waf/setup-hook.sh    | 65 -------------------
 .../tools/build-managers/wafHook/default.nix  |  9 +++
 .../build-managers/wafHook/setup-hook.sh      | 65 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  9 +--
 4 files changed, 75 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/development/tools/build-managers/waf/setup-hook.sh
 create mode 100644 pkgs/development/tools/build-managers/wafHook/default.nix
 create mode 100644 pkgs/development/tools/build-managers/wafHook/setup-hook.sh

diff --git a/pkgs/development/tools/build-managers/waf/setup-hook.sh b/pkgs/development/tools/build-managers/waf/setup-hook.sh
deleted file mode 100644
index 3da86d3201f5..000000000000
--- a/pkgs/development/tools/build-managers/waf/setup-hook.sh
+++ /dev/null
@@ -1,65 +0,0 @@
-wafConfigurePhase() {
-    runHook preConfigure
-
-    if ! [ -f "${wafPath:=./waf}" ]; then
-        echo "copying waf to $wafPath..."
-        cp @waf@ "$wafPath"
-    fi
-
-    if [ -z "${dontAddPrefix:-}" ] && [ -n "$prefix" ]; then
-        wafConfigureFlags="${prefixKey:---prefix=}$prefix $wafConfigureFlags"
-    fi
-
-    local flagsArray=(
-        @crossFlags@
-        "${flagsArray[@]}"
-        $wafConfigureFlags "${wafConfigureFlagsArray[@]}"
-        ${configureTargets:-configure}
-    )
-    echoCmd 'configure flags' "${flagsArray[@]}"
-    python "$wafPath" "${flagsArray[@]}"
-
-    runHook postConfigure
-}
-
-wafBuildPhase () {
-    runHook preBuild
-
-    # set to empty if unset
-    : ${wafFlags=}
-
-    local flagsArray=(
-      ${enableParallelBuilding:+-j ${NIX_BUILD_CORES}}
-      $wafFlags ${wafFlagsArray[@]}
-      $buildFlags ${buildFlagsArray[@]}
-      ${buildTargets:-build}
-    )
-
-    echoCmd 'build flags' "${flagsArray[@]}"
-    python "$wafPath" "${flagsArray[@]}"
-
-    runHook postBuild
-}
-
-wafInstallPhase() {
-    runHook preInstall
-
-    if [ -n "$prefix" ]; then
-        mkdir -p "$prefix"
-    fi
-
-    local flagsArray=(
-        $wafFlags ${wafFlagsArray[@]}
-        $installFlags ${installFlagsArray[@]}
-	${installTargets:-install}
-    )
-
-    echoCmd 'install flags' "${flagsArray[@]}"
-    python "$wafPath" "${flagsArray[@]}"
-
-    runHook postInstall
-}
-
-configurePhase=wafConfigurePhase
-buildPhase=wafBuildPhase
-installPhase=wafInstallPhase
diff --git a/pkgs/development/tools/build-managers/wafHook/default.nix b/pkgs/development/tools/build-managers/wafHook/default.nix
new file mode 100644
index 000000000000..28b0fcf09de6
--- /dev/null
+++ b/pkgs/development/tools/build-managers/wafHook/default.nix
@@ -0,0 +1,9 @@
+{ lib, stdenv, pkgs, python, makeSetupHook, waf }:
+  makeSetupHook {
+    deps = [ python ];
+    substitutions = {
+      inherit waf;
+      crossFlags = lib.optionalString (stdenv.hostPlatform.system != stdenv.targetPlatform.system)
+        ''--cross-compile "--cross-execute=${stdenv.targetPlatform.emulator pkgs}"'';
+    };
+  } ./setup-hook.sh
diff --git a/pkgs/development/tools/build-managers/wafHook/setup-hook.sh b/pkgs/development/tools/build-managers/wafHook/setup-hook.sh
new file mode 100644
index 000000000000..3da86d3201f5
--- /dev/null
+++ b/pkgs/development/tools/build-managers/wafHook/setup-hook.sh
@@ -0,0 +1,65 @@
+wafConfigurePhase() {
+    runHook preConfigure
+
+    if ! [ -f "${wafPath:=./waf}" ]; then
+        echo "copying waf to $wafPath..."
+        cp @waf@ "$wafPath"
+    fi
+
+    if [ -z "${dontAddPrefix:-}" ] && [ -n "$prefix" ]; then
+        wafConfigureFlags="${prefixKey:---prefix=}$prefix $wafConfigureFlags"
+    fi
+
+    local flagsArray=(
+        @crossFlags@
+        "${flagsArray[@]}"
+        $wafConfigureFlags "${wafConfigureFlagsArray[@]}"
+        ${configureTargets:-configure}
+    )
+    echoCmd 'configure flags' "${flagsArray[@]}"
+    python "$wafPath" "${flagsArray[@]}"
+
+    runHook postConfigure
+}
+
+wafBuildPhase () {
+    runHook preBuild
+
+    # set to empty if unset
+    : ${wafFlags=}
+
+    local flagsArray=(
+      ${enableParallelBuilding:+-j ${NIX_BUILD_CORES}}
+      $wafFlags ${wafFlagsArray[@]}
+      $buildFlags ${buildFlagsArray[@]}
+      ${buildTargets:-build}
+    )
+
+    echoCmd 'build flags' "${flagsArray[@]}"
+    python "$wafPath" "${flagsArray[@]}"
+
+    runHook postBuild
+}
+
+wafInstallPhase() {
+    runHook preInstall
+
+    if [ -n "$prefix" ]; then
+        mkdir -p "$prefix"
+    fi
+
+    local flagsArray=(
+        $wafFlags ${wafFlagsArray[@]}
+        $installFlags ${installFlagsArray[@]}
+	${installTargets:-install}
+    )
+
+    echoCmd 'install flags' "${flagsArray[@]}"
+    python "$wafPath" "${flagsArray[@]}"
+
+    runHook postInstall
+}
+
+configurePhase=wafConfigurePhase
+buildPhase=wafBuildPhase
+installPhase=wafInstallPhase
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06d1f946a832..72c2af346d53 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6762,14 +6762,7 @@ in
   volumeicon = callPackage ../tools/audio/volumeicon { };
 
   waf = callPackage ../development/tools/build-managers/waf { python = python3; };
-  wafHook = makeSetupHook {
-    deps = [ python ];
-    substitutions = {
-      inherit waf;
-      crossFlags = lib.optionalString (stdenv.hostPlatform.system != stdenv.targetPlatform.system)
-        ''--cross-compile "--cross-execute=${stdenv.targetPlatform.emulator pkgs}"'';
-    };
-  } ../development/tools/build-managers/waf/setup-hook.sh;
+  wafHook = callPackage ../development/tools/build-managers/wafHook { };
 
   wakelan = callPackage ../tools/networking/wakelan { };
 
