From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop dawidsowa
Date: Tue, 22 Dec 2026 22:52:45 +0000
Message-ID: <606188.patch.39fdd3bf06f2@nixpkgs.nixlore.dev>
In-Reply-To: <606188@nixpkgs.nixlore.dev>
References: <606188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606188/commits/39fdd3bf06f2fadd53dcac83ca0e524b0fa62991
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                   | 6 ------
 pkgs/by-name/ga/gallery-dl/package.nix            | 1 -
 pkgs/by-name/kc/kcc/package.nix                   | 1 -
 pkgs/by-name/mp/mpv/scripts/builtins.nix          | 2 +-
 pkgs/by-name/pl/play-with-mpv/package.nix         | 2 +-
 pkgs/by-name/rs/rss-bridge/package.nix            | 1 -
 pkgs/by-name/th/thinkpad-scripts/package.nix      | 2 +-
 pkgs/development/python-modules/iapws/default.nix | 2 +-
 8 files changed, 4 insertions(+), 13 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b8db15f0c26e..8d48e0caf296 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6967,12 +6967,6 @@
     githubId = 9713907;
     name = "Dawid Dziurla";
   };
-  dawidsowa = {
-    email = "dawid_sowa@posteo.net";
-    github = "dawidsowa";
-    githubId = 49904992;
-    name = "Dawid Sowa";
-  };
   dawoox = {
     email = "me@dawoox.dev";
     github = "Dawoox";
diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
index d6311a6b4713..f5871696bd10 100644
--- a/pkgs/by-name/ga/gallery-dl/package.nix
+++ b/pkgs/by-name/ga/gallery-dl/package.nix
@@ -53,7 +53,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.gpl2Only;
     mainProgram = "gallery-dl";
     maintainers = with lib.maintainers; [
-      dawidsowa
       _4evy
     ];
   };
diff --git a/pkgs/by-name/kc/kcc/package.nix b/pkgs/by-name/kc/kcc/package.nix
index 6d6e38a787b0..35a8d0ada835 100644
--- a/pkgs/by-name/kc/kcc/package.nix
+++ b/pkgs/by-name/kc/kcc/package.nix
@@ -97,7 +97,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/ciromattia/kcc/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [
-      dawidsowa
       adfaure
     ];
   };
diff --git a/pkgs/by-name/mp/mpv/scripts/builtins.nix b/pkgs/by-name/mp/mpv/scripts/builtins.nix
index 9263423035aa..fc5e60e0fc90 100644
--- a/pkgs/by-name/mp/mpv/scripts/builtins.nix
+++ b/pkgs/by-name/mp/mpv/scripts/builtins.nix
@@ -38,7 +38,7 @@ lib.recurseIntoAttrs (
 
     autoload.meta = {
       description = "This script automatically loads playlist entries before and after the currently played file";
-      maintainers = [ lib.maintainers.dawidsowa ];
+      maintainers = [ ];
     };
   }
 )
diff --git a/pkgs/by-name/pl/play-with-mpv/package.nix b/pkgs/by-name/pl/play-with-mpv/package.nix
index 876744d4a914..e7f0026af562 100644
--- a/pkgs/by-name/pl/play-with-mpv/package.nix
+++ b/pkgs/by-name/pl/play-with-mpv/package.nix
@@ -57,7 +57,7 @@ python3Packages.buildPythonApplication {
     description = "Chrome extension and python server that allows you to play videos in webpages with MPV instead";
     homepage = "https://github.com/Thann/play-with-mpv";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dawidsowa ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "play-with-mpv";
   };
 }
diff --git a/pkgs/by-name/rs/rss-bridge/package.nix b/pkgs/by-name/rs/rss-bridge/package.nix
index 20359e25d956..9109b43d823e 100644
--- a/pkgs/by-name/rs/rss-bridge/package.nix
+++ b/pkgs/by-name/rs/rss-bridge/package.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/RSS-Bridge/rss-bridge";
     license = lib.licenses.unlicense;
     maintainers = with lib.maintainers; [
-      dawidsowa
       mynacol
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/th/thinkpad-scripts/package.nix b/pkgs/by-name/th/thinkpad-scripts/package.nix
index 1d37b8f016dc..7671f8551053 100644
--- a/pkgs/by-name/th/thinkpad-scripts/package.nix
+++ b/pkgs/by-name/th/thinkpad-scripts/package.nix
@@ -28,6 +28,6 @@ python3Packages.buildPythonPackage rec {
     description = "Screen rotation, docking and other scripts for ThinkPad® X220 and X230 Tablet";
     homepage = "https://github.com/martin-ueding/thinkpad-scripts";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ dawidsowa ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/iapws/default.nix b/pkgs/development/python-modules/iapws/default.nix
index 43179ef17252..7cd8e24067b0 100644
--- a/pkgs/development/python-modules/iapws/default.nix
+++ b/pkgs/development/python-modules/iapws/default.nix
@@ -21,6 +21,6 @@ buildPythonPackage rec {
     description = "Python implementation of standard from IAPWS";
     homepage = "https://github.com/jjgomera/iapws";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ dawidsowa ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
