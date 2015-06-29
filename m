From: "Marcin Falkiewicz" <avalatron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] change firefox's hardcoded paths to variables
Date: Mon, 29 Jun 2015 09:00:55 +0000
Message-ID: <8553.patch.df9a3c2933dc@nixpkgs.nixlore.dev>
In-Reply-To: <8553@nixpkgs.nixlore.dev>
References: <8553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8553/commits/df9a3c2933dca74f986bbd23e6d5e776a7780dea
X-GitHub-Login: marcinfalkiewicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index b43f22cafb6a..20d2ca962a49 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
   desktopItem = makeDesktopItem {
     name = browserName;
     exec = browserName + " %U";
-    icon = "$out/icons/firefox.png";
+    icon = "$out/icons/${browserName}.png";
     comment = "";
     desktopName = desktopName;
     genericName = "Web Browser";
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
     }
 
     mkdir -p $out/share/icons
-    ln -s "$out/lib/firefox-35.0.1/browser/icons/mozicon128.png" "$out/share/icons/firefox.png"
+    ln -s $out/lib/${browserName}/browser/icons/mozicon128.png $out/share/icons/${browserName}.png
 
     mkdir -p $out/share/applications
     cp $desktopItem/share/applications/* $out/share/applications
