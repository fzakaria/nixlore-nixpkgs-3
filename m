From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde_workspace: Adds missing buildInputs
Date: Sun, 10 Sep 2017 20:13:47 +0000
Message-ID: <29219.patch.84efd8f0da8f@nixpkgs.nixlore.dev>
In-Reply-To: <29219@nixpkgs.nixlore.dev>
References: <29219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29219/commits/84efd8f0da8f2e8aa285c042f7d5e1ff23437e12
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-4.14/kde-workspace.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/kde-4.14/kde-workspace.nix b/pkgs/desktops/kde-4.14/kde-workspace.nix
index 5aeba4be3a6e..d23b86596b59 100644
--- a/pkgs/desktops/kde-4.14/kde-workspace.nix
+++ b/pkgs/desktops/kde-4.14/kde-workspace.nix
@@ -1,7 +1,7 @@
 { stdenv, kde, kdelibs, qimageblitz, libdbusmenu_qt, xorg, lm_sensors
 , pciutils, libraw1394, libusb1, python, libqalculate, akonadi
 , xkeyboard_config, kdepimlibs, pam, boost, gpsd, prison
-, libjpeg, pkgconfig, kactivities, qjson, udev, fetchurl
+, libjpeg, pkgconfig, kactivities, qjson, udev, fetchurl, cln
 }:
 
 kde {
@@ -11,11 +11,11 @@ kde {
     [ kdelibs qimageblitz libdbusmenu_qt xorg.libxcb xorg.xcbutilimage libjpeg
       xorg.xcbutilrenderutil xorg.xcbutilkeysyms xorg.libpthreadstubs xorg.libXdmcp
       xorg.libxkbfile xorg.libXcomposite  xorg.libXtst
-      xorg.libXdamage xorg.libXft
+      xorg.libXdamage xorg.libXft xorg.libXScrnSaver
 
       python boost qjson lm_sensors /* gpsd */ libraw1394 pciutils udev
       akonadi pam libusb1 libqalculate kdepimlibs  prison
-      kactivities
+      kactivities cln
     ];
 
   patches = [ ./files/ksysguard-0001-disable-signalplottertest.patch ];
