From: "ErrorTeaPot" <github.z5tea@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] seamly2d: 2025.8.4.217 -> 2026.12.28.131
Date: Wed, 30 Dec 2026 13:36:04 +0000
Message-ID: <609432.patch.9126adb1a2df@nixpkgs.nixlore.dev>
In-Reply-To: <609432@nixpkgs.nixlore.dev>
References: <609432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609432/commits/9126adb1a2dfb66626926905f32c2cf06be4ba38
X-GitHub-Login: ErrorTeaPot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230133604.g4Wa-e8njACoCqKaYfh5yPdCISnvWPjNpDFvtU7vErM@z>

QT5 to QT6 migration, add xerces dependency as it replaces
libsForQt5.qtxmlpatterns upstream and patch translations.
Diff between versions :
https://github.com/FashionFreedom/Seamly2D/compare/v2025.8.4.217...v2026.12.28.131.

Assisted-by: opencode glm-5.3-Flash
---
 pkgs/by-name/se/seamly2d/package.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/se/seamly2d/package.nix b/pkgs/by-name/se/seamly2d/package.nix
index 88c4c1a12b21..95e17d79ea48 100644
--- a/pkgs/by-name/se/seamly2d/package.nix
+++ b/pkgs/by-name/se/seamly2d/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  libsForQt5,
+  qt6Packages,
   addDriverRunpath,
   poppler-utils,
   libgbm,
@@ -14,43 +14,44 @@
   libxcb,
   python3,
   git,
+  xercesc,
 }:
 let
-  qtPython = python3.withPackages (pkgs: with pkgs; [ pyqt5 ]);
+  qtPython = python3.withPackages (pkgs: with pkgs; [ pyqt6 ]);
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "seamly2d";
-  version = "2025.8.4.217";
+  version = "2026.12.28.131";
 
   src = fetchFromGitHub {
     owner = "FashionFreedom";
     repo = "Seamly2D";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PaGYpGZJGXPXJdfkS0siXGKxhSSdGCzDxAYdGv/lPvA=";
+    hash = "sha256-cpnFzNr1idbuzEc/WqYjMqsqt5EaCE5pIgDqbDnRxAk=";
   };
 
   buildInputs = [
-    libsForQt5.qtmultimedia
+    qt6Packages.qtmultimedia
     git
     qtPython
-    libsForQt5.qtbase
+    qt6Packages.qtbase
     poppler-utils
-    libsForQt5.qtxmlpatterns
-    libsForQt5.qtsvg
+    qt6Packages.qtsvg
     libgbm
     freetype
     libxi
     libxrender
     libxcb
+    xercesc
   ];
 
   nativeBuildInputs = [
     addDriverRunpath
     xvfb-run
     fontconfig
-    libsForQt5.wrapQtAppsHook
-    libsForQt5.qmake
-    libsForQt5.qttools
+    qt6Packages.wrapQtAppsHook
+    qt6Packages.qmake
+    qt6Packages.qttools
   ];
 
   postPatch = ''
@@ -67,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-r"
     "CONFIG+=noDebugSymbols"
     "CONFIG+=no_ccache"
+    "QT_TOOL.lrelease.binary=${qt6Packages.qttools}/bin/lrelease"
   ];
 
   installFlags = [ "INSTALL_ROOT=$(out)" ];
