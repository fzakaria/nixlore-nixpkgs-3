From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop: fix Darwin build
Date: Mon, 21 Dec 2026 22:15:03 +0000
Message-ID: <605743.patch.b8a9ed55a0ad@nixpkgs.nixlore.dev>
In-Reply-To: <605743@nixpkgs.nixlore.dev>
References: <605743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605743/commits/b8a9ed55a0ade79e1378d961addc4e38627926cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3)
(cherry picked from commit 4813ad1ec65d1d4021e3161b839128e73eb835eb)
---
 pkgs/by-name/el/element-desktop/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index d77fd2299468..76f67448613e 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -23,6 +23,7 @@
   copyDesktopItems,
   darwin,
   actool,
+  re-plistbuddy,
 }:
 
 let
@@ -75,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.autoSignDarwinBinariesHook
     actool
+    re-plistbuddy # plutil for the upstream ASAR integrity check
   ];
 
   inherit seshat;
@@ -88,16 +90,29 @@ stdenv.mkDerivation (finalAttrs: {
     # `@electron/fuses` tries to run `codesign` and fails. Disable and use autoSignDarwinBinariesHook instead
     substituteInPlace ./electron-builder.ts \
       --replace-fail "resetAdHocDarwinSignature:" "// resetAdHocDarwinSignature:"
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
 
     # Need to disable asar integrity check to copy in native seshat files, see postBuild phase
     substituteInPlace ./electron-builder.ts \
       --replace-fail "enableEmbeddedAsarIntegrityValidation: true" "enableEmbeddedAsarIntegrityValidation: false"
+  ''
+  + ''
 
     cd ../../
   '';
 
   preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
     patchShebangs apps/*/node_modules/.bin packages/*/node_modules/.bin
+
+    # Replace the native module before electron-builder records the ASAR hashes in Info.plist.
+    (
+      cd apps/desktop
+      binary=$(node -p "require.resolve('@matrix-org/seshat-darwin-' + process.arch, {
+        paths: [require.resolve('@matrix-org/seshat')]
+      })")
+      cp --remove-destination "$seshat/index.node" "$binary"
+    )
   '';
 
   # faketty is required to work around a bug in nx.
@@ -118,6 +133,8 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm -C apps/desktop exec electron-builder --dir -c.electronDist=electron-dist -c.electronVersion=${electron.version} -c.mac.identity=null
 
     cd apps/desktop
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
 
     # relative path to app.asar differs on Linux and MacOS
     packed=$(find ./dist -name app.asar)
@@ -127,6 +144,8 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r $seshat tmp-app/node_modules/matrix-seshat
 
     asar pack tmp-app "$packed"
+  ''
+  + ''
 
     # element-web is linked into the output during installPhase.
     find ./dist -name webapp.asar -delete
