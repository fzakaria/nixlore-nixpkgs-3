From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] propagate kidletime dependencies
Date: Fri, 30 Oct 2015 21:46:50 +0000
Message-ID: <10731.patch.c017efa46687@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/c017efa46687bb2031475ca449cc91ffb4c178c9
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.4/plasma-workspace/default.nix    | 8 ++++----
 pkgs/desktops/plasma-5.4/powerdevil.nix                  | 7 ++++---
 pkgs/development/libraries/kde-frameworks-5.14/baloo.nix | 4 ++--
 3 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix b/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
index 7d72e38203dc..2f608fdad6a7 100644
--- a/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
+++ b/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
@@ -17,15 +17,15 @@ plasmaPackage {
     kdoctools
   ];
   buildInputs = [
-    kcmutils kcrash kdbusaddons kdesu kdewebkit kidletime kjsembed
-    knewstuff knotifyconfig kpackage krunner ktexteditor ktextwidgets
-    kwallet kwayland kwin kxmlrpcclient libdbusmenu libkscreen libSM
+    kcmutils kcrash kdbusaddons kdesu kdewebkit kjsembed knewstuff
+    knotifyconfig kpackage krunner ktexteditor ktextwidgets kwallet
+    kwayland kwin kxmlrpcclient libdbusmenu libkscreen libSM
     libXcursor networkmanager-qt pam phonon plasma-framework qtquick1
     qtscript qtx11extras solid wayland
   ];
   propagatedBuildInputs = [
     baloo kactivities kdeclarative kdelibs4support kglobalaccel
-    libksysguard
+    kidletime libksysguard
   ];
   patches = [ ./0001-startkde-NixOS-patches.patch ];
 
diff --git a/pkgs/desktops/plasma-5.4/powerdevil.nix b/pkgs/desktops/plasma-5.4/powerdevil.nix
index 22803256b99d..15e28651fc13 100644
--- a/pkgs/desktops/plasma-5.4/powerdevil.nix
+++ b/pkgs/desktops/plasma-5.4/powerdevil.nix
@@ -11,10 +11,11 @@ plasmaPackage {
     kdoctools
   ];
   buildInputs = [
-    kconfig kdbusaddons kidletime kio knotifyconfig libkscreen
-    plasma-workspace solid udev
+    kconfig kdbusaddons kio knotifyconfig libkscreen plasma-workspace
+    solid udev
   ];
   propagatedBuildInputs = [
-    kactivities kauth kdelibs4support kglobalaccel ki18n qtx11extras
+    kactivities kauth kdelibs4support kglobalaccel ki18n kidletime
+    qtx11extras
   ];
 }
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/baloo.nix b/pkgs/development/libraries/kde-frameworks-5.14/baloo.nix
index 2cd7281125f4..621aeb4142ee 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/baloo.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/baloo.nix
@@ -7,10 +7,10 @@ kdeFramework {
   name = "baloo";
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [
-    kconfig kcrash kdbusaddons kidletime kio lmdb qtquick1 solid
+    kconfig kcrash kdbusaddons kio lmdb qtquick1 solid
   ];
   propagatedBuildInputs = [
-    kauth kcoreaddons kfilemetadata ki18n qtbase
+    kauth kcoreaddons kfilemetadata ki18n kidletime qtbase
   ];
   postInstall = ''
     wrapKDEProgram "$out/bin/baloo_file"
