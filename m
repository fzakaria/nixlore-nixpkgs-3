From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssb-patchwork: fix GTK file selection dialog
Date: Thu, 26 Mar 2020 07:16:27 +0000
Message-ID: <83410.patch.36aec4da811d@nixpkgs.nixlore.dev>
In-Reply-To: <83410@nixpkgs.nixlore.dev>
References: <83410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83410/commits/36aec4da811d95fe9d696ddcd956cea2e50e8f84
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #76743
---
 .../networking/ssb/patchwork/default.nix      | 32 ++++++++++++-------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
index c7766889f502..09da776b7336 100644
--- a/pkgs/applications/networking/ssb/patchwork/default.nix
+++ b/pkgs/applications/networking/ssb/patchwork/default.nix
@@ -1,4 +1,5 @@
-{ appimageTools, symlinkJoin, lib, fetchurl, makeDesktopItem }:
+{ appimageTools, stdenvNoCC, lib, fetchurl, makeDesktopItem
+, wrapGAppsHook, gsettings-desktop-schemas, gtk3 }:
 
 let
   pname = "ssb-patchwork";
@@ -29,16 +30,20 @@ let
     categories = "Network;";
   };
 
-in
-  symlinkJoin {
-    inherit name;
-    paths = [ binary ];
+in stdenvNoCC.mkDerivation {
+  inherit pname version;
 
-    postBuild = ''
-      mkdir -p $out/share/pixmaps/ $out/share/applications
-      cp ${appimage-contents}/ssb-patchwork.png $out/share/pixmaps
-      cp ${desktopItem}/share/applications/* $out/share/applications/
-    '';
+  nativeBuildInputs = [ wrapGAppsHook ];
+
+  buildCommand = ''
+    makeWrapper "${binary}/bin/ssb-patchwork" "$out/bin/ssb-patchwork" \
+      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
+      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \
+
+    mkdir -p $out/share/pixmaps/ $out/share/applications
+    cp ${appimage-contents}/ssb-patchwork.png $out/share/pixmaps
+    cp ${desktopItem}/share/applications/* $out/share/applications/
+  '';
 
   meta = with lib; {
     description = "A decentralized messaging and sharing app built on top of Secure Scuttlebutt (SSB)";
@@ -47,7 +52,12 @@ in
     '';
     homepage = "https://www.scuttlebutt.nz/";
     license = licenses.agpl3;
-    maintainers = with maintainers; [ asymmetric ninjatrappeur thedavidmeister ];
+    maintainers = with maintainers; [
+      asymmetric
+      ninjatrappeur
+      thedavidmeister
+      ehmry
+    ];
     platforms = [ "x86_64-linux" ];
   };
 }
