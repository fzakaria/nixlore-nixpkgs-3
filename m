From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] propagate kpeople dependencies
Date: Fri, 30 Oct 2015 21:46:52 +0000
Message-ID: <10731.patch.308babd8a16b@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/308babd8a16bbcbe7fd02ac2ec74b3dd20cdb5a6
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.4/plasma-desktop/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/plasma-5.4/plasma-desktop/default.nix b/pkgs/desktops/plasma-5.4/plasma-desktop/default.nix
index 83f1d0c0d06c..4b4617164374 100644
--- a/pkgs/desktops/plasma-5.4/plasma-desktop/default.nix
+++ b/pkgs/desktops/plasma-5.4/plasma-desktop/default.nix
@@ -16,16 +16,15 @@ plasmaPackage {
     kdoctools
   ];
   buildInputs = [
-    attica boost fontconfig kcmutils kdbusaddons kded
-    kitemmodels knewstuff knotifications
-    knotifyconfig kpeople krunner kwallet kwin libcanberra_kde
-    libXcursor libpulseaudio libXft libxkbfile phonon plasma-framework
-    plasma-workspace qtdeclarative qtx11extras qtsvg xf86inputevdev
-    xf86inputsynaptics xkeyboard_config xinput
+    attica boost fontconfig kcmutils kdbusaddons kded kitemmodels
+    knewstuff knotifications knotifyconfig krunner kwallet kwin
+    libcanberra_kde libXcursor libpulseaudio libXft libxkbfile phonon
+    plasma-framework plasma-workspace qtdeclarative qtx11extras qtsvg
+    xf86inputevdev xf86inputsynaptics xkeyboard_config xinput
   ];
   propagatedBuildInputs = [
     baloo kactivities kauth kdeclarative kdelibs4support kemoticons
-    kglobalaccel ki18n
+    kglobalaccel ki18n kpeople
   ];
   patches = [
     (substituteAll {
