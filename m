From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] shogihome: keep iconsToolset in sync in updateScript
Date: Fri, 01 Jan 2027 12:27:43 +0000
Message-ID: <610128.patch.283c0b38c6f9@nixpkgs.nixlore.dev>
In-Reply-To: <610128@nixpkgs.nixlore.dev>
References: <610128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610128/commits/283c0b38c6f9fcb088a333dbb1a28e0c612a8db9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/sh/shogihome/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
index 815d881d3086..526b73d22d83 100644
--- a/pkgs/by-name/sh/shogihome/package.nix
+++ b/pkgs/by-name/sh/shogihome/package.nix
@@ -16,6 +16,7 @@
   _experimental-update-script-combinators,
   writeShellApplication,
   curl,
+  gnugrep,
   common-updater-scripts,
   jq,
 }:
@@ -23,8 +24,9 @@
 let
   # electron-builder downloads this icon toolset (JavaScript and WebAssembly) to convert
   # the app icon for macOS
+  iconsToolsetVersion = "1.2.3";
   iconsToolset = fetchzip {
-    url = "https://github.com/electron-userland/electron-builder-binaries/releases/download/icons@1.2.3/icons-bundle.tar.gz";
+    url = "https://github.com/electron-userland/electron-builder-binaries/releases/download/icons@${iconsToolsetVersion}/icons-bundle.tar.gz";
     hash = "sha256-onqiTAO2NU+obW43RdqUOyR45PqqRFelOborKng0TCs=";
   };
 in
@@ -148,12 +150,15 @@ buildNpmPackage (finalAttrs: {
   ];
 
   passthru = {
+    inherit iconsToolset iconsToolsetVersion;
+
     updateScript = _experimental-update-script-combinators.sequence [
       (lib.getExe (writeShellApplication {
         name = "${finalAttrs.pname}-version-updater";
 
         runtimeInputs = [
           curl
+          gnugrep
           jq
           common-updater-scripts
         ];
@@ -163,6 +168,11 @@ buildNpmPackage (finalAttrs: {
         text = ''
           version="$(curl -s 'https://sunfish-shogi.github.io/shogihome/release.json' | jq -r '.latest.version')"
           update-source-version '${finalAttrs.pname}' "$version"
+
+          # Keep iconsToolset at the version that electron-builder expects
+          builder="$(curl -sf "https://raw.githubusercontent.com/sunfish-shogi/shogihome/v$version/package-lock.json" | jq -er '.packages."node_modules/electron-builder".version')"
+          icons="$(curl -sf "https://raw.githubusercontent.com/electron-userland/electron-builder/electron-builder@$builder/packages/app-builder-lib/src/toolsets/icons.ts" | grep -oP 'icons@\K[0-9.]+')"
+          update-source-version '${finalAttrs.pname}' "$icons" --source-key=iconsToolset --version-key=iconsToolsetVersion
         '';
       }))
       # Update src.hash and npmDepsHash
