From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] heroic-unwrapped: modernize
Date: Thu, 26 Nov 2026 01:45:03 +0000
Message-ID: <593389.patch.aae0f055ca17@nixpkgs.nixlore.dev>
In-Reply-To: <593389@nixpkgs.nixlore.dev>
References: <593389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593389/commits/aae0f055ca1723304c4881487f07cb217423f42f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126014503.6lOGOc7jfdHOYZMGJ0aOADK2mS6cSkHW6Dnb9GE40vQ@z>

---
 pkgs/by-name/he/heroic-unwrapped/package.nix | 79 +++++++++-----------
 1 file changed, 37 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index c6caf04b5d87..cb8a8a7d54b3 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -1,46 +1,37 @@
 {
   lib,
   stdenv,
-  callPackage,
   fetchFromGitHub,
-  nix-update-script,
-
-  # Pinned, because our FODs are not guaranteed to be stable between major versions.
-  pnpm_12,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  nodejs,
-  makeWrapper,
-  desktop-file-utils,
-  versionCheckHook,
-  writableTmpDirAsHomeHook,
-
-  # Electron updates can break Heroic, so try to use same version as upstream.
-  # If the used electron version is higher than upstream's then the node-abi package might need to be updated
-  # Electron version: devDependencies.electron in upstream package.json
-  electron_45,
-
-  # Helper versions: RELEASE_TAGS in upstream meta/downloadHelperBinaries.ts
   aurelia,
   butler,
+  callPackage,
   comet-gog,
+  desktop-file-utils,
+  electron_45,
+  fetchPnpmDeps,
   gogdl,
   legendary-gl,
+  makeWrapper,
   nile,
+  nix-update-script,
+  nodejs,
+  pnpmConfigHook,
+  pnpm_12,
   umu-launcher,
+  versionCheckHook,
   vulkan-helper,
+  writableTmpDirAsHomeHook,
 }:
 
 let
-  pnpm = pnpm_12;
-  electron = electron_45;
   appId = "com.heroicgameslauncher.hgl";
-
+  # Electron updates can break Heroic, so try to use same version as upstream.
+  # If the used electron version is higher than upstream's then the node-abi package might need to be updated
+  # Electron version: devDependencies.electron in upstream package.json
+  electron = electron_45;
   epic-integration = callPackage ./epic-integration.nix { };
-
-  # Heroic looks up helpers by Node's arch name (x64, arm64).
   helpersDir = "$out/share/heroic/resources/app.asar.unpacked/build/bin";
-  linuxHelpersDir = "${helpersDir}/${stdenv.hostPlatform.node.arch}/linux";
+  # Helper versions: RELEASE_TAGS in upstream meta/downloadHelperBinaries.ts
   linuxHelpers = lib.concatMapStringsSep " " lib.getExe [
     aurelia
     butler
@@ -50,13 +41,17 @@ let
     nile
     vulkan-helper
   ];
+  # Heroic looks up helpers by Node's arch name (x64, arm64).
+  linuxHelpersDir = "${helpersDir}/${stdenv.hostPlatform.node.arch}/linux";
+  # Pinned, because our FODs are not guaranteed to be stable between major versions.
+  pnpm = pnpm_12;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "heroic-unwrapped";
   version = "3.0.0-beta.3";
 
-  strictDeps = true;
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "Heroic-Games-Launcher";
@@ -65,17 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-lhNjsCrr6c1ZuPNq+MdnAkpQbKgCQFEYC95kaPV94us=";
   };
 
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs)
-      pname
-      version
-      src
-      ;
-    inherit pnpm;
-    fetcherVersion = 5;
-    hash = "sha256-BtIjpg2H+CqvaL/T9O0uCx+wn2ZSGmXJQ9NxdrJIOfQ=";
-  };
-
   patches = [
     # Make Heroic create Steam shortcuts (to non-steam games) with the correct path to heroic.
     ./fix-non-steam-shortcuts.patch
@@ -98,8 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
     desktop-file-utils
   ];
 
-  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
-
   # Stop the electron npm package from downloading its binary; we use nixpkgs' electron.
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
@@ -119,6 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   doCheck = true;
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   checkPhase = ''
     runHook preCheck
@@ -130,9 +113,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
   installPhase = ''
     runHook preInstall
 
@@ -166,6 +146,9 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper ${lib.getExe electron} $out/bin/heroic "''${makeWrapperArgs[@]}"
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   makeWrapperArgs = [
     "--inherit-argv0"
     "--set"
@@ -184,6 +167,18 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.makeBinPath [ umu-launcher ])
   ];
 
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      ;
+
+    inherit pnpm;
+    fetcherVersion = 5;
+    hash = "sha256-BtIjpg2H+CqvaL/T9O0uCx+wn2ZSGmXJQ9NxdrJIOfQ=";
+  };
+
   passthru = {
     inherit epic-integration;
     updateScript = nix-update-script { };
