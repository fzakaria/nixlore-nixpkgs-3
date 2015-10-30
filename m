From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] propagate bluez-qt dependencies
Date: Fri, 30 Oct 2015 21:46:39 +0000
Message-ID: <10731.patch.a5eafc16e02a@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/a5eafc16e02a0589bbbafdfe219c793425c66e07
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.4/bluedevil.nix | 32 ++++++--------------------
 1 file changed, 7 insertions(+), 25 deletions(-)

diff --git a/pkgs/desktops/plasma-5.4/bluedevil.nix b/pkgs/desktops/plasma-5.4/bluedevil.nix
index 208540c4c796..e9d368020d3b 100644
--- a/pkgs/desktops/plasma-5.4/bluedevil.nix
+++ b/pkgs/desktops/plasma-5.4/bluedevil.nix
@@ -1,17 +1,6 @@
-{ plasmaPackage
-, extra-cmake-modules
-, bluez-qt
-, kcoreaddons
-, kdbusaddons
-, kded
-, ki18n
-, kiconthemes
-, kio
-, knotifications
-, kwidgetsaddons
-, kwindowsystem
-, plasma-framework
-, qtdeclarative
+{ plasmaPackage, extra-cmake-modules, bluez-qt, kcoreaddons
+, kdbusaddons, kded, ki18n, kiconthemes, kio, knotifications
+, kwidgetsaddons, kwindowsystem, plasma-framework, qtdeclarative
 , shared_mime_info
 }:
 
@@ -19,18 +8,11 @@ plasmaPackage {
   name = "bluedevil";
   nativeBuildInputs = [ extra-cmake-modules shared_mime_info ];
   buildInputs = [
-    bluez-qt
-    kcoreaddons
-    kdbusaddons
-    kded
-    ki18n
-    kiconthemes
-    kio
-    knotifications
+    kcoreaddons kdbusaddons kded kiconthemes knotifications
     kwidgetsaddons
-    kwindowsystem
-    plasma-framework
-    qtdeclarative
+  ];
+  propagatedBuildInputs = [
+    baloo bluez-qt ki18n kio kwindowsystem plasma-framework qtdeclarative
   ];
   postInstall = ''
     wrapKDEProgram "$out/bin/bluedevil-wizard"
