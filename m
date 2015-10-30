From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] plasma54.plasma-desktop: add missing dependencies
Date: Fri, 30 Oct 2015 21:46:35 +0000
Message-ID: <10731.patch.998f234d1a5a@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/998f234d1a5a3dbf8abaab86ac5fbf598c7b6f16
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plasma-5.4/plasma-desktop/default.nix     | 96 ++++---------------
 1 file changed, 16 insertions(+), 80 deletions(-)

diff --git a/pkgs/desktops/plasma-5.4/plasma-desktop/default.nix b/pkgs/desktops/plasma-5.4/plasma-desktop/default.nix
index b89496dfd795..934d4c1643d9 100644
--- a/pkgs/desktops/plasma-5.4/plasma-desktop/default.nix
+++ b/pkgs/desktops/plasma-5.4/plasma-desktop/default.nix
@@ -1,46 +1,12 @@
-{ plasmaPackage
-, substituteAll
-, extra-cmake-modules
-, kdoctools
-, attica
-, baloo
-, boost
-, fontconfig
-, kactivities
-, kauth
-, kcmutils
-, kdbusaddons
-, kdeclarative
-, kded
-, kdelibs4support
-, kemoticons
-, kglobalaccel
-, ki18n
-, kitemmodels
-, knewstuff
-, knotifications
-, knotifyconfig
-, kpeople
-, krunner
-, kwallet
-, kwin
-, phonon
-, plasma-framework
-, plasma-workspace
-, qtdeclarative
-, qtx11extras
-, qtsvg
-, libXcursor
-, libXft
-, libxkbfile
-, xf86inputevdev
-, xf86inputsynaptics
-, xinput
-, xkeyboard_config
-, xorgserver
-, libcanberra_kde
-, libpulseaudio
-, utillinux
+{ plasmaPackage, substituteAll, extra-cmake-modules, kdoctools
+, attica, baloo, boost, fontconfig, kactivities, kauth, kcmutils
+, kdbusaddons, kdeclarative, kded, kdelibs4support, kemoticons
+, kglobalaccel, ki18n, kitemmodels, knewstuff, knotifications
+, knotifyconfig, kpeople, krunner, kwallet, kwin, phonon
+, plasma-framework, plasma-workspace, qtdeclarative, qtx11extras
+, qtsvg, libXcursor, libXft, libxkbfile, xf86inputevdev
+, xf86inputsynaptics, xinput, xkeyboard_config, xorgserver
+, libcanberra_kde, libpulseaudio, utillinux
 }:
 
 plasmaPackage {
@@ -50,43 +16,13 @@ plasmaPackage {
     kdoctools
   ];
   buildInputs = [
-    attica
-    baloo
-    boost
-    fontconfig
-    kactivities
-    kauth
-    kcmutils
-    kdbusaddons
-    kdeclarative
-    kded
-    kdelibs4support
-    kemoticons
-    kglobalaccel
-    ki18n
-    kitemmodels
-    knewstuff
-    knotifications
-    knotifyconfig
-    kpeople
-    krunner
-    kwallet
-    kwin
-    libcanberra_kde
-    libXcursor
-    libpulseaudio
-    libXft
-    libxkbfile
-    phonon
-    plasma-framework
-    plasma-workspace
-    qtdeclarative
-    qtx11extras
-    qtsvg
-    xf86inputevdev
-    xf86inputsynaptics
-    xkeyboard_config
-    xinput
+    attica baloo boost fontconfig kactivities kauth kcmutils
+    kdbusaddons kdeclarative kded kdelibs4support kemoticons
+    kglobalaccel ki18n kitemmodels knewstuff knotifications
+    knotifyconfig kpeople krunner kwallet kwin libcanberra_kde
+    libXcursor libpulseaudio libXft libxkbfile phonon plasma-framework
+    plasma-workspace qtdeclarative qtx11extras qtsvg xf86inputevdev
+    xf86inputsynaptics xkeyboard_config xinput
   ];
   patches = [
     (substituteAll {
