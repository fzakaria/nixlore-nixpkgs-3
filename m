From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] {coolercontrold,coolercontrol-gui}: correct license
Date: Sat, 21 Nov 2026 12:32:43 +0000
Message-ID: <591265.patch.2f53d1585834@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/2f53d1585834580bb2d4b1b477cba55c2772bf1b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123243.V0fi8IJwVxBD09pplY366sFwSpilz9iJvA7GVn-TL0Y@z>

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/co/coolercontrol-gui/package.nix | 3 ++-
 pkgs/by-name/co/coolercontrold/package.nix    | 8 +++++++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coolercontrol-gui/package.nix b/pkgs/by-name/co/coolercontrol-gui/package.nix
index 1da9154716ae..f22f5663203c 100644
--- a/pkgs/by-name/co/coolercontrol-gui/package.nix
+++ b/pkgs/by-name/co/coolercontrol-gui/package.nix
@@ -1,5 +1,6 @@
 # nixpkgs-update: no auto update
 {
+  lib,
   stdenv,
   cmake,
   coolercontrold,
@@ -52,11 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (coolercontrold.meta)
       homepage
       changelog
-      license
       maintainers
       platforms
       ;
     description = "Desktop application for monitoring and controlling cooling devices";
+    license = lib.licenses.gpl3Plus;
     mainProgram = "coolercontrol";
   };
 })
diff --git a/pkgs/by-name/co/coolercontrold/package.nix b/pkgs/by-name/co/coolercontrold/package.nix
index f327ed5df6b7..b51257a1f254 100644
--- a/pkgs/by-name/co/coolercontrold/package.nix
+++ b/pkgs/by-name/co/coolercontrold/package.nix
@@ -100,7 +100,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Daemon for monitoring and controlling cooling devices";
     homepage = "https://coolercontrol.org";
     changelog = "https://gitlab.com/coolercontrol/coolercontrol/-/releases/${finalAttrs.src.tag}";
-    license = lib.licenses.gpl3Plus;
+    # bundles Roboto and IBM Plex fonts
+    license =
+      with lib.licenses;
+      AND [
+        gpl3Plus
+        ofl
+      ];
     maintainers = with lib.maintainers; [ codifryed ];
     platforms = [
       "x86_64-linux"
