From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] propagate kfilemetadata dependencies
Date: Fri, 30 Oct 2015 21:46:46 +0000
Message-ID: <10731.patch.57bbea240f37@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/57bbea240f3728376978dbcca7f439b2e51d903e
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde-apps-15.08/baloo-widgets.nix | 2 +-
 pkgs/applications/kde-apps-15.08/dolphin.nix       | 2 +-
 pkgs/desktops/plasma-5.4/plasma-mediacenter.nix    | 7 +++----
 3 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/kde-apps-15.08/baloo-widgets.nix b/pkgs/applications/kde-apps-15.08/baloo-widgets.nix
index 6f469d19c85c..f7edbb4b01d1 100644
--- a/pkgs/applications/kde-apps-15.08/baloo-widgets.nix
+++ b/pkgs/applications/kde-apps-15.08/baloo-widgets.nix
@@ -22,11 +22,11 @@ kdeApp {
     kio
     ki18n
     kservice
-    kfilemetadata
   ];
   propagatedBuildInputs = [
     baloo
     kdelibs4support
+    kfilemetadata
   ];
   meta = {
     license = [ lib.licenses.lgpl21 ];
diff --git a/pkgs/applications/kde-apps-15.08/dolphin.nix b/pkgs/applications/kde-apps-15.08/dolphin.nix
index 54657606d928..b92543ed831b 100644
--- a/pkgs/applications/kde-apps-15.08/dolphin.nix
+++ b/pkgs/applications/kde-apps-15.08/dolphin.nix
@@ -51,12 +51,12 @@ kdeApp {
     knotifications
     phonon
     baloo-widgets
-    kfilemetadata
   ];
   propagatedBuildInputs = [
     baloo
     kactivities
     kdelibs4support
+    kfilemetadata
   ];
   meta = {
     license = with lib.licenses; [ gpl2 fdl12 ];
diff --git a/pkgs/desktops/plasma-5.4/plasma-mediacenter.nix b/pkgs/desktops/plasma-5.4/plasma-mediacenter.nix
index d86d9f1c6872..74b4bece7e28 100644
--- a/pkgs/desktops/plasma-5.4/plasma-mediacenter.nix
+++ b/pkgs/desktops/plasma-5.4/plasma-mediacenter.nix
@@ -10,9 +10,8 @@ plasmaPackage {
     extra-cmake-modules
   ];
   buildInputs = [
-    kconfig kcoreaddons kguiaddons ki18n kio
-    kservice kfilemetadata plasma-framework qtdeclarative qtmultimedia
-    taglib
+    kconfig kcoreaddons kguiaddons ki18n kio kservice plasma-framework
+    qtdeclarative qtmultimedia taglib
   ];
-  propagatedBuildInputs = [ baloo kactivities kdeclarative ];
+  propagatedBuildInputs = [ baloo kactivities kdeclarative kfilemetadata ];
 }
