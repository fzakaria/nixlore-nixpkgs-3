From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] heroic-unwrapped: 2.22.4 -> 3.0.0-beta.3
Date: Thu, 26 Nov 2026 01:44:59 +0000
Message-ID: <593389.patch.2337ed0e7070@nixpkgs.nixlore.dev>
In-Reply-To: <593389@nixpkgs.nixlore.dev>
References: <593389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593389/commits/2337ed0e7070e7da572ccbd714a279716231e221
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126014459.Y51WZ9dPsSc10bg58FtuefxEUQuDLjtr4Hh0n-piCh0@z>

Changelog: https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/releases/tag/v3.0.0-beta.3
---
 pkgs/by-name/he/heroic-unwrapped/package.nix | 39 ++++++++++++++------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index 2cd14b02baa4..a29fd0142138 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -12,14 +12,18 @@
   nodejs,
   makeWrapper,
   desktop-file-utils,
+  versionCheckHook,
   writableTmpDirAsHomeHook,
 
   # Electron updates can break Heroic, so try to use same version as upstream.
   # If the used electron version is higher than upstream's then the node-abi package might need to be updated
-  electron_43,
+  # Electron version: devDependencies.electron in upstream package.json
+  electron_45,
 
   # Helper versions: RELEASE_TAGS in upstream meta/downloadHelperBinaries.ts
-  comet-gog_heroic,
+  aurelia,
+  butler,
+  comet-gog,
   gogdl,
   legendary-gl,
   nile,
@@ -29,7 +33,7 @@
 
 let
   pnpm = pnpm_12;
-  electron = electron_43;
+  electron = electron_45;
   appId = "com.heroicgameslauncher.hgl";
 
   epic-integration = callPackage ./epic-integration.nix { };
@@ -38,7 +42,9 @@ let
   helpersDir = "$out/share/heroic/resources/app.asar.unpacked/build/bin";
   linuxHelpersDir = "${helpersDir}/${stdenv.hostPlatform.node.arch}/linux";
   linuxHelpers = lib.concatMapStringsSep " " lib.getExe [
-    comet-gog_heroic
+    aurelia
+    butler
+    comet-gog
     gogdl
     legendary-gl
     nile
@@ -47,7 +53,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "heroic-unwrapped";
-  version = "2.22.4";
+  version = "3.0.0-beta.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -56,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Heroic-Games-Launcher";
     repo = "HeroicGamesLauncher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3P2u2Pzle3KpYPehfJXGrqg3OAxUrTIlUH3yiWBDPpg=";
+    hash = "sha256-lhNjsCrr6c1ZuPNq+MdnAkpQbKgCQFEYC95kaPV94us=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -66,8 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
       src
       ;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-ffvwX+R4b8VezeJiKR9k3kRhf2tVXTUGUFw606lKL9A=";
+    fetcherVersion = 5;
+    hash = "sha256-BtIjpg2H+CqvaL/T9O0uCx+wn2ZSGmXJQ9NxdrJIOfQ=";
   };
 
   patches = [
@@ -76,6 +82,13 @@ stdenv.mkDerivation (finalAttrs: {
     ./fix-notification-name.patch
   ];
 
+  postPatch = ''
+    substituteInPlace src/frontend/screens/Game/GameSubMenu/__tests__/GameSubMenu.test.tsx \
+      --replace-fail "frontend/helpers/steamPrefix" "common/steamPrefix"
+    substituteInPlace src/frontend/screens/Settings/sections/LogSettings/__tests__/LogSettings.test.tsx \
+      --replace-fail "sideloadedLibrary: []" "humbleBundle: { library: [] }, sideloadedLibrary: []"
+  '';
+
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
@@ -116,6 +129,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   installPhase = ''
     runHook preInstall
 
@@ -132,8 +148,9 @@ stdenv.mkDerivation (finalAttrs: {
       --set-key=Exec --set-value="heroic %u" \
       --set-key=StartupWMClass --set-value=${appId} \
       flatpak/${appId}.desktop
-    install -Dm644 src/frontend/assets/heroic-icon.svg $out/share/icons/hicolor/scalable/apps/${appId}.svg
-    install -Dm644 flatpak/${appId}.png $out/share/icons/hicolor/128x128/apps/${appId}.png
+    for icon in public/icons/*.png; do
+      install -Dm644 $icon $out/share/icons/hicolor/$(basename $icon .png)/apps/${appId}.png
+    done
 
     # Replace the bundled helper binaries with ours.
     rm -r ${helpersDir}
@@ -142,7 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Copied, not symlinked, so Windows programs under Wine/Proton aren't confused.
     cp -t ${helpersDir}/x64/win32 \
-      ${comet-gog_heroic.dummy-service}/GalaxyCommunication.exe \
+      ${comet-gog.dummy-service}/GalaxyCommunication.exe \
       ${epic-integration}/EpicGamesLauncher.exe
   '';
 
