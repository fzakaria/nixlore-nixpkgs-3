From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.matplotlib: add GTK and Qt wrapper hooks
Date: Tue, 24 Mar 2020 21:57:21 +0000
Message-ID: <83321.patch.f90a11a9df7e@nixpkgs.nixlore.dev>
In-Reply-To: <83321@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321/commits/f90a11a9df7eb86c5b2b584e8fa01d985e0fb312
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matplotlib/2.nix       | 8 +++++---
 pkgs/development/python-modules/matplotlib/default.nix | 8 +++++---
 pkgs/top-level/python-packages.nix                     | 1 +
 3 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/matplotlib/2.nix b/pkgs/development/python-modules/matplotlib/2.nix
index dd25860795ba..53c1a3403b5a 100644
--- a/pkgs/development/python-modules/matplotlib/2.nix
+++ b/pkgs/development/python-modules/matplotlib/2.nix
@@ -3,10 +3,10 @@
 , freetype, libpng, pkgconfig, mock, pytz, pygobject3, gobject-introspection, functools32, subprocess32
 , fetchpatch
 , enableGhostscript ? false, ghostscript ? null, gtk3
-, enableGtk3 ? false, cairo
+, enableGtk3 ? false, cairo, wrapGAppsHook ? null
 # darwin has its own "MacOSX" backend
 , enableTk ? !stdenv.isDarwin, tcl ? null, tk ? null, tkinter ? null, libX11 ? null
-, enableQt ? false, pyqt4
+, enableQt ? false, pyqt4 ? null, wrapQtAppsHook ? null
 , Cocoa
 , pythonOlder
 }:
@@ -43,7 +43,9 @@ buildPythonPackage rec {
 
   buildInputs = [ which sphinx ]
     ++ stdenv.lib.optional enableGhostscript ghostscript
-    ++ stdenv.lib.optional stdenv.isDarwin [ Cocoa ];
+    ++ stdenv.lib.optional stdenv.isDarwin Cocoa
+    ++ stdenv.lib.optional enableQt wrapQtAppsHook
+    ++ stdenv.lib.optional enableGtk3 wrapGAppsHook;
 
   propagatedBuildInputs =
     [ cycler dateutil nose numpy pyparsing tornado freetype kiwisolver
diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index 45f317397467..e0f094fc4832 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -3,10 +3,10 @@
 , freetype, libpng, pkgconfig, mock, pytz, pygobject3, gobject-introspection
 , certifi, pillow
 , enableGhostscript ? true, ghostscript ? null, gtk3
-, enableGtk3 ? false, cairo
+, enableGtk3 ? false, cairo ? null, wrapGAppsHook ? null
 # darwin has its own "MacOSX" backend
 , enableTk ? !stdenv.isDarwin, tcl ? null, tk ? null, tkinter ? null, libX11 ? null
-, enableQt ? false, pyqt5 ? null
+, enableQt ? false, pyqt5 ? null, wrapQtAppsHook ? null
 , Cocoa
 , pythonOlder
 }:
@@ -32,7 +32,9 @@ buildPythonPackage rec {
 
   XDG_RUNTIME_DIR = "/tmp";
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkgconfig ]
+    ++ stdenv.lib.optional enableQt wrapQtAppsHook
+    ++ stdenv.lib.optional enableGtk3 wrapGAppsHook;
 
   buildInputs = [ which sphinx ]
     ++ stdenv.lib.optional enableGhostscript ghostscript
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index db0ef635e9a5..e672fdff124c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3542,6 +3542,7 @@ in {
     stdenv = if stdenv.isDarwin then pkgs.clangStdenv else pkgs.stdenv;
     inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa;
     inherit (pkgs) pkgconfig;
+    inherit (pkgs.qt5) wrapQtAppsHook;
   };
 
   matrix-client = callPackage ../development/python-modules/matrix-client { };
