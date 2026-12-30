From: "ErrorTeaPot" <codeberg.marina042@simplelogin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] seamly2d: 2025.8.4.217 -> 2026.12.28.131
Date: Wed, 30 Dec 2026 13:36:06 +0000
Message-ID: <609432.patch.11e716d9f70d@nixpkgs.nixlore.dev>
In-Reply-To: <609432@nixpkgs.nixlore.dev>
References: <609432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609432/commits/11e716d9f70d9446b49c4459f063fa49c7b89e41
X-GitHub-Login: ErrorTeaPot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove unused dependencies and change release path parameter
---
 pkgs/by-name/se/seamly2d/package.nix | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/pkgs/by-name/se/seamly2d/package.nix b/pkgs/by-name/se/seamly2d/package.nix
index 95e17d79ea48..21f8c52430a9 100644
--- a/pkgs/by-name/se/seamly2d/package.nix
+++ b/pkgs/by-name/se/seamly2d/package.nix
@@ -5,20 +5,10 @@
   qt6Packages,
   addDriverRunpath,
   poppler-utils,
-  libgbm,
   xvfb-run,
   fontconfig,
-  freetype,
-  libxrender,
-  libxi,
-  libxcb,
-  python3,
-  git,
   xercesc,
 }:
-let
-  qtPython = python3.withPackages (pkgs: with pkgs; [ pyqt6 ]);
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "seamly2d";
   version = "2026.12.28.131";
@@ -32,16 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     qt6Packages.qtmultimedia
-    git
-    qtPython
     qt6Packages.qtbase
     poppler-utils
     qt6Packages.qtsvg
-    libgbm
-    freetype
-    libxi
-    libxrender
-    libxcb
     xercesc
   ];
 
@@ -68,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-r"
     "CONFIG+=noDebugSymbols"
     "CONFIG+=no_ccache"
-    "QT_TOOL.lrelease.binary=${qt6Packages.qttools}/bin/lrelease"
+    "QT_TOOL.lrelease.binary=${lib.getExe' qt6Packages.qttools "lrelease"}"
   ];
 
   installFlags = [ "INSTALL_ROOT=$(out)" ];
