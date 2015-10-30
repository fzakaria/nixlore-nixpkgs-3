From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] plasma54.plasma-workspace: add missing runtime dependencies
Date: Fri, 30 Oct 2015 21:46:34 +0000
Message-ID: <10731.patch.a3adb749d740@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/a3adb749d7401c6a866445d4f503c48215764499
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plasma-5.4/plasma-workspace/default.nix   | 102 +++---------------
 1 file changed, 16 insertions(+), 86 deletions(-)

diff --git a/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix b/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
index f9339f808062..3408526fa339 100644
--- a/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
+++ b/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
@@ -1,56 +1,13 @@
-{ plasmaPackage
-, extra-cmake-modules
-, kdoctools
-, baloo
-, kactivities
-, kcmutils
-, kcrash
-, kdbusaddons
-, kdeclarative
-, kdelibs4support
-, kdesu
-, kdewebkit
-, kglobalaccel
-, kidletime
-, kjsembed
-, knewstuff
-, knotifyconfig
-, kpackage
-, krunner
-, ktexteditor
-, ktextwidgets
-, kwallet
-, kwayland
-, kwin
-, kxmlrpcclient
-, libdbusmenu
-, libkscreen
-, libSM
-, libXcursor
-, networkmanager-qt
-, pam
-, phonon
-, plasma-framework
-, qtscript
-, qtx11extras
-, wayland
-, libksysguard
-, bash
-, coreutils
-, gnused
-, gnugrep
-, socat
-, kconfig
-, kinit
-, kservice
-, qttools
-, dbus_tools
-, mkfontdir
-, xmessage
-, xprop
-, xrdb
-, xset
-, xsetroot
+{ plasmaPackage, extra-cmake-modules, kdoctools, baloo
+, kactivities, kcmutils, kcrash, kdbusaddons, kdeclarative
+, kdelibs4support, kdesu, kdewebkit, kglobalaccel, kidletime
+, kjsembed, knewstuff, knotifyconfig, kpackage, krunner
+, ktexteditor, ktextwidgets, kwallet, kwayland, kwin, kxmlrpcclient
+, libdbusmenu, libkscreen, libSM, libXcursor, networkmanager-qt
+, pam, phonon, plasma-framework, qtquick1, qtscript, qtx11extras, wayland
+, libksysguard, bash, coreutils, gnused, gnugrep, socat, kconfig
+, kinit, kservice, qttools, dbus_tools, mkfontdir, xmessage, xprop
+, xrdb, xset, xsetroot, solid
 }:
 
 plasmaPackage {
@@ -60,39 +17,12 @@ plasmaPackage {
     kdoctools
   ];
   buildInputs = [
-    baloo
-    kactivities
-    kcmutils
-    kcrash
-    kdbusaddons
-    kdeclarative
-    kdelibs4support
-    kdesu
-    kdewebkit
-    kglobalaccel
-    kidletime
-    kjsembed
-    knewstuff
-    knotifyconfig
-    kpackage
-    krunner
-    ktexteditor
-    ktextwidgets
-    kwallet
-    kwayland
-    kwin
-    kxmlrpcclient
-    libdbusmenu
-    libkscreen
-    libSM
-    libXcursor
-    networkmanager-qt
-    pam
-    phonon
-    plasma-framework
-    qtscript
-    qtx11extras
-    wayland
+    baloo kactivities kcmutils kcrash kdbusaddons kdeclarative
+    kdelibs4support kdesu kdewebkit kglobalaccel kidletime kjsembed
+    knewstuff knotifyconfig kpackage krunner ktexteditor ktextwidgets
+    kwallet kwayland kwin kxmlrpcclient libdbusmenu libkscreen libSM
+    libXcursor networkmanager-qt pam phonon plasma-framework qtquick1
+    qtscript qtx11extras solid wayland
   ];
   propagatedBuildInputs = [
     libksysguard
