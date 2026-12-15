From: "Racci" <me@racci.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lycheeslicer: extract icon for desktop file
Date: Tue, 15 Dec 2026 12:39:30 +0000
Message-ID: <602754.patch.701610fd2ed6@nixpkgs.nixlore.dev>
In-Reply-To: <602754@nixpkgs.nixlore.dev>
References: <602754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602754/commits/701610fd2ed6936742bd0b255146ba887bdfc35f
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lycheeslicer/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
index 87c548810092..ea58c1a1930f 100644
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
@@ -36,12 +37,15 @@ let
     ];
   };
 
+  appimageContents = appimageTools.extract { inherit pname version src; };
 in
 appimageTools.wrapType2 {
   inherit pname version src;
 
   extraInstallCommands = ''
     install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*
+    install -Dm444 ${appimageContents}/usr/share/icons/hicolor/scalable/apps/LycheeSlicer.svg \
+      $out/share/icons/hicolor/scalable/apps/LycheeSlicer.svg
   '';
 
   extraBwrapArgs = [
