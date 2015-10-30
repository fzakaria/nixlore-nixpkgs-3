From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] plasma-workspace: propagate runtime dependencies
Date: Fri, 30 Oct 2015 21:47:17 +0000
Message-ID: <10731.patch.55c5d17e1b38@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/55c5d17e1b38ff06cb3d56ef77a4c74473e6692e
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.4/plasma-workspace/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix b/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
index 6ccce9dec0ec..6ecc56cdb301 100644
--- a/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
+++ b/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
@@ -7,7 +7,7 @@
 , pam, phonon, plasma-framework, qtquick1, qtscript, qtx11extras, wayland
 , libksysguard, bash, coreutils, gnused, gnugrep, socat, kconfig
 , kinit, kservice, makeKDEWrapper, qttools, dbus_tools, mkfontdir, xmessage
-, xprop, xrdb, xset, xsetroot, solid
+, xprop, xrdb, xset, xsetroot, solid, qtquickcontrols
 }:
 
 plasmaPackage {
@@ -20,13 +20,13 @@ plasmaPackage {
   buildInputs = [
     kcmutils kcrash kdbusaddons kdesu kdewebkit kjsembed knewstuff
     knotifyconfig kpackage ktextwidgets kwallet kwayland kxmlrpcclient
-    libdbusmenu libSM libXcursor networkmanager-qt pam phonon qtquick1
-    qtscript qtx11extras solid wayland
+    libdbusmenu libSM libXcursor networkmanager-qt pam phonon
+    qtscript wayland
   ];
   propagatedBuildInputs = [
     baloo kactivities kdeclarative kdelibs4support kglobalaccel
     kidletime krunner ktexteditor kwin libkscreen libksysguard
-    plasma-framework
+    plasma-framework qtquick1 qtquickcontrols qtx11extras solid
   ];
   patches = [ ./0001-startkde-NixOS-patches.patch ];
 
@@ -39,6 +39,7 @@ plasmaPackage {
       --replace kdostartupconfig5 $out/bin/kdostartupconfig5
   '';
   postInstall = ''
+    export QT_WRAPPER_IMPURE=1
     wrapKDEProgram "$out/bin/ksmserver"
     wrapKDEProgram "$out/bin/plasmawindowed"
     wrapKDEProgram "$out/bin/kcminit_startup"
