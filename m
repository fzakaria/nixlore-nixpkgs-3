From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde5: fix plasma build
Date: Wed, 08 Jun 2016 20:43:40 +0000
Message-ID: <16077.patch.8162fd39225f@nixpkgs.nixlore.dev>
In-Reply-To: <16077@nixpkgs.nixlore.dev>
References: <16077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16077/commits/8162fd39225f25adb4ed13542eaaebdc9aa14203
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://hydra.nixos.org/build/36743787/log/raw

CMake Error at /nix/store/0l3swqskvpqndhcz22qp45x61d34fsxr-cmake-3.4.3/share/cmake-3.4/Modules/CMakeFindDependencyMacro.cmake:65 (find_package):
  By not providing "FindKF5SysGuard.cmake" in CMAKE_MODULE_PATH this project
  has asked CMake to find a package configuration file provided by
  "KF5SysGuard", but CMake did not find one.

  Could not find a package configuration file provided by "KF5SysGuard" with
  any of the following names:

    KF5SysGuardConfig.cmake
    kf5sysguard-config.cmake

  Add the installation prefix of "KF5SysGuard" to CMAKE_PREFIX_PATH or set
  "KF5SysGuard_DIR" to a directory containing one of the above files.  If
  "KF5SysGuard" provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/ciiwri0pz99kph3qmpsiwhxpxrhxkb1b-plasma-workspace-5.6.4-dev/lib/cmake/LibTaskManager/LibTaskManagerConfig.cmake:71 (find_dependency)
  CMakeLists.txt:54 (find_package)
---
 pkgs/desktops/kde-5/plasma-5.6/kdeplasma-addons.nix       | 3 ++-
 pkgs/desktops/kde-5/plasma-5.6/plasma-desktop/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/kde-5/plasma-5.6/kdeplasma-addons.nix b/pkgs/desktops/kde-5/plasma-5.6/kdeplasma-addons.nix
index 570112e44804..6dd57b96cc87 100644
--- a/pkgs/desktops/kde-5/plasma-5.6/kdeplasma-addons.nix
+++ b/pkgs/desktops/kde-5/plasma-5.6/kdeplasma-addons.nix
@@ -2,6 +2,7 @@
 , kconfigwidgets, kcoreaddons, kcmutils, kdelibs4support, ki18n
 , kio, knewstuff, kross, krunner, kservice, kunitconversion
 , plasma-framework, plasma-workspace, qtdeclarative, qtx11extras
+, libksysguard
 }:
 
 plasmaPackage {
@@ -13,6 +14,6 @@ plasmaPackage {
   propagatedBuildInputs = [
     kdelibs4support kio kross krunner plasma-framework plasma-workspace
     qtdeclarative qtx11extras ibus kconfig kconfigwidgets kcoreaddons kcmutils
-    knewstuff kservice kunitconversion
+    knewstuff kservice kunitconversion libksysguard
   ];
 }
diff --git a/pkgs/desktops/kde-5/plasma-5.6/plasma-desktop/default.nix b/pkgs/desktops/kde-5/plasma-5.6/plasma-desktop/default.nix
index ca09e15bc44d..466b4ac9f445 100644
--- a/pkgs/desktops/kde-5/plasma-5.6/plasma-desktop/default.nix
+++ b/pkgs/desktops/kde-5/plasma-5.6/plasma-desktop/default.nix
@@ -7,7 +7,7 @@
 , qtsvg, libXcursor, libXft, libxkbfile, xf86inputevdev
 , xf86inputsynaptics, xinput, xkeyboard_config, xorgserver
 , libcanberra_kde, libpulseaudio, makeQtWrapper, utillinux
-, qtquickcontrols
+, qtquickcontrols, libksysguard
 }:
 
 plasmaPackage rec {
@@ -24,7 +24,7 @@ plasmaPackage rec {
     xf86inputsynaptics xkeyboard_config xinput baloo kactivities kauth
     kdeclarative kdelibs4support kemoticons kglobalaccel ki18n kpeople krunner
     kwin plasma-framework plasma-workspace qtdeclarative
-    qtquickcontrols qtx11extras
+    qtquickcontrols qtx11extras libksysguard
   ];
   patches = [
     ./0001-qt-5.5-QML-import-paths.patch
