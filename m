From: "ErrorTeaPot" <codeberg.marina042@simplelogin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] seamly2d: 2025.8.4.217 -> 2026.12.28.131
Date: Wed, 30 Dec 2026 13:36:04 +0000
Message-ID: <609432.patch.a7f7e17061da@nixpkgs.nixlore.dev>
In-Reply-To: <609432@nixpkgs.nixlore.dev>
References: <609432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609432/commits/a7f7e17061dad7684b6892ab59cdcf49648e2701
X-GitHub-Login: ErrorTeaPot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove unused dependencies and change release path parameter
---
 pkgs/by-name/se/seamly2d/package.nix | 27 ++++++---------------------
 1 file changed, 6 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/se/seamly2d/package.nix b/pkgs/by-name/se/seamly2d/package.nix
index 88c4c1a12b21..7c767803a6b0 100644
--- a/pkgs/by-name/se/seamly2d/package.nix
+++ b/pkgs/by-name/se/seamly2d/package.nix
@@ -5,19 +5,10 @@
   libsForQt5,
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
+  xercesc,
 }:
-let
-  qtPython = python3.withPackages (pkgs: with pkgs; [ pyqt5 ]);
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "seamly2d";
   version = "2025.8.4.217";
@@ -30,18 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    libsForQt5.qtmultimedia
-    git
-    qtPython
-    libsForQt5.qtbase
+    qt6Packages.qtmultimedia
+    qt6Packages.qtbase
     poppler-utils
-    libsForQt5.qtxmlpatterns
-    libsForQt5.qtsvg
-    libgbm
-    freetype
-    libxi
-    libxrender
-    libxcb
+    qt6Packages.qtsvg
+    xercesc
   ];
 
   nativeBuildInputs = [
@@ -67,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-r"
     "CONFIG+=noDebugSymbols"
     "CONFIG+=no_ccache"
+    "QT_TOOL.lrelease.binary=${lib.getExe' qt6Packages.qttools "lrelease"}"
   ];
 
   installFlags = [ "INSTALL_ROOT=$(out)" ];
