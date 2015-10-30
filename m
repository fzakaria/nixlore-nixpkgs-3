From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] propagate plasma-workspace dependencies
Date: Fri, 30 Oct 2015 21:47:01 +0000
Message-ID: <10731.patch.a543b456308c@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/a543b456308c64ccc81e8640ace731731f322a57
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.4/khotkeys.nix               | 5 +++--
 pkgs/desktops/plasma-5.4/plasma-desktop/default.nix | 9 +++++----
 pkgs/desktops/plasma-5.4/powerdevil.nix             | 4 ++--
 3 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/plasma-5.4/khotkeys.nix b/pkgs/desktops/plasma-5.4/khotkeys.nix
index 2f520bc021f4..141320e6b3e6 100644
--- a/pkgs/desktops/plasma-5.4/khotkeys.nix
+++ b/pkgs/desktops/plasma-5.4/khotkeys.nix
@@ -7,9 +7,10 @@ plasmaPackage {
   name = "khotkeys";
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [
-    kcmutils kdbusaddons kxmlgui plasma-workspace
+    kcmutils kdbusaddons kxmlgui
   ];
   propagatedBuildInputs = [
-    kdelibs4support kglobalaccel ki18n kio plasma-framework qtx11extras
+    kdelibs4support kglobalaccel ki18n kio plasma-framework
+    plasma-workspace qtx11extras
   ];
 }
diff --git a/pkgs/desktops/plasma-5.4/plasma-desktop/default.nix b/pkgs/desktops/plasma-5.4/plasma-desktop/default.nix
index 53b53ec3100c..c2fc98517307 100644
--- a/pkgs/desktops/plasma-5.4/plasma-desktop/default.nix
+++ b/pkgs/desktops/plasma-5.4/plasma-desktop/default.nix
@@ -17,14 +17,15 @@ plasmaPackage {
   ];
   buildInputs = [
     attica boost fontconfig kcmutils kdbusaddons kded kitemmodels
-    knewstuff knotifications knotifyconfig kwallet
-    libcanberra_kde libXcursor libpulseaudio libXft libxkbfile phonon
-    plasma-workspace qtdeclarative qtx11extras qtsvg
-    xf86inputevdev xf86inputsynaptics xkeyboard_config xinput
+    knewstuff knotifications knotifyconfig kwallet libcanberra_kde
+    libXcursor libpulseaudio libXft libxkbfile phonon qtdeclarative
+    qtx11extras qtsvg xf86inputevdev xf86inputsynaptics
+    xkeyboard_config xinput
   ];
   propagatedBuildInputs = [
     baloo kactivities kauth kdeclarative kdelibs4support kemoticons
     kglobalaccel ki18n kpeople krunner kwin plasma-framework
+    plasma-workspace
   ];
   patches = [
     (substituteAll {
diff --git a/pkgs/desktops/plasma-5.4/powerdevil.nix b/pkgs/desktops/plasma-5.4/powerdevil.nix
index 61398592d1fd..4b57a2e0a798 100644
--- a/pkgs/desktops/plasma-5.4/powerdevil.nix
+++ b/pkgs/desktops/plasma-5.4/powerdevil.nix
@@ -11,10 +11,10 @@ plasmaPackage {
     kdoctools
   ];
   buildInputs = [
-    kconfig kdbusaddons knotifyconfig plasma-workspace solid udev
+    kconfig kdbusaddons knotifyconfig solid udev
   ];
   propagatedBuildInputs = [
     kactivities kauth kdelibs4support kglobalaccel ki18n kio kidletime
-    libkscreen qtx11extras
+    libkscreen plasma-workspace qtx11extras
   ];
 }
