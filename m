From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] propagate kio dependencies
Date: Fri, 30 Oct 2015 21:46:51 +0000
Message-ID: <10731.patch.8b14c5883121@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/8b14c5883121b3a5709d0ed97bb5c57863eab9bb
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde-apps-15.08/ark.nix                    | 2 +-
 pkgs/applications/kde-apps-15.08/baloo-widgets.nix          | 2 +-
 pkgs/applications/kde-apps-15.08/dolphin-plugins.nix        | 2 +-
 pkgs/applications/kde-apps-15.08/dolphin.nix                | 2 +-
 pkgs/applications/kde-apps-15.08/gwenview.nix               | 2 +-
 pkgs/applications/kde-apps-15.08/kate.nix                   | 2 +-
 pkgs/applications/kde-apps-15.08/print-manager.nix          | 4 ++--
 pkgs/desktops/plasma-5.4/kde-cli-tools.nix                  | 4 ++--
 pkgs/desktops/plasma-5.4/kde-gtk-config.nix                 | 4 ++--
 pkgs/desktops/plasma-5.4/kdeplasma-addons.nix               | 4 ++--
 pkgs/desktops/plasma-5.4/khotkeys.nix                       | 4 ++--
 pkgs/desktops/plasma-5.4/kinfocenter.nix                    | 4 ++--
 pkgs/desktops/plasma-5.4/kmenuedit.nix                      | 4 ++--
 pkgs/desktops/plasma-5.4/kwin/default.nix                   | 4 ++--
 pkgs/desktops/plasma-5.4/plasma-mediacenter.nix             | 4 ++--
 pkgs/desktops/plasma-5.4/plasma-nm.nix                      | 4 ++--
 pkgs/desktops/plasma-5.4/powerdevil.nix                     | 4 ++--
 pkgs/desktops/plasma-5.4/systemsettings.nix                 | 4 ++--
 pkgs/development/libraries/kde-frameworks-5.14/baloo.nix    | 4 ++--
 .../libraries/kde-frameworks-5.14/frameworkintegration.nix  | 4 ++--
 .../libraries/kde-frameworks-5.14/kactivities.nix           | 6 ++++--
 .../libraries/kde-frameworks-5.14/kdeclarative.nix          | 4 ++--
 .../libraries/kde-frameworks-5.14/kdelibs4support.nix       | 4 ++--
 .../libraries/kde-frameworks-5.14/kdesignerplugin.nix       | 3 ++-
 .../development/libraries/kde-frameworks-5.14/kdewebkit.nix | 4 ++--
 .../libraries/kde-frameworks-5.14/kinit/default.nix         | 4 ++--
 .../development/libraries/kde-frameworks-5.14/knewstuff.nix | 4 ++--
 .../libraries/kde-frameworks-5.14/knotifyconfig.nix         | 4 ++--
 pkgs/development/libraries/kde-frameworks-5.14/krunner.nix  | 4 ++--
 .../libraries/kde-frameworks-5.14/ktexteditor/default.nix   | 4 ++--
 .../kde-frameworks-5.14/plasma-framework/default.nix        | 4 ++--
 31 files changed, 58 insertions(+), 55 deletions(-)

diff --git a/pkgs/applications/kde-apps-15.08/ark.nix b/pkgs/applications/kde-apps-15.08/ark.nix
index 155e024f9708..ce984f951f14 100644
--- a/pkgs/applications/kde-apps-15.08/ark.nix
+++ b/pkgs/applications/kde-apps-15.08/ark.nix
@@ -28,7 +28,6 @@ kdeApp {
     kcrash
     kdbusaddons
     kiconthemes
-    kio
     kservice
     kpty
     kwidgetsaddons
@@ -37,6 +36,7 @@ kdeApp {
   propagatedBuildInputs = [
     khtml
     ki18n
+    kio
   ];
   meta = {
     license = with lib.licenses; [ gpl2 lgpl3 ];
diff --git a/pkgs/applications/kde-apps-15.08/baloo-widgets.nix b/pkgs/applications/kde-apps-15.08/baloo-widgets.nix
index 6d18a2e83044..a24928160df1 100644
--- a/pkgs/applications/kde-apps-15.08/baloo-widgets.nix
+++ b/pkgs/applications/kde-apps-15.08/baloo-widgets.nix
@@ -19,7 +19,6 @@ kdeApp {
   ];
   buildInputs = [
     kconfig
-    kio
     kservice
   ];
   propagatedBuildInputs = [
@@ -27,6 +26,7 @@ kdeApp {
     kdelibs4support
     kfilemetadata
     ki18n
+    kio
   ];
   meta = {
     license = [ lib.licenses.lgpl21 ];
diff --git a/pkgs/applications/kde-apps-15.08/dolphin-plugins.nix b/pkgs/applications/kde-apps-15.08/dolphin-plugins.nix
index 578d4bf9e210..72a08c732614 100644
--- a/pkgs/applications/kde-apps-15.08/dolphin-plugins.nix
+++ b/pkgs/applications/kde-apps-15.08/dolphin-plugins.nix
@@ -17,12 +17,12 @@ kdeApp {
   ];
   buildInputs = [
     kxmlgui
-    kio
     dolphin
   ];
   propagatedBuildInputs = [
     kdelibs4support
     ki18n
+    kio
   ];
   meta = {
     license = [ lib.licenses.gpl2 ];
diff --git a/pkgs/applications/kde-apps-15.08/dolphin.nix b/pkgs/applications/kde-apps-15.08/dolphin.nix
index 1c468d613f5a..9c42152a1531 100644
--- a/pkgs/applications/kde-apps-15.08/dolphin.nix
+++ b/pkgs/applications/kde-apps-15.08/dolphin.nix
@@ -40,7 +40,6 @@ kdeApp {
     kdbusaddons
     kbookmarks
     kconfig
-    kio
     kparts
     solid
     kiconthemes
@@ -57,6 +56,7 @@ kdeApp {
     kdelibs4support
     kfilemetadata
     ki18n
+    kio
   ];
   meta = {
     license = with lib.licenses; [ gpl2 fdl12 ];
diff --git a/pkgs/applications/kde-apps-15.08/gwenview.nix b/pkgs/applications/kde-apps-15.08/gwenview.nix
index b53f78b8084c..4e867f4dbb10 100644
--- a/pkgs/applications/kde-apps-15.08/gwenview.nix
+++ b/pkgs/applications/kde-apps-15.08/gwenview.nix
@@ -21,7 +21,6 @@ kdeApp {
   ];
   buildInputs = [
     exiv2
-    kio
     lcms2
     phonon
     qtsvg
@@ -30,6 +29,7 @@ kdeApp {
     baloo
     kactivities
     kdelibs4support
+    kio
     qtx11extras
   ];
   meta = {
diff --git a/pkgs/applications/kde-apps-15.08/kate.nix b/pkgs/applications/kde-apps-15.08/kate.nix
index b7ee4859dea8..1a79791599e2 100644
--- a/pkgs/applications/kde-apps-15.08/kate.nix
+++ b/pkgs/applications/kde-apps-15.08/kate.nix
@@ -40,7 +40,6 @@ kdeApp {
     kiconthemes
     kinit
     kjobwidgets
-    kio
     kparts
     ktexteditor
     kwindowsystem
@@ -57,6 +56,7 @@ kdeApp {
   propagatedBuildInputs = [
     kactivities
     ki18n
+    kio
   ];
   meta = {
     license = with lib.licenses; [ gpl3 lgpl3 lgpl2 ];
diff --git a/pkgs/applications/kde-apps-15.08/print-manager.nix b/pkgs/applications/kde-apps-15.08/print-manager.nix
index 73c13cf49fa7..ef4a9f40134c 100644
--- a/pkgs/applications/kde-apps-15.08/print-manager.nix
+++ b/pkgs/applications/kde-apps-15.08/print-manager.nix
@@ -23,14 +23,12 @@ kdeApp {
     extra-cmake-modules
   ];
   buildInputs = [
-    qtdeclarative
     cups
     kconfig
     kconfigwidgets
     kdbusaddons
     kiconthemes
     kcmutils
-    kio
     knotifications
     plasma-framework
     kwidgetsaddons
@@ -39,6 +37,8 @@ kdeApp {
   ];
   propagatedBuildInputs = [
     ki18n
+    kio
+    qtdeclarative
   ];
   meta = {
     license = [ lib.licenses.gpl2 ];
diff --git a/pkgs/desktops/plasma-5.4/kde-cli-tools.nix b/pkgs/desktops/plasma-5.4/kde-cli-tools.nix
index 045429af21b3..002186f7d2ab 100644
--- a/pkgs/desktops/plasma-5.4/kde-cli-tools.nix
+++ b/pkgs/desktops/plasma-5.4/kde-cli-tools.nix
@@ -7,9 +7,9 @@ plasmaPackage {
   name = "kde-cli-tools";
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [
-    kcmutils kconfig kdesu ki18n kiconthemes kwindowsystem
+    kcmutils kconfig kdesu kiconthemes kwindowsystem
   ];
-  propagatedBuildInputs = [ kdelibs4support qtsvg qtx11extras ];
+  propagatedBuildInputs = [ kdelibs4support ki18n qtsvg qtx11extras ];
   postInstall = ''
     wrapKDEProgram "$out/bin/kmimetypefinder5"
     wrapKDEProgram "$out/bin/ksvgtopng5"
diff --git a/pkgs/desktops/plasma-5.4/kde-gtk-config.nix b/pkgs/desktops/plasma-5.4/kde-gtk-config.nix
index d6a041220b2f..fb5059b7eb83 100644
--- a/pkgs/desktops/plasma-5.4/kde-gtk-config.nix
+++ b/pkgs/desktops/plasma-5.4/kde-gtk-config.nix
@@ -17,9 +17,9 @@ plasmaPackage {
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [
     glib gtk2 gtk3 karchive kcmutils kconfigwidgets kiconthemes
-    kio knewstuff
+    knewstuff
   ];
-  propagatedBuildInputs = [ ki18n ];
+  propagatedBuildInputs = [ ki18n kio ];
   cmakeFlags = [
     "-DGTK2_GLIBCONFIG_INCLUDE_DIR=${glib}/lib/glib-2.0/include"
     "-DGTK2_GDKCONFIG_INCLUDE_DIR=${gtk2}/lib/gtk-2.0/include"
diff --git a/pkgs/desktops/plasma-5.4/kdeplasma-addons.nix b/pkgs/desktops/plasma-5.4/kdeplasma-addons.nix
index ca52d23b4008..0d11a29c4231 100644
--- a/pkgs/desktops/plasma-5.4/kdeplasma-addons.nix
+++ b/pkgs/desktops/plasma-5.4/kdeplasma-addons.nix
@@ -11,8 +11,8 @@ plasmaPackage {
     kdoctools
   ];
   buildInputs = [
-    ibus kconfig kconfigwidgets kcoreaddons kcmutils kio
+    ibus kconfig kconfigwidgets kcoreaddons kcmutils
     knewstuff kross krunner kservice kunitconversion plasma-framework
   ];
-  propagatedBuildInputs = [ kdelibs4support qtdeclarative qtx11extras ];
+  propagatedBuildInputs = [ kdelibs4support kio qtdeclarative qtx11extras ];
 }
diff --git a/pkgs/desktops/plasma-5.4/khotkeys.nix b/pkgs/desktops/plasma-5.4/khotkeys.nix
index 484e59ac380f..a890ab6ee75b 100644
--- a/pkgs/desktops/plasma-5.4/khotkeys.nix
+++ b/pkgs/desktops/plasma-5.4/khotkeys.nix
@@ -7,8 +7,8 @@ plasmaPackage {
   name = "khotkeys";
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [
-    kcmutils kdbusaddons kio kxmlgui plasma-framework
+    kcmutils kdbusaddons kxmlgui plasma-framework
     plasma-workspace
   ];
-  propagatedBuildInputs = [ kdelibs4support kglobalaccel ki18n qtx11extras ];
+  propagatedBuildInputs = [ kdelibs4support kglobalaccel ki18n kio qtx11extras ];
 }
diff --git a/pkgs/desktops/plasma-5.4/kinfocenter.nix b/pkgs/desktops/plasma-5.4/kinfocenter.nix
index 62696505f8c3..4015507aa2ff 100644
--- a/pkgs/desktops/plasma-5.4/kinfocenter.nix
+++ b/pkgs/desktops/plasma-5.4/kinfocenter.nix
@@ -12,10 +12,10 @@ plasmaPackage {
   ];
   buildInputs = [
     kcmutils kcompletion kconfig kconfigwidgets kcoreaddons
-    kdbusaddons kiconthemes kio kpackage kservice kwidgetsaddons
+    kdbusaddons kiconthemes kpackage kservice kwidgetsaddons
     kxmlgui libraw1394 pciutils solid
   ];
-  propagatedBuildInputs = [ kdeclarative kdelibs4support ki18n ];
+  propagatedBuildInputs = [ kdeclarative kdelibs4support ki18n kio ];
   postInstall = ''
     wrapKDEProgram "$out/bin/kinfocenter"
   '';
diff --git a/pkgs/desktops/plasma-5.4/kmenuedit.nix b/pkgs/desktops/plasma-5.4/kmenuedit.nix
index a7a89678e67f..51e370562c1a 100644
--- a/pkgs/desktops/plasma-5.4/kmenuedit.nix
+++ b/pkgs/desktops/plasma-5.4/kmenuedit.nix
@@ -9,9 +9,9 @@ plasmaPackage {
     kdoctools
   ];
   buildInputs = [
-    kxmlgui kdbusaddons kiconthemes kio sonnet
+    kxmlgui kdbusaddons kiconthemes sonnet
   ];
-  propagatedBuildInputs = [ kdelibs4support ki18n ];
+  propagatedBuildInputs = [ kdelibs4support ki18n kio ];
   postInstall = ''
     wrapKDEProgram "$out/bin/kmenuedit"
   '';
diff --git a/pkgs/desktops/plasma-5.4/kwin/default.nix b/pkgs/desktops/plasma-5.4/kwin/default.nix
index e2d1cd62c6d2..33653ab9ef2a 100644
--- a/pkgs/desktops/plasma-5.4/kwin/default.nix
+++ b/pkgs/desktops/plasma-5.4/kwin/default.nix
@@ -15,12 +15,12 @@ plasmaPackage {
   ];
   buildInputs = [
     epoxy kcompletion kcmutils kconfig kconfigwidgets kcoreaddons
-    kcrash kdecoration kiconthemes kinit kio knewstuff knotifications
+    kcrash kdecoration kiconthemes kinit knewstuff knotifications
     kpackage kservice kwayland kwidgetsaddons kwindowsystem kxmlgui
     libinput libICE libSM plasma-framework qtdeclarative qtscript
     qtx11extras udev wayland xcb-util-cursor
   ];
-  propagatedBuildInputs = [ kactivities kdeclarative kglobalaccel ki18n ];
+  propagatedBuildInputs = [ kactivities kdeclarative kglobalaccel ki18n kio ];
   patches = [ ./kwin-import-plugin-follow-symlinks.patch ];
   postInstall = ''
     wrapKDEProgram "$out/bin/kwin_x11"
diff --git a/pkgs/desktops/plasma-5.4/plasma-mediacenter.nix b/pkgs/desktops/plasma-5.4/plasma-mediacenter.nix
index e1f2dab72308..9c528aa2de00 100644
--- a/pkgs/desktops/plasma-5.4/plasma-mediacenter.nix
+++ b/pkgs/desktops/plasma-5.4/plasma-mediacenter.nix
@@ -10,10 +10,10 @@ plasmaPackage {
     extra-cmake-modules
   ];
   buildInputs = [
-    kconfig kcoreaddons kguiaddons kio kservice plasma-framework
+    kconfig kcoreaddons kguiaddons kservice plasma-framework
     qtdeclarative qtmultimedia taglib
   ];
   propagatedBuildInputs = [
-    baloo kactivities kdeclarative kfilemetadata ki18n
+    baloo kactivities kdeclarative kfilemetadata ki18n kio
   ];
 }
diff --git a/pkgs/desktops/plasma-5.4/plasma-nm.nix b/pkgs/desktops/plasma-5.4/plasma-nm.nix
index b0904e957e68..5a4af534d314 100644
--- a/pkgs/desktops/plasma-5.4/plasma-nm.nix
+++ b/pkgs/desktops/plasma-5.4/plasma-nm.nix
@@ -15,12 +15,12 @@ plasmaPackage {
   ];
   buildInputs = [
     kcompletion kconfigwidgets kcoreaddons kdbusaddons kiconthemes
-    kinit kio kitemviews knotifications kservice kwallet
+    kinit kitemviews knotifications kservice kwallet
     kwidgetsaddons kwindowsystem kxmlgui
     mobile_broadband_provider_info modemmanager-qt networkmanager-qt
     openconnect plasma-framework solid
   ];
-  propagatedBuildInputs = [ kdeclarative kdelibs4support ki18n qtdeclarative ];
+  propagatedBuildInputs = [ kdeclarative kdelibs4support ki18n kio qtdeclarative ];
   postInstall = ''
     wrapKDEProgram "$out/bin/kde5-nm-connection-editor"
   '';
diff --git a/pkgs/desktops/plasma-5.4/powerdevil.nix b/pkgs/desktops/plasma-5.4/powerdevil.nix
index 15e28651fc13..08f7b4b70614 100644
--- a/pkgs/desktops/plasma-5.4/powerdevil.nix
+++ b/pkgs/desktops/plasma-5.4/powerdevil.nix
@@ -11,11 +11,11 @@ plasmaPackage {
     kdoctools
   ];
   buildInputs = [
-    kconfig kdbusaddons kio knotifyconfig libkscreen plasma-workspace
+    kconfig kdbusaddons knotifyconfig libkscreen plasma-workspace
     solid udev
   ];
   propagatedBuildInputs = [
-    kactivities kauth kdelibs4support kglobalaccel ki18n kidletime
+    kactivities kauth kdelibs4support kglobalaccel ki18n kio kidletime
     qtx11extras
   ];
 }
diff --git a/pkgs/desktops/plasma-5.4/systemsettings.nix b/pkgs/desktops/plasma-5.4/systemsettings.nix
index 1c3ddfa7b062..4c132e34f39d 100644
--- a/pkgs/desktops/plasma-5.4/systemsettings.nix
+++ b/pkgs/desktops/plasma-5.4/systemsettings.nix
@@ -10,10 +10,10 @@ plasmaPackage {
     kdoctools
   ];
   buildInputs = [
-    kitemviews kcmutils kio kservice kiconthemes kwindowsystem
+    kitemviews kcmutils kservice kiconthemes kwindowsystem
     kxmlgui kdbusaddons kconfig
   ];
-  propagatedBuildInputs = [ khtml ki18n ];
+  propagatedBuildInputs = [ khtml ki18n kio ];
   postInstall = ''
     wrapKDEProgram "$out/bin/systemsettings5"
   '';
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/baloo.nix b/pkgs/development/libraries/kde-frameworks-5.14/baloo.nix
index 621aeb4142ee..ce8a7a40e3d7 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/baloo.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/baloo.nix
@@ -7,10 +7,10 @@ kdeFramework {
   name = "baloo";
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [
-    kconfig kcrash kdbusaddons kio lmdb qtquick1 solid
+    kconfig kcrash kdbusaddons lmdb qtquick1 solid
   ];
   propagatedBuildInputs = [
-    kauth kcoreaddons kfilemetadata ki18n kidletime qtbase
+    kauth kcoreaddons kfilemetadata ki18n kio kidletime qtbase
   ];
   postInstall = ''
     wrapKDEProgram "$out/bin/baloo_file"
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/frameworkintegration.nix b/pkgs/development/libraries/kde-frameworks-5.14/frameworkintegration.nix
index 2470d5378b4a..26987c385ad5 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/frameworkintegration.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/frameworkintegration.nix
@@ -7,10 +7,10 @@ kdeFramework {
   name = "frameworkintegration";
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [
-    kbookmarks kcompletion kconfig kio knotifications kwidgetsaddons
+    kbookmarks kcompletion kconfig knotifications kwidgetsaddons
     libXcursor
   ];
-  propagatedBuildInputs = [ kconfigwidgets ki18n kiconthemes qtx11extras ];
+  propagatedBuildInputs = [ kconfigwidgets ki18n kio kiconthemes qtx11extras ];
   meta = {
     maintainers = [ lib.maintainers.ttuegel ];
   };
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/kactivities.nix b/pkgs/development/libraries/kde-frameworks-5.14/kactivities.nix
index 45ed7da463c3..fca69adf7dd1 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/kactivities.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/kactivities.nix
@@ -7,10 +7,12 @@ kdeFramework {
   name = "kactivities";
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [
-    boost kcmutils kconfig kcoreaddons kdbusaddons kio kservice
+    boost kcmutils kconfig kcoreaddons kdbusaddons kservice
     kwindowsystem kxmlgui
   ];
-  propagatedBuildInputs = [ kdeclarative kglobalaccel ki18n qtdeclarative ];
+  propagatedBuildInputs = [
+    kdeclarative kglobalaccel ki18n kio qtdeclarative
+  ];
   postInstall = ''
     wrapKDEProgram "$out/bin/kactivitymanagerd"
   '';
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/kdeclarative.nix b/pkgs/development/libraries/kde-frameworks-5.14/kdeclarative.nix
index d74f76ae1515..674587ba48e2 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/kdeclarative.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/kdeclarative.nix
@@ -7,9 +7,9 @@ kdeFramework {
   name = "kdeclarative";
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [
-    epoxy kguiaddons kiconthemes kio kwidgetsaddons kwindowsystem
+    epoxy kguiaddons kiconthemes kwidgetsaddons kwindowsystem
   ];
-  propagatedBuildInputs = [ kconfig kglobalaccel ki18n kpackage qtdeclarative ];
+  propagatedBuildInputs = [ kconfig kglobalaccel ki18n kio kpackage qtdeclarative ];
   postInstall = ''
     wrapKDEProgram "$out/bin/kpackagelauncherqml"
   '';
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/kdelibs4support.nix b/pkgs/development/libraries/kde-frameworks-5.14/kdelibs4support.nix
index fedba82ccdfd..0dd5c4157612 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/kdelibs4support.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/kdelibs4support.nix
@@ -13,12 +13,12 @@ kdeFramework {
   name = "kdelibs4support";
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [
-    kcompletion kconfig kio kservice kwidgetsaddons
+    kcompletion kconfig kservice kwidgetsaddons
     kxmlgui networkmanager qtsvg qtx11extras xlibs.libSM
   ];
   propagatedBuildInputs = [
     kauth karchive kconfigwidgets kcoreaddons kcrash kdbusaddons
-    kdesignerplugin kemoticons kglobalaccel kguiaddons ki18n
+    kdesignerplugin kemoticons kglobalaccel kguiaddons ki18n kio
     kiconthemes kitemmodels kinit knotifications kparts ktextwidgets
     kunitconversion kwindowsystem
   ];
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/kdesignerplugin.nix b/pkgs/development/libraries/kde-frameworks-5.14/kdesignerplugin.nix
index 100d16d64bc6..dea0e8e896d3 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/kdesignerplugin.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/kdesignerplugin.nix
@@ -21,9 +21,10 @@ kdeFramework {
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [
     kcompletion kconfig kconfigwidgets kcoreaddons kdewebkit
-    kiconthemes kio kitemviews kplotting ktextwidgets kwidgetsaddons
+    kiconthemes kitemviews kplotting ktextwidgets kwidgetsaddons
     kxmlgui sonnet
   ];
+  propagatedBuildInputs = [ kio ];
   meta = {
     maintainers = [ lib.maintainers.ttuegel ];
   };
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/kdewebkit.nix b/pkgs/development/libraries/kde-frameworks-5.14/kdewebkit.nix
index 1922eaf010c3..d361313d1d49 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/kdewebkit.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/kdewebkit.nix
@@ -5,8 +5,8 @@
 kdeFramework {
   name = "kdewebkit";
   nativeBuildInputs = [ extra-cmake-modules ];
-  buildInputs = [ kconfig kcoreaddons kio kjobwidgets kparts kservice kwallet ];
-  propagatedBuildInputs = [ ki18n qtwebkit ];
+  buildInputs = [ kconfig kcoreaddons kjobwidgets kparts kservice kwallet ];
+  propagatedBuildInputs = [ ki18n kio qtwebkit ];
   meta = {
     maintainers = [ lib.maintainers.ttuegel ];
   };
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/kinit/default.nix b/pkgs/development/libraries/kde-frameworks-5.14/kinit/default.nix
index 8caf17acd1a1..da4d1de52184 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/kinit/default.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/kinit/default.nix
@@ -8,8 +8,8 @@
 kdeFramework {
   name = "kinit";
   nativeBuildInputs = [ extra-cmake-modules kdoctools libcap_progs ];
-  buildInputs = [ kconfig kcrash kio kservice kwindowsystem libcap ];
-  propagatedBuildInputs = [ ki18n ];
+  buildInputs = [ kconfig kcrash kservice kwindowsystem libcap ];
+  propagatedBuildInputs = [ ki18n kio ];
   patches = [ ./0001-kinit-libpath.patch ];
   meta = {
     maintainers = [ lib.maintainers.ttuegel ];
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/knewstuff.nix b/pkgs/development/libraries/kde-frameworks-5.14/knewstuff.nix
index 631c431124b9..5bcd6f301462 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/knewstuff.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/knewstuff.nix
@@ -7,10 +7,10 @@ kdeFramework {
   name = "knewstuff";
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [
-    karchive kcompletion kconfig kcoreaddons kiconthemes kio
+    karchive kcompletion kconfig kcoreaddons kiconthemes
     kitemviews ktextwidgets kwidgetsaddons
   ];
-  propagatedBuildInputs = [ attica ki18n kservice kxmlgui ];
+  propagatedBuildInputs = [ attica ki18n kio kservice kxmlgui ];
   meta = {
     maintainers = [ lib.maintainers.ttuegel ];
   };
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/knotifyconfig.nix b/pkgs/development/libraries/kde-frameworks-5.14/knotifyconfig.nix
index c4b3408a7944..dd99d2d4f1e5 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/knotifyconfig.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/knotifyconfig.nix
@@ -5,8 +5,8 @@
 kdeFramework {
   name = "knotifyconfig";
   nativeBuildInputs = [ extra-cmake-modules ];
-  buildInputs = [ kcompletion kconfig kio phonon ];
-  propagatedBuildInputs = [ ki18n ];
+  buildInputs = [ kcompletion kconfig phonon ];
+  propagatedBuildInputs = [ ki18n kio ];
   meta = {
     maintainers = [ lib.maintainers.ttuegel ];
   };
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/krunner.nix b/pkgs/development/libraries/kde-frameworks-5.14/krunner.nix
index 0891654eb884..12d2b54d0eb3 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/krunner.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/krunner.nix
@@ -7,9 +7,9 @@ kdeFramework {
   name = "krunner";
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [
-    kconfig kcoreaddons kio kservice qtquick1 solid threadweaver
+    kconfig kcoreaddons kservice qtquick1 solid threadweaver
   ];
-  propagatedBuildInputs = [ ki18n plasma-framework ];
+  propagatedBuildInputs = [ ki18n kio plasma-framework ];
   meta = {
     maintainers = [ lib.maintainers.ttuegel ];
   };
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/ktexteditor/default.nix b/pkgs/development/libraries/kde-frameworks-5.14/ktexteditor/default.nix
index e4b6cfd1e44e..ca43495159d4 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/ktexteditor/default.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/ktexteditor/default.nix
@@ -7,10 +7,10 @@ kdeFramework {
   name = "ktexteditor";
   nativeBuildInputs = [ extra-cmake-modules perl ];
   buildInputs = [
-    karchive kconfig kguiaddons kiconthemes kio kparts qtscript
+    karchive kconfig kguiaddons kiconthemes kparts qtscript
     qtxmlpatterns sonnet
   ];
-  propagatedBuildInputs = [ ki18n ];
+  propagatedBuildInputs = [ ki18n kio ];
   patches = [ ./0001-no-qcoreapplication.patch ];
   meta = {
     maintainers = [ lib.maintainers.ttuegel ];
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/plasma-framework/default.nix b/pkgs/development/libraries/kde-frameworks-5.14/plasma-framework/default.nix
index e8e873d0cb9d..0e53e1c13f8c 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/plasma-framework/default.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/plasma-framework/default.nix
@@ -10,10 +10,10 @@ kdeFramework {
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [
     karchive kconfig kconfigwidgets kcoreaddons kdbusaddons kguiaddons
-    kiconthemes kio knotifications kwindowsystem kxmlgui qtscript
+    kiconthemes knotifications kwindowsystem kxmlgui qtscript
   ];
   propagatedBuildInputs = [
-    kactivities kdeclarative kglobalaccel ki18n kpackage kservice
+    kactivities kdeclarative kglobalaccel ki18n kio kpackage kservice
     qtx11extras
   ];
   postInstall = ''
