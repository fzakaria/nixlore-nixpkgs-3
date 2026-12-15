From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halloy: use upstream desktop file
Date: Tue, 15 Dec 2026 01:09:54 +0000
Message-ID: <602593.patch.950b1e8e9579@nixpkgs.nixlore.dev>
In-Reply-To: <602593@nixpkgs.nixlore.dev>
References: <602593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602593/commits/950b1e8e9579b041403b686edb852a614a362cd8
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream provides a desktop file that has all of the things we do. let's
just use their version of the file instead of reimplementing it
ourselves, since that's fewer things for us to maintain.
---
 pkgs/by-name/ha/halloy/package.nix | 29 +----------------------------
 1 file changed, 1 insertion(+), 28 deletions(-)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index 5864a558db67..7dc4ed85c0bf 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -2,8 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  copyDesktopItems,
-  makeDesktopItem,
   libxkbcommon,
   makeBinaryWrapper,
   nix-update-script,
@@ -41,7 +39,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildFeatures = lib.optional withTor "tor";
 
   nativeBuildInputs = [
-    copyDesktopItems
     makeBinaryWrapper
     pkg-config
   ];
@@ -64,31 +61,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "org.squidowl.halloy";
-      desktopName = "Halloy";
-      comment = "IRC client written in Rust";
-      icon = "org.squidowl.halloy";
-      exec = finalAttrs.meta.mainProgram;
-      terminal = false;
-      mimeTypes = [
-        "x-scheme-handler/irc"
-        "x-scheme-handler/ircs"
-        "x-scheme-handler/halloy"
-      ];
-      categories = [
-        "Network"
-        "IRCClient"
-      ];
-      keywords = [
-        "IM"
-        "Chat"
-      ];
-      startupWMClass = "org.squidowl.halloy";
-    })
-  ];
-
   postFixup = lib.optional stdenv.hostPlatform.isLinux (
     let
       rpathWayland = lib.makeLibraryPath [
@@ -107,6 +79,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 assets/linux/icons/hicolor/128x128/apps/org.squidowl.halloy.png \
       $out/share/icons/hicolor/128x128/apps/org.squidowl.halloy.png
     install -Dm644 assets/linux/org.squidowl.halloy.appdata.xml -t $out/share/metainfo
+    install -Dm644 assets/linux/org.squidowl.halloy.desktop -t $out/share/applications
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     APP_DIR="$out/Applications/Halloy.app/Contents"
