From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] propagate sonnet dependencies
Date: Fri, 30 Oct 2015 21:46:58 +0000
Message-ID: <10731.patch.9e3aa586498a@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/9e3aa586498afa54a6ac2c84918330c416c80e5f
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.4/kmenuedit.nix                       | 4 ++--
 .../libraries/kde-frameworks-5.14/kdesignerplugin.nix        | 4 ++--
 pkgs/development/libraries/kde-frameworks-5.14/khtml.nix     | 5 +++--
 .../libraries/kde-frameworks-5.14/ktexteditor/default.nix    | 4 ++--
 pkgs/development/libraries/kde-frameworks-5.14/kxmlgui.nix   | 4 ++--
 5 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/desktops/plasma-5.4/kmenuedit.nix b/pkgs/desktops/plasma-5.4/kmenuedit.nix
index 51e370562c1a..673a56c9513e 100644
--- a/pkgs/desktops/plasma-5.4/kmenuedit.nix
+++ b/pkgs/desktops/plasma-5.4/kmenuedit.nix
@@ -9,9 +9,9 @@ plasmaPackage {
     kdoctools
   ];
   buildInputs = [
-    kxmlgui kdbusaddons kiconthemes sonnet
+    kxmlgui kdbusaddons kiconthemes
   ];
-  propagatedBuildInputs = [ kdelibs4support ki18n kio ];
+  propagatedBuildInputs = [ kdelibs4support ki18n kio sonnet ];
   postInstall = ''
     wrapKDEProgram "$out/bin/kmenuedit"
   '';
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/kdesignerplugin.nix b/pkgs/development/libraries/kde-frameworks-5.14/kdesignerplugin.nix
index dea0e8e896d3..28df24153208 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/kdesignerplugin.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/kdesignerplugin.nix
@@ -22,9 +22,9 @@ kdeFramework {
   buildInputs = [
     kcompletion kconfig kconfigwidgets kcoreaddons kdewebkit
     kiconthemes kitemviews kplotting ktextwidgets kwidgetsaddons
-    kxmlgui sonnet
+    kxmlgui
   ];
-  propagatedBuildInputs = [ kio ];
+  propagatedBuildInputs = [ kio sonnet ];
   meta = {
     maintainers = [ lib.maintainers.ttuegel ];
   };
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/khtml.nix b/pkgs/development/libraries/kde-frameworks-5.14/khtml.nix
index c7ac8f8b3b44..d40df466ebbd 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/khtml.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/khtml.nix
@@ -9,10 +9,11 @@ kdeFramework {
   nativeBuildInputs = [ extra-cmake-modules perl ];
   buildInputs = [
     giflib karchive kiconthemes knotifications kwallet kwidgetsaddons
-    kxmlgui phonon qtx11extras sonnet
+    kxmlgui phonon
   ];
   propagatedBuildInputs = [
-    kcodecs kglobalaccel ki18n kio kjs kparts ktextwidgets kwindowsystem
+    kcodecs kglobalaccel ki18n kio kjs kparts ktextwidgets
+    kwindowsystem qtx11extras sonnet
   ];
   meta = {
     maintainers = [ lib.maintainers.ttuegel ];
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/ktexteditor/default.nix b/pkgs/development/libraries/kde-frameworks-5.14/ktexteditor/default.nix
index ca43495159d4..39092fbb2784 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/ktexteditor/default.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/ktexteditor/default.nix
@@ -8,9 +8,9 @@ kdeFramework {
   nativeBuildInputs = [ extra-cmake-modules perl ];
   buildInputs = [
     karchive kconfig kguiaddons kiconthemes kparts qtscript
-    qtxmlpatterns sonnet
+    qtxmlpatterns
   ];
-  propagatedBuildInputs = [ ki18n kio ];
+  propagatedBuildInputs = [ ki18n kio sonnet ];
   patches = [ ./0001-no-qcoreapplication.patch ];
   meta = {
     maintainers = [ lib.maintainers.ttuegel ];
diff --git a/pkgs/development/libraries/kde-frameworks-5.14/kxmlgui.nix b/pkgs/development/libraries/kde-frameworks-5.14/kxmlgui.nix
index 51a38c2688b1..b3b8b39932de 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/kxmlgui.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.14/kxmlgui.nix
@@ -8,9 +8,9 @@ kdeFramework {
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [
     attica kconfig kconfigwidgets kiconthemes kitemviews
-    ktextwidgets sonnet
+    ktextwidgets
   ];
-  propagatedBuildInputs = [ kglobalaccel ki18n kwindowsystem ];
+  propagatedBuildInputs = [ kglobalaccel ki18n kwindowsystem sonnet ];
   meta = {
     maintainers = [ lib.maintainers.ttuegel ];
   };
