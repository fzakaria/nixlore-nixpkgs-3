From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop cything
Date: Tue, 22 Dec 2026 23:26:04 +0000
Message-ID: <606203.patch.5be45ae11684@nixpkgs.nixlore.dev>
In-Reply-To: <606203@nixpkgs.nixlore.dev>
References: <606203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606203/commits/5be45ae11684980e78658f9cf4db868afb5dddc5
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix               | 6 ------
 nixos/modules/services/web-servers/garage.nix | 1 -
 pkgs/by-name/an/anki-bin/package.nix          | 1 -
 pkgs/by-name/gh/ghost-cli/package.nix         | 2 +-
 pkgs/by-name/la/lact/package.nix              | 1 -
 pkgs/by-name/pi/pixelflasher/package.nix      | 2 +-
 6 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b8db15f0c26e..0f8fb7bed046 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6448,12 +6448,6 @@
     githubId = 26168196;
     name = "Cyrus Knopf";
   };
-  cything = {
-    name = "cy";
-    email = "nix@cything.io";
-    github = "cything";
-    githubId = 45041772;
-  };
   d-brasher = {
     github = "d-brasher";
     githubId = 175485311;
diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
index 5adfcb5cace4..4e1058258bec 100644
--- a/nixos/modules/services/web-servers/garage.nix
+++ b/nixos/modules/services/web-servers/garage.nix
@@ -17,7 +17,6 @@ in
     doc = ./garage.md;
     maintainers = with lib.maintainers; [
       mjm
-      cything
     ];
   };
 
diff --git a/pkgs/by-name/an/anki-bin/package.nix b/pkgs/by-name/an/anki-bin/package.nix
index 1b8caf6849ee..7d2e8cf0c143 100644
--- a/pkgs/by-name/an/anki-bin/package.nix
+++ b/pkgs/by-name/an/anki-bin/package.nix
@@ -73,7 +73,6 @@ let
     ];
     maintainers = with lib.maintainers; [
       mahmoudk1000
-      cything
     ];
   };
 
diff --git a/pkgs/by-name/gh/ghost-cli/package.nix b/pkgs/by-name/gh/ghost-cli/package.nix
index 238f1965c6ef..b611b6aaf90d 100644
--- a/pkgs/by-name/gh/ghost-cli/package.nix
+++ b/pkgs/by-name/gh/ghost-cli/package.nix
@@ -71,6 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://ghost.org/docs/ghost-cli/";
     changelog = "https://github.com/TryGhost/Ghost-CLI/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ cything ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index ff7984986147..3c67b5f9d462 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -144,7 +144,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       atemu
-      cything
       johnrtitor
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
index ea70380881f6..bd8762ed658a 100644
--- a/pkgs/by-name/pi/pixelflasher/package.nix
+++ b/pkgs/by-name/pi/pixelflasher/package.nix
@@ -89,7 +89,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/badabing2005/PixelFlasher";
     changelog = "https://github.com/badabing2005/PixelFlasher/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ cything ];
+    maintainers = [ ];
     mainProgram = "pixelflasher";
     platforms = lib.platforms.linux;
   };
