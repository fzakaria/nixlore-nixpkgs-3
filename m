From: "Racci" <me@racci.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lycheeslicer: extract icon for desktop file
Date: Tue, 15 Dec 2026 12:39:30 +0000
Message-ID: <602754.patch.427c3535507f@nixpkgs.nixlore.dev>
In-Reply-To: <602754@nixpkgs.nixlore.dev>
References: <602754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602754/commits/427c3535507f83fb2b2a33ef9c43401c5e1d780e
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lycheeslicer/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
index 5e74c373fefe..8d584858ba83 100644
--- a/pkgs/by-name/ly/lycheeslicer/package.nix
+++ b/pkgs/by-name/ly/lycheeslicer/package.nix
@@ -21,6 +21,7 @@ let
     genericName = "Resin Slicer";
     comment = "All-in-one 3D slicer for Resin and Filament";
     desktopName = "LycheeSlicer";
+    icon = "LycheeSlicer";
     noDisplay = false;
     exec = "lycheeslicer %U";
     terminal = false;
@@ -35,13 +36,14 @@ let
       "Printing"
     ];
   };
-
 in
-appimageTools.wrapType2 {
+appimageTools.wrapType2 (finalAttrs: {
   inherit pname version src;
 
   extraInstallCommands = ''
     install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*
+    install -Dm444 ${finalAttrs.contents}/usr/share/icons/hicolor/scalable/apps/LycheeSlicer.svg \
+      $out/share/icons/hicolor/scalable/apps/LycheeSlicer.svg
   '';
 
   extraBwrapArgs = [
@@ -67,4 +69,4 @@ appimageTools.wrapType2 {
     platforms = [ "x86_64-linux" ];
     mainProgram = "lycheeslicer";
   };
-}
+})
