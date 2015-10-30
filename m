From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] propagate ktexteditor dependencies
Date: Fri, 30 Oct 2015 21:46:55 +0000
Message-ID: <10731.patch.15a9aaa5abf3@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/15a9aaa5abf33efe73da6a77bba539e1f1f7d7a3
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde-apps-15.08/dolphin.nix          | 2 +-
 pkgs/applications/kde-apps-15.08/kate.nix             | 2 +-
 pkgs/desktops/plasma-5.4/plasma-workspace/default.nix | 4 ++--
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/kde-apps-15.08/dolphin.nix b/pkgs/applications/kde-apps-15.08/dolphin.nix
index 9c42152a1531..e5a0857c7f4c 100644
--- a/pkgs/applications/kde-apps-15.08/dolphin.nix
+++ b/pkgs/applications/kde-apps-15.08/dolphin.nix
@@ -44,7 +44,6 @@ kdeApp {
     solid
     kiconthemes
     kcompletion
-    ktexteditor
     kwindowsystem
     knotifications
     phonon
@@ -57,6 +56,7 @@ kdeApp {
     kfilemetadata
     ki18n
     kio
+    ktexteditor
   ];
   meta = {
     license = with lib.licenses; [ gpl2 fdl12 ];
diff --git a/pkgs/applications/kde-apps-15.08/kate.nix b/pkgs/applications/kde-apps-15.08/kate.nix
index 1a79791599e2..1053d97d4120 100644
--- a/pkgs/applications/kde-apps-15.08/kate.nix
+++ b/pkgs/applications/kde-apps-15.08/kate.nix
@@ -41,7 +41,6 @@ kdeApp {
     kinit
     kjobwidgets
     kparts
-    ktexteditor
     kwindowsystem
     kxmlgui
     kdbusaddons
@@ -57,6 +56,7 @@ kdeApp {
     kactivities
     ki18n
     kio
+    ktexteditor
   ];
   meta = {
     license = with lib.licenses; [ gpl3 lgpl3 lgpl2 ];
diff --git a/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix b/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
index d9eddf050b91..fe860f2956ff 100644
--- a/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
+++ b/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
@@ -18,14 +18,14 @@ plasmaPackage {
   ];
   buildInputs = [
     kcmutils kcrash kdbusaddons kdesu kdewebkit kjsembed knewstuff
-    knotifyconfig kpackage ktexteditor ktextwidgets kwallet
+    knotifyconfig kpackage ktextwidgets kwallet
     kwayland kwin kxmlrpcclient libdbusmenu libkscreen libSM
     libXcursor networkmanager-qt pam phonon plasma-framework qtquick1
     qtscript qtx11extras solid wayland
   ];
   propagatedBuildInputs = [
     baloo kactivities kdeclarative kdelibs4support kglobalaccel
-    kidletime krunner libksysguard
+    kidletime krunner ktexteditor libksysguard
   ];
   patches = [ ./0001-startkde-NixOS-patches.patch ];
 
