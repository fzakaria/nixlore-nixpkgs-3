From: "Silvio Frischknecht" <github@lupux.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] kwin: fix wayland support
Date: Thu, 07 Apr 2016 15:28:10 +0000
Message-ID: <14517.patch.bb80b9658963@nixpkgs.nixlore.dev>
In-Reply-To: <14517@nixpkgs.nixlore.dev>
References: <14517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14517/commits/bb80b9658963d1af131e5b9e684050a05bab3d42
X-GitHub-Login: yokto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kwin/0002_permissive_application_path.patch      | 12 ++++++++++++
 pkgs/desktops/kde-5/plasma-5.6/kwin/default.nix      |  6 +++---
 2 files changed, 15 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/desktops/kde-5/plasma-5.6/kwin/0002_permissive_application_path.patch

diff --git a/pkgs/desktops/kde-5/plasma-5.6/kwin/0002_permissive_application_path.patch b/pkgs/desktops/kde-5/plasma-5.6/kwin/0002_permissive_application_path.patch
new file mode 100644
index 000000000000..38e7e38ee2d4
--- /dev/null
+++ b/pkgs/desktops/kde-5/plasma-5.6/kwin/0002_permissive_application_path.patch
@@ -0,0 +1,12 @@
+diff -ur kwin-5.5.5.orig/plugins/qpa/main.cpp kwin-5.5.5/plugins/qpa/main.cpp
+--- kwin-5.5.5.orig/plugins/qpa/main.cpp	2016-04-06 15:24:05.705736356 +0200
++++ kwin-5.5.5/plugins/qpa/main.cpp	2016-04-06 15:48:47.142816105 +0200
+@@ -33,7 +33,7 @@
+ QPlatformIntegration *KWinIntegrationPlugin::create(const QString &system, const QStringList &paramList)
+ {
+     Q_UNUSED(paramList)
+-    if (!QCoreApplication::applicationFilePath().endsWith(QLatin1Literal("kwin_wayland")) && !qEnvironmentVariableIsSet("KWIN_FORCE_OWN_QPA")) {
++    if (!QCoreApplication::applicationFilePath().contains(QLatin1Literal("kwin_wayland"), Qt::CaseSensitive) && !qEnvironmentVariableIsSet("KWIN_FORCE_OWN_QPA")) {
+         // Not KWin
+         return nullptr;
+     }
diff --git a/pkgs/desktops/kde-5/plasma-5.6/kwin/default.nix b/pkgs/desktops/kde-5/plasma-5.6/kwin/default.nix
index a09acb88aade..332d2c44db22 100644
--- a/pkgs/desktops/kde-5/plasma-5.6/kwin/default.nix
+++ b/pkgs/desktops/kde-5/plasma-5.6/kwin/default.nix
@@ -5,7 +5,7 @@
 , kpackage, kscreenlocker, kservice, kwayland, kwidgetsaddons, kwindowsystem
 , kxmlgui, libinput, libICE, libSM, plasma-framework, qtdeclarative
 , qtmultimedia, qtscript, qtx11extras, udev, wayland, xcb-util-cursor
-, makeQtWrapper
+, makeQtWrapper, qtwayland, xwayland
 }:
 
 plasmaPackage {
@@ -19,13 +19,13 @@ plasmaPackage {
     epoxy kcompletion kcmutils kconfig kconfigwidgets kcoreaddons
     kcrash kdecoration kiconthemes kidletime kinit knewstuff knotifications
     kpackage kservice kwayland kwidgetsaddons kxmlgui libinput libICE
-    libSM qtscript udev wayland xcb-util-cursor
+    libSM qtscript udev wayland xcb-util-cursor qtwayland xwayland
   ];
   propagatedBuildInputs = [
     kactivities kdeclarative kglobalaccel ki18n kio kscreenlocker
     kwindowsystem plasma-framework qtdeclarative qtmultimedia qtx11extras
   ];
-  patches = [ ./0001-qdiriterator-follow-symlinks.patch ];
+  patches = [ ./0001-qdiriterator-follow-symlinks.patch ./0002_permissive_application_path.patch ];
   cmakeFlags = [ "-DCMAKE_SKIP_BUILD_RPATH=OFF" ];
   postInstall = ''
     wrapQtProgram "$out/bin/kwin_x11"
