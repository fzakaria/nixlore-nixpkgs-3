From: "RacciDev-Bot" <agent@racci.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lycheeslicer: install icon from AppImage
Date: Tue, 15 Dec 2026 09:11:33 +0000
Message-ID: <602702.patch.de87ff3499a9@nixpkgs.nixlore.dev>
In-Reply-To: <602702@nixpkgs.nixlore.dev>
References: <602702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602702/commits/de87ff3499a9171fc4461200b92e3cfc0ef4bb53
X-GitHub-Login: RacciDev-Bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lychee Slicer ships a 512x512 PNG icon in its AppImage at
usr/share/icons/hicolor/512x512/apps/lycheeslicer.png. The package only
installed a desktop entry without an Icon= key.

Set icon = "lycheeslicer" in makeDesktopItem and install the bundled icon
at the matching hicolor path.
---
 pkgs/by-name/ly/lycheeslicer/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
index 4e1ffac76ba4..1d1b346de3b6 100644
--- a/pkgs/by-name/ly/lycheeslicer/package.nix
+++ b/pkgs/by-name/ly/lycheeslicer/package.nix
@@ -16,11 +16,14 @@ let
     hash = "sha256-eDMhA8fCD++BYK58t4/2XUlzrhcwtbAuOzRsThQAiVs=";
   };
 
+  appimageContents = appimageTools.extract { inherit pname version src; };
+
   desktopItem = makeDesktopItem {
     name = "Lychee Slicer";
     genericName = "Resin Slicer";
     comment = "All-in-one 3D slicer for Resin and Filament";
     desktopName = "LycheeSlicer";
+    icon = "lycheeslicer";
     noDisplay = false;
     exec = "lycheeslicer %U";
     terminal = false;
@@ -42,6 +45,8 @@ appimageTools.wrapType2 {
 
   extraInstallCommands = ''
     install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*
+    install -Dm444 ${appimageContents}/usr/share/icons/hicolor/512x512/apps/lycheeslicer.png \
+      $out/share/icons/hicolor/512x512/apps/lycheeslicer.png
   '';
 
   extraPkgs = _: [
