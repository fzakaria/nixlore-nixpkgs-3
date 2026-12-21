From: "jiriks74" <jiri@stefka.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edmarketconnector: pin to Python 3.13 to stay on Tk 8.6
Date: Mon, 21 Dec 2026 23:30:26 +0000
Message-ID: <605763.patch.dcaa2dc18fc2@nixpkgs.nixlore.dev>
In-Reply-To: <605763@nixpkgs.nixlore.dev>
References: <605763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605763/commits/dcaa2dc18fc25fb83a517ae16b0e7b8d7b707502
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/585220

Assisted-by: OMO native (SubQ Savant 1.4)
---
 pkgs/by-name/ed/edmarketconnector/package.nix | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ed/edmarketconnector/package.nix b/pkgs/by-name/ed/edmarketconnector/package.nix
index 05c65020c914..86fdaa23bcc3 100644
--- a/pkgs/by-name/ed/edmarketconnector/package.nix
+++ b/pkgs/by-name/ed/edmarketconnector/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   stdenv,
-  python3,
+  python313,
   makeWrapper,
   rsync,
   curl,
@@ -28,23 +28,25 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  pythonEnv = python3.buildEnv.override {
+  # Upstream EDMC only supports Python 3.13 / Tk 8.6; Tk 9 shifts the menubar labels
+  # onto the wrong menus. https://github.com/NixOS/nixpkgs/issues/585220
+  pythonEnv = python313.buildEnv.override {
     extraLibs = [
-      python3.pkgs.tkinter
-      python3.pkgs.requests
-      python3.pkgs.pillow
-      python3.pkgs.watchdog
-      python3.pkgs.semantic-version
-      python3.pkgs.psutil
-      python3.pkgs.tomli-w
+      python313.pkgs.tkinter
+      python313.pkgs.requests
+      python313.pkgs.pillow
+      python313.pkgs.watchdog
+      python313.pkgs.semantic-version
+      python313.pkgs.psutil
+      python313.pkgs.tomli-w
 
       # Plugin (from Plugin Browser) dependencies
       # EDMC-BioScan
-      python3.pkgs.sqlalchemy
+      python313.pkgs.sqlalchemy
 
       # EDMCHotkeys
-      python3.pkgs.python-xlib
-      python3.pkgs.six
+      python313.pkgs.python-xlib
+      python313.pkgs.six
       # KeyD cant run via just the package, to use this plugin set "services.keyd.enable" to true in your NixOS config
 
       # EDMCModernOverlay
