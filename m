From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] propagate khtml dependencies
Date: Fri, 30 Oct 2015 21:46:48 +0000
Message-ID: <10731.patch.644045a8940b@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/644045a8940bb54fb963e0a89687d806c999cfe2
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde-apps-15.08/ark.nix    |  4 ++-
 pkgs/desktops/plasma-5.4/khelpcenter.nix    | 26 ++++-------------
 pkgs/desktops/plasma-5.4/systemsettings.nix | 31 ++++-----------------
 3 files changed, 14 insertions(+), 47 deletions(-)

diff --git a/pkgs/applications/kde-apps-15.08/ark.nix b/pkgs/applications/kde-apps-15.08/ark.nix
index b0bf81e0b5bb..816adaaa7ed3 100644
--- a/pkgs/applications/kde-apps-15.08/ark.nix
+++ b/pkgs/applications/kde-apps-15.08/ark.nix
@@ -29,13 +29,15 @@ kdeApp {
     kdbusaddons
     ki18n
     kiconthemes
-    khtml
     kio
     kservice
     kpty
     kwidgetsaddons
     libarchive
   ];
+  propagatedBuildInputs = [
+    khtml
+  ];
   meta = {
     license = with lib.licenses; [ gpl2 lgpl3 ];
     maintainers = [ lib.maintainers.ttuegel ];
diff --git a/pkgs/desktops/plasma-5.4/khelpcenter.nix b/pkgs/desktops/plasma-5.4/khelpcenter.nix
index dc7afd348c45..5ed93f6199ef 100644
--- a/pkgs/desktops/plasma-5.4/khelpcenter.nix
+++ b/pkgs/desktops/plasma-5.4/khelpcenter.nix
@@ -1,15 +1,6 @@
-{ plasmaPackage
-, extra-cmake-modules
-, kdoctools
-, kconfig
-, kcoreaddons
-, kdbusaddons
-, ki18n
-, kinit
-, kcmutils
-, kdelibs4support
-, khtml
-, kservice
+{ plasmaPackage, extra-cmake-modules, kdoctools, kconfig
+, kcoreaddons, kdbusaddons, ki18n, kinit, kcmutils, kdelibs4support
+, khtml, kservice
 }:
 
 plasmaPackage {
@@ -19,16 +10,9 @@ plasmaPackage {
     kdoctools
   ];
   buildInputs = [
-    kconfig
-    kcoreaddons
-    kdbusaddons
-    ki18n
-    kinit
-    kcmutils
-    kdelibs4support
-    khtml
-    kservice
+    kconfig kcoreaddons kdbusaddons ki18n kinit kcmutils kservice
   ];
+  propagatedBuildInputs = [ kdelibs4support khtml ];
   postInstall = ''
     wrapKDEProgram "$out/bin/khelpcenter"
   '';
diff --git a/pkgs/desktops/plasma-5.4/systemsettings.nix b/pkgs/desktops/plasma-5.4/systemsettings.nix
index 089dc2790665..36b9d322f19f 100644
--- a/pkgs/desktops/plasma-5.4/systemsettings.nix
+++ b/pkgs/desktops/plasma-5.4/systemsettings.nix
@@ -1,17 +1,6 @@
-{ plasmaPackage
-, extra-cmake-modules
-, kdoctools
-, kitemviews
-, kcmutils
-, ki18n
-, kio
-, kservice
-, kiconthemes
-, kwindowsystem
-, kxmlgui
-, kdbusaddons
-, kconfig
-, khtml
+{ plasmaPackage, extra-cmake-modules, kdoctools, kitemviews
+, kcmutils, ki18n, kio, kservice, kiconthemes, kwindowsystem
+, kxmlgui, kdbusaddons, kconfig, khtml
 }:
 
 plasmaPackage {
@@ -21,18 +10,10 @@ plasmaPackage {
     kdoctools
   ];
   buildInputs = [
-    kitemviews
-    kcmutils
-    ki18n
-    kio
-    kservice
-    kiconthemes
-    kwindowsystem
-    kxmlgui
-    kdbusaddons
-    kconfig
-    khtml
+    kitemviews kcmutils ki18n kio kservice kiconthemes kwindowsystem
+    kxmlgui kdbusaddons kconfig
   ];
+  propagatedBuildInputs = [ khtml ];
   postInstall = ''
     wrapKDEProgram "$out/bin/systemsettings5"
   '';
