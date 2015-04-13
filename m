From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] plasma52: update to plasma-5.2.2
Date: Mon, 13 Apr 2015 16:25:17 +0000
Message-ID: <7363.patch.77fb55d1f059@nixpkgs.nixlore.dev>
In-Reply-To: <7363@nixpkgs.nixlore.dev>
References: <7363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7363/commits/77fb55d1f059590b15820c44dc5ee1fe46e4ee69
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.2/default.nix      |   1 +
 pkgs/desktops/plasma-5.2/dependencies.nix |  22 +-
 pkgs/desktops/plasma-5.2/manifest.nix     | 683 ++++++----------------
 pkgs/desktops/plasma-5.2/manifest.sh      |   3 +-
 4 files changed, 184 insertions(+), 525 deletions(-)

diff --git a/pkgs/desktops/plasma-5.2/default.nix b/pkgs/desktops/plasma-5.2/default.nix
index dfaafa06a77a..0b70e816c207 100644
--- a/pkgs/desktops/plasma-5.2/default.nix
+++ b/pkgs/desktops/plasma-5.2/default.nix
@@ -163,5 +163,6 @@ in
     startkde = pkgs.callPackage ./startkde {
       inherit (kf5) kconfig kinit kservice;
       inherit (plasma5) plasma-desktop plasma-workspace;
+      inherit qt5;
     };
   }
diff --git a/pkgs/desktops/plasma-5.2/dependencies.nix b/pkgs/desktops/plasma-5.2/dependencies.nix
index e96a5afbdbc1..cb23102aa1f7 100644
--- a/pkgs/desktops/plasma-5.2/dependencies.nix
+++ b/pkgs/desktops/plasma-5.2/dependencies.nix
@@ -18,7 +18,7 @@
   };
 
   breeze = {
-    buildInputs = [ "ECM" "KDE4" "KDecoration2" "KF5" "KF5Config" "KF5ConfigWidgets" "KF5CoreAddons" "KF5FrameworkIntegration" "KF5I18n" "KF5Service" "KF5WindowSystem" "PkgConfig" "Qt5" "Qt5Core" "Qt5DBus" "Qt5Widgets" "Qt5X11Extras" "XCB" ];
+    buildInputs = [ "ECM" "KDE4" "KDecoration2" "KF5" "KF5Config" "KF5ConfigWidgets" "KF5CoreAddons" "KF5FrameworkIntegration" "KF5GuiAddons" "KF5I18n" "KF5Service" "KF5WindowSystem" "PkgConfig" "Qt5" "Qt5Core" "Qt5DBus" "Qt5Widgets" "Qt5X11Extras" "XCB" ];
     nativeBuildInputs = [ "cmake" ];
     propagatedBuildInputs = [  ];
     propagatedNativeBuildInputs = [  ];
@@ -34,7 +34,7 @@
   };
 
   kde-gtk-config = {
-    buildInputs = [ "ECM" "GTK2" "GTK3" "KF5" "KF5Archive" "KF5ConfigWidgets" "KF5I18n" "KF5KCMUtils" "KF5NewStuff" "Qt5" "Qt5NO_MODULE" "Qt5Test" "Qt5Widgets" ];
+    buildInputs = [ "ECM" "GTK2" "GTK3" "KF5" "KF5Archive" "KF5ConfigWidgets" "KF5I18n" "KF5IconThemes" "KF5KCMUtils" "KF5KIO" "KF5NewStuff" "Qt5" "Qt5NO_MODULE" "Qt5Network" "Qt5Test" "Qt5Widgets" ];
     nativeBuildInputs = [ "cmake" ];
     propagatedBuildInputs = [  ];
     propagatedNativeBuildInputs = [  ];
@@ -138,7 +138,7 @@
   };
 
   kwin = {
-    buildInputs = [ "ECM" "EGL" "KDecoration2" "KF5" "KF5Activities" "KF5Completion" "KF5Config" "KF5ConfigWidgets" "KF5CoreAddons" "KF5Crash" "KF5Declarative" "KF5DocTools" "KF5GlobalAccel" "KF5I18n" "KF5Init" "KF5KCMUtils" "KF5KIO" "KF5NewStuff" "KF5Notifications" "KF5Plasma" "KF5Service" "KF5Wayland" "KF5WidgetsAddons" "KF5WindowSystem" "KF5XmlGui" "Libinput" "Qt5" "Qt5Concurrent" "Qt5Core" "Qt5DBus" "Qt5Multimedia" "Qt5QUIET" "Qt5Quick" "Qt5QuickWidgets" "Qt5Script" "Qt5Test" "Qt5UiTools" "Qt5Widgets" "Qt5X11Extras" "UDev" "Wayland" "X11" "XCB" "XKB" "epoxy" ];
+    buildInputs = [ "ECM" "EGL" "KDecoration2" "KF5" "KF5Activities" "KF5Completion" "KF5Config" "KF5ConfigWidgets" "KF5CoreAddons" "KF5Crash" "KF5Declarative" "KF5DocTools" "KF5GlobalAccel" "KF5I18n" "KF5IconThemes" "KF5Init" "KF5KCMUtils" "KF5KIO" "KF5NewStuff" "KF5Notifications" "KF5Plasma" "KF5Service" "KF5Wayland" "KF5WidgetsAddons" "KF5WindowSystem" "KF5XmlGui" "Libinput" "Qt5" "Qt5Concurrent" "Qt5Core" "Qt5DBus" "Qt5Multimedia" "Qt5QUIET" "Qt5Quick" "Qt5QuickWidgets" "Qt5Script" "Qt5Test" "Qt5UiTools" "Qt5Widgets" "Qt5X11Extras" "UDev" "Wayland" "X11" "XCB" "XKB" "epoxy" ];
     nativeBuildInputs = [ "cmake" ];
     propagatedBuildInputs = [  ];
     propagatedNativeBuildInputs = [  ];
@@ -186,7 +186,7 @@
   };
 
   milou = {
-    buildInputs = [ "ECM" "KF5" "KF5Declarative" "KF5I18n" "KF5Plasma" "KF5Runner" "KdepimLibs" "Qt5" "Qt5NO_MODULE" "Qt5Qml" "Qt5Quick" "Qt5Script" "Qt5Test" "Qt5Widgets" ];
+    buildInputs = [ "ECM" "KF5" "KF5CoreAddons" "KF5Declarative" "KF5I18n" "KF5Plasma" "KF5Runner" "KF5Service" "KdepimLibs" "Qt5" "Qt5NO_MODULE" "Qt5Qml" "Qt5Quick" "Qt5Script" "Qt5Test" "Qt5Widgets" ];
     nativeBuildInputs = [ "cmake" ];
     propagatedBuildInputs = [  ];
     propagatedNativeBuildInputs = [  ];
@@ -194,7 +194,7 @@
   };
 
   muon = {
-    buildInputs = [ "AkabeiClient" "AppstreamQt" "BODEGA" "DebconfKDE" "ECM" "KF5" "KF5Attica" "KF5Config" "KF5ConfigWidgets" "KF5CoreAddons" "KF5DBusAddons" "KF5Declarative" "KF5I18n" "KF5KDELibs4Support" "KF5NewStuff" "KF5Notifications" "KF5Plasma" "KF5Solid" "KF5Wallet" "KF5WidgetsAddons" "Phonon4Qt5" "QApt" "Qca-qt5" "Qt5" "Qt5Concurrent" "Qt5DBus" "Qt5Network" "Qt5Qml" "Qt5QuickWidgets" "Qt5Svg" "Qt5Test" "Qt5Widgets" "Qt5Xml" "QtOAuth" "packagekitqt5" ];
+    buildInputs = [ "AkabeiClient" "AppstreamQt" "BODEGA" "DebconfKDE" "ECM" "KF5" "KF5Attica" "KF5Config" "KF5ConfigWidgets" "KF5CoreAddons" "KF5DBusAddons" "KF5Declarative" "KF5I18n" "KF5IconThemes" "KF5ItemViews" "KF5KDELibs4Support" "KF5KIO" "KF5NewStuff" "KF5Notifications" "KF5Plasma" "KF5Solid" "KF5Wallet" "KF5WidgetsAddons" "Phonon4Qt5" "QApt" "Qca-qt5" "Qt5" "Qt5Concurrent" "Qt5DBus" "Qt5Network" "Qt5Qml" "Qt5QuickWidgets" "Qt5Svg" "Qt5Test" "Qt5Widgets" "Qt5Xml" "QtOAuth" "packagekitqt5" ];
     nativeBuildInputs = [ "cmake" ];
     propagatedBuildInputs = [  ];
     propagatedNativeBuildInputs = [  ];
@@ -202,7 +202,7 @@
   };
 
   oxygen = {
-    buildInputs = [ "ECM" "KDE4" "KDE4Workspace" "KF5" "KF5Completion" "KF5Config" "KF5FrameworkIntegration" "KF5GuiAddons" "KF5I18n" "KF5Service" "KF5WidgetsAddons" "KF5WindowSystem" "PkgConfig" "Qt5" "Qt5Widgets" "Qt5X11Extras" "XCB" ];
+    buildInputs = [ "ECM" "KDE4" "KDE4Workspace" "KF5" "KF5Completion" "KF5Config" "KF5FrameworkIntegration" "KF5GuiAddons" "KF5I18n" "KF5Service" "KF5WidgetsAddons" "KF5WindowSystem" "PkgConfig" "Qt5" "Qt5DBus" "Qt5Widgets" "Qt5X11Extras" "XCB" ];
     nativeBuildInputs = [ "cmake" ];
     propagatedBuildInputs = [  ];
     propagatedNativeBuildInputs = [  ];
@@ -218,7 +218,7 @@
   };
 
   plasma-desktop = {
-    buildInputs = [ "Boost" "ECM" "Fontconfig" "Freetype" "GLIB2" "KDE4" "KF5" "KF5Activities" "KF5Attica" "KF5Auth" "KF5Baloo" "KF5DocTools" "KF5Emoticons" "KF5I18n" "KF5ItemModels" "KF5KCMUtils" "KF5KDELibs4Support" "KF5NewStuff" "KF5NotifyConfig" "KF5Plasma" "KF5PlasmaQuick" "KF5Runner" "KF5Wallet" "KRunnerAppDBusInterface" "KSMServerDBusInterface" "KWinDBusInterface" "LibKWorkspace" "LibTaskManager" "OpenGL" "OpenGLES" "PackageKitQt5" "Phonon4Qt5" "PulseAudio" "Qt4" "Qt5" "Qt5Concurrent" "Qt5DBus" "Qt5Quick" "Qt5QuickWidgets" "Qt5Svg" "Qt5Test" "Qt5Widgets" "Qt5X11Extras" "ScreenSaverDBusInterface" "Strigi" "USB" "X11" "XCB" ];
+    buildInputs = [ "Boost" "ECM" "Fontconfig" "Freetype" "GLIB2" "KDE4" "KF5" "KF5Activities" "KF5Attica" "KF5Auth" "KF5Baloo" "KF5DocTools" "KF5Emoticons" "KF5GlobalAccel" "KF5I18n" "KF5ItemModels" "KF5KCMUtils" "KF5KDELibs4Support" "KF5NewStuff" "KF5NotifyConfig" "KF5Plasma" "KF5PlasmaQuick" "KF5Runner" "KF5Wallet" "KRunnerAppDBusInterface" "KSMServerDBusInterface" "KWinDBusInterface" "LibKWorkspace" "LibTaskManager" "OpenGL" "OpenGLES" "PackageKitQt5" "Phonon4Qt5" "PulseAudio" "Qt4" "Qt5" "Qt5Concurrent" "Qt5DBus" "Qt5Quick" "Qt5QuickWidgets" "Qt5Svg" "Qt5Test" "Qt5Widgets" "Qt5X11Extras" "ScreenSaverDBusInterface" "Strigi" "USB" "X11" "XCB" ];
     nativeBuildInputs = [ "cmake" ];
     propagatedBuildInputs = [  ];
     propagatedNativeBuildInputs = [  ];
@@ -241,14 +241,6 @@
     propagatedUserEnvPkgs = [  ];
   };
 
-  plasma-workspace-wallpaper = {
-    buildInputs = [ "ECM" ];
-    nativeBuildInputs = [ "cmake" ];
-    propagatedBuildInputs = [  ];
-    propagatedNativeBuildInputs = [  ];
-    propagatedUserEnvPkgs = [  ];
-  };
-
   plasma-workspace-wallpapers = {
     buildInputs = [ "ECM" ];
     nativeBuildInputs = [ "cmake" ];
diff --git a/pkgs/desktops/plasma-5.2/manifest.nix b/pkgs/desktops/plasma-5.2/manifest.nix
index 154c1aa98fd1..3a2dcebbc616 100644
--- a/pkgs/desktops/plasma-5.2/manifest.nix
+++ b/pkgs/desktops/plasma-5.2/manifest.nix
@@ -2,651 +2,318 @@
 { stdenv, fetchurl, mirror }:
 [
   {
-    name = stdenv.lib.nameFromURL "kwin-5.2.0.1.tar.xz" ".tar";
-    store = "/nix/store/n6p747v05l1bs1l6802apii9wad8111v-kwin-5.2.0.1.tar.xz";
+    name = stdenv.lib.nameFromURL "kdecoration-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/cppfn3gd3ff2x6llz9gmnbg2plyhxkgb-kdecoration-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/kwin-5.2.0.1.tar.xz";
-      sha256 = "0jfzrhcnfi4v8qa0hcj0hmvjq0gd7ampq9qvl0s4bd3n6g92pn5f";
-      name = "kwin-5.2.0.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/kdecoration-5.2.2.tar.xz";
+      sha256 = "1a4vaflzr1vz0v9pp4w1nxs1qpc1yixl0llj8mjx7f2aw03yjdil";
+      name = "kdecoration-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "ksshaskpass-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/gv341fwlrzw3svd2vr5b8wxcjk93r64v-ksshaskpass-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "kdeplasma-addons-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/k0i9hbdiqchd6c4802mgsj6ys0i20cq7-kdeplasma-addons-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/ksshaskpass-5.2.0.tar.xz";
-      sha256 = "17xjlb1gwxcdxzfadv0brr6ainnw25m681p013na182zigx9f9bv";
-      name = "ksshaskpass-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/kdeplasma-addons-5.2.2.tar.xz";
+      sha256 = "0zzzbpgllaj9kqfca9lqqgjmlybhfga5gazfwh4gmfd6vrvsv4zq";
+      name = "kdeplasma-addons-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "kio-extras-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/iilra8kczb0waqigff390x2j2svkv5ba-kio-extras-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "powerdevil-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/q64lvc2svj9ab9ghr7vxgs5y6ghnhv26-powerdevil-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/kio-extras-5.2.0.tar.xz";
-      sha256 = "1c5qhp6axzbn5mla9q6qk0aalm0n4hvs6c4d9pclbcv58ysv3vw5";
-      name = "kio-extras-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/powerdevil-5.2.2.tar.xz";
+      sha256 = "07p7rxmfykf03m12mpmxi5whgnizvhxbks888zd4hzy42ln8byvd";
+      name = "powerdevil-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "kmenuedit-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/4qcwcvnyqnpa6b7my8aqrp6v2zadz91m-kmenuedit-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "polkit-kde-agent-1-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/vg1jxzylncp5nz0pp41mxc1a6djv9gx5-polkit-kde-agent-1-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/kmenuedit-5.2.0.tar.xz";
-      sha256 = "1qg7dh42lyp6mrckxjz07mmhk589d3wr080vljbm6hkgqm3aq7zr";
-      name = "kmenuedit-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/polkit-kde-agent-1-5.2.2.tar.xz";
+      sha256 = "18krrgcmgmw5ivmhn1i83gl2b90k1pimk91z6sqimcfabsm2207q";
+      name = "polkit-kde-agent-1-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "libbluedevil-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/d7nkh5p51ab5ag94yi3ggxjpbwn2k6g3-libbluedevil-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "baloo-5.6.2.tar.xz" ".tar";
+    store = "/nix/store/ghvcq3c2q539avg2n1cm94zs0r4wkkc3-baloo-5.6.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/libbluedevil-5.2.0.tar.xz";
-      sha256 = "0s06kn9aqkyyfj1n6cb2hhnnqymwzljavfwj0f88mrkjrdf65bq9";
-      name = "libbluedevil-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/baloo-5.6.2.tar.xz";
+      sha256 = "14sq0fyy1792m8dqasr52syls2i8rbl2h333z6q9vjfp8zg1bgra";
+      name = "baloo-5.6.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "libkscreen-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/49pgxmxbn2qs5dzgf3iiwcaazj9ipiy3-libkscreen-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "libbluedevil-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/f4awl52gqj3w1lsy73v6pfazzb1rjmca-libbluedevil-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/libkscreen-5.2.0.tar.xz";
-      sha256 = "1v75qi7b0m8fqdj5b38ypwgp1djkg408a4csn57y3pjgp7k69k53";
-      name = "libkscreen-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/libbluedevil-5.2.2.tar.xz";
+      sha256 = "1m0g8i6a40jxjfsf24g2x29xik0qwja80az8i6v42jqjigdxqgsz";
+      name = "libbluedevil-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "kde-gtk-config-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/vf2cvrr4p7ydz36ir0cjd3p0yqa3cwpj-kde-gtk-config-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "ksysguard-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/n78bf9pd2cxf0a8jh0snfl8dfqn59lv7-ksysguard-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/kde-gtk-config-5.2.0.tar.xz";
-      sha256 = "1gafqrb5sg6jm4g3kivnwax05lq6gilzg8pc8k6dsnchyqzilbki";
-      name = "kde-gtk-config-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/ksysguard-5.2.2.tar.xz";
+      sha256 = "0sz2zjbh9zm0v16n7nfskrx5q5g0p4szqxh3fxkwvjysafvbbm2j";
+      name = "ksysguard-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "kdeplasma-addons-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/4qgb1w08k6ffyipfwbrj19pgpihg3pk7-kdeplasma-addons-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "kwin-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/pdjszd0xl49ak7g2sxs9gy0yxfkqyl7w-kwin-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/kdeplasma-addons-5.2.0.tar.xz";
-      sha256 = "168bl9g1s9piy0bwrx7f8pbvn3jamw1rp90rihydamm3s54p1ykw";
-      name = "kdeplasma-addons-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/kwin-5.2.2.tar.xz";
+      sha256 = "1h78nb9g7ynmsx9w9gi54xzn2v3pn88fc1s9hf7w6bjbj55nmxnc";
+      name = "kwin-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "plasma-desktop-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/sjqqnbp8s802rz6ydn3if77hr57njwpk-plasma-desktop-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "oxygen-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/5sjd1yal83dsp0sc5yb118w846ypqs3l-oxygen-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/plasma-desktop-5.2.0.tar.xz";
-      sha256 = "0xld7kxa8p78kw5f1a75nc0n69jn6vfp8nm40qqdhy2y3m5cc8p9";
-      name = "plasma-desktop-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/oxygen-5.2.2.tar.xz";
+      sha256 = "1hkm02plbsmbypywr4f84j8bb4fy9pv91rh8j8g99pahyxqjjkzm";
+      name = "oxygen-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "systemsettings-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/b0pjfkpqsvfywawinn6a3q42r675q0gw-systemsettings-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "libksysguard-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/qfim9g5jafl8c0pzd764i4y9mh2aziji-libksysguard-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/systemsettings-5.2.0.tar.xz";
-      sha256 = "0yk1zn0kkjb9rcmqa2n10igcnk2fm06gfn7fgb4mcb2vjvv7a8y0";
-      name = "systemsettings-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/libksysguard-5.2.2.tar.xz";
+      sha256 = "0pa1lqccih6d0axv4k6dbm79jlqcy6alx6zp9npbms04w004fmav";
+      name = "libksysguard-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "polkit-kde-agent-1-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/ri0bgnblm2s7jsyvarvn0nrmnsgbv9wv-polkit-kde-agent-1-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "khotkeys-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/1acfqi39blv2phqn5ypsbjfwb4yy6ac9-khotkeys-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/polkit-kde-agent-1-5.2.0.tar.xz";
-      sha256 = "14b5z2ijlrv7h2bh6dxyd6r4qschzh1l2iqix63nbfa5nxyfc67q";
-      name = "polkit-kde-agent-1-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/khotkeys-5.2.2.tar.xz";
+      sha256 = "16g51xs0l2fzqd9vf7qy2kda8hlnknxmxbb30wl8fc566pss4xcj";
+      name = "khotkeys-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "milou-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/gsmn9sv15f7iwk8hbh074rnm03ig5yhi-milou-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "plasma-nm-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/h2imh1yn683vahz76y2cxvc53c3zg61m-plasma-nm-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/milou-5.2.0.tar.xz";
-      sha256 = "02gd7012zbiaxhb6wliapfcb4spjrdgnhvhl3y64ixqrx2b032a5";
-      name = "milou-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/plasma-nm-5.2.2.tar.xz";
+      sha256 = "1031l97b652v2rhzwkwrl1zjm2z0lgg12p88r4sfyp8xzbr5vvsd";
+      name = "plasma-nm-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "kinfocenter-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/xfnj3gy03ynfaazy82gkxijm9fykwk4x-kinfocenter-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "libmm-qt-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/mpnx11ji4qfgfylm3fy18y0gfcfiyccs-libmm-qt-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/kinfocenter-5.2.0.tar.xz";
-      sha256 = "151flq4w6m94jgfrzbf3w3v11xybx92xd0nv0bdh5vvaxg97dac9";
-      name = "kinfocenter-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/libmm-qt-5.2.2.tar.xz";
+      sha256 = "0z71fn5f5ch4g4bc2nvqx8lj63bw5lxf3axrb6zn4wqviy9345fd";
+      name = "libmm-qt-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "kdecoration-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/dqqb6cvwcd43yanifka0kmx1pdhryjcj-kdecoration-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "libkscreen-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/dshgq9mha8j254d0x1w0k6cp2xh12y0y-libkscreen-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/kdecoration-5.2.0.tar.xz";
-      sha256 = "135i1maqp0q9aa312l0dqfkmxjq12mri2zjwg03wzgmmy5b9wm52";
-      name = "kdecoration-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/libkscreen-5.2.2.tar.xz";
+      sha256 = "0ymck8yb7kphp7nd7l2kfas420qjkqay4wwxav80ga8zb5m4v9ky";
+      name = "libkscreen-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "kde-cli-tools-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/zfnbl0kbh4x3lpalc7irjgynl53mcf52-kde-cli-tools-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "plasma-workspace-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/g72bj559sk724zyv63mwv97bdkybphwq-plasma-workspace-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/kde-cli-tools-5.2.0.tar.xz";
-      sha256 = "0lr3ir8kfq1x0yn0ahhlks0ikxxqbyj6jdmkdlr8hz5ivcpr64mq";
-      name = "kde-cli-tools-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/plasma-workspace-5.2.2.tar.xz";
+      sha256 = "0wh5m525f5bdcr9mygm9q9cjwnr46irjx1xdsn873v75nxm16x5i";
+      name = "plasma-workspace-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "kscreen-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/w2gq2s7lgf637qn0f5a0dh06i7mkjhki-kscreen-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "muon-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/x1lkv4pra7zd0gxqshvfk7fd6p52phgd-muon-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/kscreen-5.2.0.tar.xz";
-      sha256 = "09f77vszpni93ahm31gsb7lg4lidchppa1kd9s8q98yf2rb9hl55";
-      name = "kscreen-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/muon-5.2.2.tar.xz";
+      sha256 = "1p4mamqd3xayffm6h40z5k5s24cda92vdagp916wzgzvqq9rxrl2";
+      name = "muon-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "plasma-workspace-wallpapers-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/3rzwgwlzbmin9sjpp614bavjmrqqwk9x-plasma-workspace-wallpapers-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "kio-extras-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/301jm0fc13y1fnaliifrczpb6i3vnq0q-kio-extras-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/plasma-workspace-wallpapers-5.2.0.tar.xz";
-      sha256 = "1xb500w5y9jn6xyayw5v28qsy6xp0pfb3ydciga77h1xd59wp0ym";
-      name = "plasma-workspace-wallpapers-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/kio-extras-5.2.2.tar.xz";
+      sha256 = "18ypgzn7zib0z6gs32l1yzwcgkk7jzwrc66j7yl19nl3j8ijflab";
+      name = "kio-extras-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "sddm-kcm-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/q3wbyymqnxwcv9c58fxc4fg2c6pc2d5r-sddm-kcm-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "kscreen-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/dr2k13fzyclv2zfq09s0mhi36mxp1byq-kscreen-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/sddm-kcm-5.2.0.tar.xz";
-      sha256 = "0ds4qlgwzbpa32w3mlhf64p64n1jifm6797v6jb5v3qjnamlpk96";
-      name = "sddm-kcm-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/kscreen-5.2.2.tar.xz";
+      sha256 = "0mg34046p12102kc1kkvv7famxrx3m3zvgvhllbq29pzqrhgyq7c";
+      name = "kscreen-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "libksysguard-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/n50iq06yz6z2n2n7wh10ww7cks22zz4z-libksysguard-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "milou-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/whdyjzwz2f2ps9250w0w85rfc2nwakk8-milou-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/libksysguard-5.2.0.tar.xz";
-      sha256 = "0jfyy90zdajpxy5yy9w14n8r8jx7d6bdwss7h8rrkp5zljp9nzwp";
-      name = "libksysguard-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/milou-5.2.2.tar.xz";
+      sha256 = "0j70v090i6qx1y92mhnasrwx6zlwj81nly6csk4zxbrqlk1mpzfr";
+      name = "milou-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "oxygen-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/60kb2hhwlmykfx5mc2s8hyd8zh6ngrpv-oxygen-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "kfilemetadata-5.6.2.tar.xz" ".tar";
+    store = "/nix/store/giyrg1kmry1p29l2j39lqqahfrsnnx93-kfilemetadata-5.6.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/oxygen-5.2.0.tar.xz";
-      sha256 = "1wad5m36h31y99v4gwx19n3k14xxc0hvp9c4n3g67fyy8pjnr0ax";
-      name = "oxygen-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/kfilemetadata-5.6.2.tar.xz";
+      sha256 = "0nkb4nzpjhpy3b2ma9ikdl29lypqrn0qj1cjn4qvrrgviqd1lj89";
+      name = "kfilemetadata-5.6.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "khelpcenter-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/dfi8w8dsk5cxbyhm5kznja6kxda23n8j-khelpcenter-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "oxygen-fonts-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/xwld1167hfar6ndwyfpv4iykxkk4fx3l-oxygen-fonts-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/khelpcenter-5.2.0.tar.xz";
-      sha256 = "1a5z2bvxjdwp81jnyrdf7q591k6ql504argl7lg3pbvph08rc0rs";
-      name = "khelpcenter-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/oxygen-fonts-5.2.2.tar.xz";
+      sha256 = "1xrzhg2255zz1hva210wnzsz537dxc2xlzbiqbzwknh3mpp7hb90";
+      name = "oxygen-fonts-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "baloo-5.6.0.tar.xz" ".tar";
-    store = "/nix/store/sgm5dcgmw5cwz60hhhqnlgxq1ck1cffh-baloo-5.6.0.tar.xz";
+    name = stdenv.lib.nameFromURL "breeze-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/0k4ljr8hp0xibwhykrqgf6md92f9p172-breeze-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/baloo-5.6.0.tar.xz";
-      sha256 = "1py0npkf8s46zwbg23cn49f777fc9cid1njg8crc8h71md71j614";
-      name = "baloo-5.6.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/breeze-5.2.2.tar.xz";
+      sha256 = "0q44bq1j3ap0wj1v582sks87ji2w4m7armb7g9p7jxzjv07hsj2v";
+      name = "breeze-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "plasma-workspace-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/g2ar4zpsc36zalpd5frzdpxscgzg727b-plasma-workspace-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "sddm-kcm-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/znayhrzlj9j5pspb7364yql46g0yrkqp-sddm-kcm-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/plasma-workspace-5.2.0.tar.xz";
-      sha256 = "1swii172mv32837kgcxnmafs1blpgpdn6hda07f1aanaz4scxvj3";
-      name = "plasma-workspace-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/sddm-kcm-5.2.2.tar.xz";
+      sha256 = "1wpafks11017m5hqprbr0qbv9wn2516nm9m5bxcs93c572f6dnkr";
+      name = "sddm-kcm-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "kwrited-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/r5qz9f2s7q0i00lsp86fv1b500cr2x0n-kwrited-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "kmenuedit-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/29jgl4ygjk8770iqpdxnyfh7f4xaiv2w-kmenuedit-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/kwrited-5.2.0.tar.xz";
-      sha256 = "0rg1ml7m6f2kql4qi9pg8dd66hr7rxqgyjg3rs66diibz383cjzb";
-      name = "kwrited-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/kmenuedit-5.2.2.tar.xz";
+      sha256 = "0hwqjj247yjvxp923bqx3q78q6bav962crhrfs5phf3a22v1s5vw";
+      name = "kmenuedit-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "libmm-qt-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/6fzkxwzqysgwjzmiyg16fdasp64gik52-libmm-qt-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "plasma-workspace-wallpapers-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/rdgh3m2w5bl5smc0hwcrhi04yh8x7g43-plasma-workspace-wallpapers-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/libmm-qt-5.2.0.tar.xz";
-      sha256 = "07flvspy3qs2mhjxnwy3l8giw296p3501ad1hr3bnjidm2iykc6s";
-      name = "libmm-qt-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/plasma-workspace-wallpapers-5.2.2.tar.xz";
+      sha256 = "15jw1cb4mgk5fqsmyq8wyl7xc36zyjpr1k585nxg8kqi9376rmlp";
+      name = "plasma-workspace-wallpapers-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "plasma-nm-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/9n79gfai09ydrjf12ckqviqaf5jkwar8-plasma-nm-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "kinfocenter-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/a49lq7sggqarnbwcmgx82dvkb6z96zmi-kinfocenter-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/plasma-nm-5.2.0.tar.xz";
-      sha256 = "0br2mqx8g660jcs1hiwssg6fdiddn4zk78kdmcgkpq93y5ysdf5c";
-      name = "plasma-nm-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/kinfocenter-5.2.2.tar.xz";
+      sha256 = "0axh3glf25110ixqgiswlv4x4gj73j61spg4pb9gfvvsi53rcqkl";
+      name = "kinfocenter-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "kwayland-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/jidv4bi8f2iyg3zhdqip5f7lkwmgav94-kwayland-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "ksshaskpass-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/zhpxalhlqyz0cwsx2s1b0bzrg7rs2y8m-ksshaskpass-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/kwayland-5.2.0.tar.xz";
-      sha256 = "1w872ask0w9gbw46dx3si124gmzkapj7naysgrb5zdcdf8avcgqy";
-      name = "kwayland-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/ksshaskpass-5.2.2.tar.xz";
+      sha256 = "052apq5l34fa6ibwr9b67jkwj6d4calyv3b20n1556zmfy8skfpj";
+      name = "ksshaskpass-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "ksysguard-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/s4xb576g8hjpl39ysbmzlsw19a99zssy-ksysguard-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "kwrited-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/aaa6yzg06wf0nrnbkhsfrlj1lln6jqsd-kwrited-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/ksysguard-5.2.0.tar.xz";
-      sha256 = "0kd103kzxgsgrrhfjacy50gg6wsvqa9ix9xk5nb59bbdzj0b4km1";
-      name = "ksysguard-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/kwrited-5.2.2.tar.xz";
+      sha256 = "1fx162rsydmsqhfvg6mypb6xrnl3xvsgrzss25bi2w51w1wylg6h";
+      name = "kwrited-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "kfilemetadata-5.6.0.tar.xz" ".tar";
-    store = "/nix/store/rvjxs89p415z52nhzrmci6s91nb0fy5a-kfilemetadata-5.6.0.tar.xz";
+    name = stdenv.lib.nameFromURL "systemsettings-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/5qb2ifxfz5dp4xl6a0kdxf3yp7rc2bh5-systemsettings-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/kfilemetadata-5.6.0.tar.xz";
-      sha256 = "0vg9lc6d2q6bx53lixcmdhfgwqqr3hfl6g3pvgss237kd3fbb94n";
-      name = "kfilemetadata-5.6.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/systemsettings-5.2.2.tar.xz";
+      sha256 = "09217sradvh5ygf0k4sx4j73c7bs4svljmswpsag3b27mhmcr4cz";
+      name = "systemsettings-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "bluedevil-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/w4s1zfgmallmqq400pvh6zy9qrss6206-bluedevil-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "kwayland-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/w5w35h0d8bcilmyi246ilfkn3wlzbvh7-kwayland-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/bluedevil-5.2.0.tar.xz";
-      sha256 = "01a3h0jp9nq9fs1zv4wp7jgmpv4nscflb3nkz93dg0g1bis1kgnh";
-      name = "bluedevil-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/kwayland-5.2.2.tar.xz";
+      sha256 = "1ywp5b7v5x1lvnz330fgv8ss6ba6jcc59r75x96g15cpxj4np997";
+      name = "kwayland-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "breeze-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/yyq50zwlb2xxahkb6w0zvz41rz2gg4k1-breeze-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "khelpcenter-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/wlzijg52dxs70i3a3ah95jwxp3c3ir82-khelpcenter-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/breeze-5.2.0.tar.xz";
-      sha256 = "1s8381nhszb2d7b0r6rmngnkgw28xxsfhnginbcb6zkljgprnkkh";
-      name = "breeze-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/khelpcenter-5.2.2.tar.xz";
+      sha256 = "0r1jwf3zyqhg3ixg64ankb9k8pb2cm9k2ykjxs6zkdxrmzqczd87";
+      name = "khelpcenter-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "oxygen-fonts-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/96is0p4rp0nqv9yllqrk9xhv4fa86gan-oxygen-fonts-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "bluedevil-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/b010icvzwl4m7pxcam4g75l5l68gni0r-bluedevil-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/oxygen-fonts-5.2.0.tar.xz";
-      sha256 = "102hycnk4naysmyj87mv1sm41aq214f3wjzzi429r0i135wdblki";
-      name = "oxygen-fonts-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/bluedevil-5.2.2.tar.xz";
+      sha256 = "193jrrcqkz1v8dh6wmjipnnpcs17fawciy6q285ipxhas1ma93hs";
+      name = "bluedevil-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "powerdevil-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/lqny6rqbrgpadkm6d1s52i9959zwhjh8-powerdevil-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "kde-cli-tools-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/5yc85mx30w54d25a8zivbw77s2vhlng8-kde-cli-tools-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/powerdevil-5.2.0.tar.xz";
-      sha256 = "1mi60xn4pgwrq4w3i45gxqjqqfwjxzkkyx89fkwwj1xv68bkwshs";
-      name = "powerdevil-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/kde-cli-tools-5.2.2.tar.xz";
+      sha256 = "0rx7xi5f4cx4y9kry56mjcqkk8sllw1rwv74hq81nyz6wlcq20zm";
+      name = "kde-cli-tools-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "muon-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/f7i8c6ig71506aqcmj3mp8yapyid5zki-muon-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "plasma-desktop-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/k5fzvwdsv7s9na2a3rr2cxysh194rbmq-plasma-desktop-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/muon-5.2.0.tar.xz";
-      sha256 = "15vcrm7y5khpc0rngzqbhizg2w0rz6adf5v3cpwafmqaq3iqlcb7";
-      name = "muon-5.2.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/plasma-desktop-5.2.2.tar.xz";
+      sha256 = "04zid1d4qmw56210hricn2mf04pv28p2063lhax2z3wxynq0wjyl";
+      name = "plasma-desktop-5.2.2.tar.xz";
     };
   }
   {
-    name = stdenv.lib.nameFromURL "khotkeys-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/6sqh6vy8i8xg5xqh0b2ic1a3wb1nv2p8-khotkeys-5.2.0.tar.xz";
+    name = stdenv.lib.nameFromURL "kde-gtk-config-5.2.2.tar.xz" ".tar";
+    store = "/nix/store/fimbgb9rhzcqmbzhspvdfkl818frpklf-kde-gtk-config-5.2.2.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/khotkeys-5.2.0.tar.xz";
-      sha256 = "187757g70wjq1v9r7nf3fxc6233sb5m28s4aswlm7rjvys5lmkch";
-      name = "khotkeys-5.2.0.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "kwin-5.2.0.tar.xz" ".tar";
-    store = "/nix/store/hrv9ikwphl3mg8sk6i8b9q3wj5ca24ni-kwin-5.2.0.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.0/kwin-5.2.0.tar.xz";
-      sha256 = "0ys76xllgr2034bxpr5m1qm5v8qp8wnzn09f6gghcvnm3lqki79q";
-      name = "kwin-5.2.0.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "kio-extras-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/79invr6hmjir390chxkbqwijfl47sn44-kio-extras-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/kio-extras-5.2.1.tar.xz";
-      sha256 = "0b410hrwpanshvnr3qsgcpza142d178nr3hsgb0r0ssfh0wycmm8";
-      name = "kio-extras-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "kde-gtk-config-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/wp46hfmfna4343jryqnxgkx0i73w206m-kde-gtk-config-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/kde-gtk-config-5.2.1.tar.xz";
-      sha256 = "0d1ll4wx1wr14rczjmzxpfiwp67i0ljn172c9w8vhvrv7gy579vw";
-      name = "kde-gtk-config-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "oxygen-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/qsi6ridvxykn2qpdq6h8s85dcnn04l1a-oxygen-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/oxygen-5.2.1.tar.xz";
-      sha256 = "1aj9y24ii51av8ydkk07nj666xk6igqkqqhlcpcc513qy87l041l";
-      name = "oxygen-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "khotkeys-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/98gn6w9nnzl0901dgs7kzm9j5kgf9i75-khotkeys-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/khotkeys-5.2.1.tar.xz";
-      sha256 = "012hnykqwx4asmbsd84kqzrq90bwkpryh7nribpsc99kwlngdgsn";
-      name = "khotkeys-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "plasma-desktop-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/ndkx7f2agaxdgn0l8yz9p3a0ahkhbyy8-plasma-desktop-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/plasma-desktop-5.2.1.tar.xz";
-      sha256 = "08pjyvb8lzjd0pmc72k8c6jcgprzq0g8psd5vhmvw614j9pz1a5d";
-      name = "plasma-desktop-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "baloo-5.6.1.tar.xz" ".tar";
-    store = "/nix/store/qjcgng89qgribr5np0vrvj86jvvprsg4-baloo-5.6.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/baloo-5.6.1.tar.xz";
-      sha256 = "1agf2vqkx9hb95di99c65752q9wjnyhkz1iwwvyk1n1a7jzvdqf2";
-      name = "baloo-5.6.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "sddm-kcm-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/g5lazmji9vlyiqkl6sj8h6i0yzdgnx1k-sddm-kcm-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/sddm-kcm-5.2.1.tar.xz";
-      sha256 = "0jjis582j1rk8ss64ys94izsg29sik0khv3czzw5zjqns22kn2r3";
-      name = "sddm-kcm-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "powerdevil-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/dv4cbwkmvpinz0v3s9y6p0ifci0q5fh0-powerdevil-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/powerdevil-5.2.1.tar.xz";
-      sha256 = "147hpzwmw0vxysp7wv0fhmrgaw1aclap70ii7i5pz05k093xngfm";
-      name = "powerdevil-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "plasma-workspace-wallpaper-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/mfchg5yspiyzvhhp5qh6j3zwfnwpca70-plasma-workspace-wallpaper-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/plasma-workspace-wallpaper-5.2.1.tar.xz";
-      sha256 = "0cr6s3rs2gz8cq93q7l2w2g0ibzqqlyh0v1nkzhpyxqq0vggjliw";
-      name = "plasma-workspace-wallpaper-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "libbluedevil-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/iwiksm38d0ywn3x4rvcfjiynknxmy628-libbluedevil-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/libbluedevil-5.2.1.tar.xz";
-      sha256 = "1wqk03pxl2bzy4f77fy1zwlrlv3k96x9xz8qnavkir9j0i3ijndp";
-      name = "libbluedevil-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "kfilemetadata-5.6.1.tar.xz" ".tar";
-    store = "/nix/store/m3f02ph2gqj8zw3p1kq86ih6m423i670-kfilemetadata-5.6.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/kfilemetadata-5.6.1.tar.xz";
-      sha256 = "0w6dzhng4wp4mrxnq6859np6j3h9iydj4dscp1qr3zc0y377blw3";
-      name = "kfilemetadata-5.6.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "milou-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/f5979rdy20yxjbh9qif3wf7sylhdfr5i-milou-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/milou-5.2.1.tar.xz";
-      sha256 = "1q5bfw7wbgq3gz5r3sdvx7rmsf4cbj501cy1asl6bf1grshjqiyn";
-      name = "milou-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "ksysguard-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/6llw96fvpb79s3482w0v3ahb6qzn8czi-ksysguard-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/ksysguard-5.2.1.tar.xz";
-      sha256 = "06sr86siw43ly1c8iqjd672szxxjqxl6n8gnxmf92h3qqh1i8a2k";
-      name = "ksysguard-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "kmenuedit-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/fka4bg5h2hz93knjv2kqvz62dg5pk805-kmenuedit-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/kmenuedit-5.2.1.tar.xz";
-      sha256 = "0kpfxgm8jfm2lyf7wxmnnl9flligmds8f6fy1cy36fqxpzhcal98";
-      name = "kmenuedit-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "systemsettings-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/942knn924cz51wwn3jimhcp799zlc7c8-systemsettings-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/systemsettings-5.2.1.tar.xz";
-      sha256 = "0ib84irgdbjd3sga7csjx59c2wxg34yr3j9a8ajhqvdq34yb14n4";
-      name = "systemsettings-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "muon-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/fvq7swhq8343kr70vjsl11bv1c3ayw3k-muon-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/muon-5.2.1.tar.xz";
-      sha256 = "115a7q2ns0h6lszn1lq84y5bk02fm4ly3alxkig7976jh8rbykxf";
-      name = "muon-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "plasma-nm-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/igw2v8zgczarw9ynxf473mfl76y6wd4j-plasma-nm-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/plasma-nm-5.2.1.tar.xz";
-      sha256 = "1c4gkxv24kdl2b5gslljihwh5h0v970f70802swblgrp87819bfj";
-      name = "plasma-nm-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "libksysguard-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/zkrwgpjsa2761wpmic225szjs4503kss-libksysguard-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/libksysguard-5.2.1.tar.xz";
-      sha256 = "0f0s3hafdvgvscfbvkkdll95rzxa44j89qm7cmsclaqclmnwcfa2";
-      name = "libksysguard-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "polkit-kde-agent-1-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/gsni5ny5qx2j1vic0q1pa0xb0126x2z0-polkit-kde-agent-1-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/polkit-kde-agent-1-5.2.1.tar.xz";
-      sha256 = "0scmsiwwmmz1by8yzh5waa8ngp13hk7yihxh0bf0mfph8zkv3jf4";
-      name = "polkit-kde-agent-1-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "kwin-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/n8bydi50mqc41sxh95v1zyncfh157am1-kwin-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/kwin-5.2.1.tar.xz";
-      sha256 = "1cp7rak0y7jjizj9ampx2wcvra0kffxjs7grd2j57s4qy3z9az6i";
-      name = "kwin-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "plasma-workspace-wallpapers-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/cmrfclyx47g0byimi9fk2vgc92mi8vjd-plasma-workspace-wallpapers-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/plasma-workspace-wallpapers-5.2.1.tar.xz";
-      sha256 = "0dhbwygbxzjxzklcrqa2429k1harl9gz33l9183bz3q62iwcxf0x";
-      name = "plasma-workspace-wallpapers-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "bluedevil-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/5mj21ln4sm2i32xbhzbadjhgxhig0fjs-bluedevil-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/bluedevil-5.2.1.tar.xz";
-      sha256 = "1jahp2a8v4hmar8qfiw04miiih5br5s3jpkqlqmmpc56vn1czx6m";
-      name = "bluedevil-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "kinfocenter-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/cww4i8a48yhm0mddak67lqy9lld20wy3-kinfocenter-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/kinfocenter-5.2.1.tar.xz";
-      sha256 = "141mkk1gnhmnxxk0j1mn4p5zzwyjkbbwmwbpqq2adaar18p917i8";
-      name = "kinfocenter-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "kscreen-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/h65gaypalzzqfgq3vcc495cdan9k4p5v-kscreen-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/kscreen-5.2.1.tar.xz";
-      sha256 = "164vwvqrvzjczg2nbi9wkpnk8yki240iz2h5j50n5gkqvgg0w7df";
-      name = "kscreen-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "oxygen-fonts-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/hlcr09wkzjs62vwawsi9d611n0gxrixp-oxygen-fonts-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/oxygen-fonts-5.2.1.tar.xz";
-      sha256 = "0xnhh135yihmv40imd3mibwzcfdxgbn1mk4rjrsj5fqni113f0lm";
-      name = "oxygen-fonts-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "libkscreen-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/6xs5v03w12rmqpz235sk9scxap51s2db-libkscreen-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/libkscreen-5.2.1.tar.xz";
-      sha256 = "0i7vm73gs1f715fnmacrdnvk1hij03d72fr70wwa3x18cdcg4qas";
-      name = "libkscreen-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "breeze-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/8sr3b4ah8ds74wgfna9zcnq6vm5s3kn3-breeze-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/breeze-5.2.1.tar.xz";
-      sha256 = "0qdps15mr897s2pcjdci4nyg81n3j90ksz7jybqfkd0gr9l14iy5";
-      name = "breeze-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "libmm-qt-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/cgj3wzm22izb1hvbx3wdd18zw3wswgil-libmm-qt-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/libmm-qt-5.2.1.tar.xz";
-      sha256 = "0n3q4bgj4ijrx7hdrnbbhxfnw4w97vgj5ba341qwf89hkhc4dhwn";
-      name = "libmm-qt-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "kwrited-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/l3swq17a373a0z131mvqn4xa0nwsvjp5-kwrited-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/kwrited-5.2.1.tar.xz";
-      sha256 = "006y89c7pxzc55lrkjrvyrywj4j95641n3j0b5vjr2mgxcnv8q7a";
-      name = "kwrited-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "kdeplasma-addons-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/06vk8iv3k4xb96rghh6jva6zj8q9a7ha-kdeplasma-addons-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/kdeplasma-addons-5.2.1.tar.xz";
-      sha256 = "1lfb6f5h1qjbl0zyqw5q98b27hw16lszyk1nacgncp3ig1y177r3";
-      name = "kdeplasma-addons-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "ksshaskpass-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/fydms9jaal65yga60hngnz7hmz268wi2-ksshaskpass-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/ksshaskpass-5.2.1.tar.xz";
-      sha256 = "18wa7naxv7g7zrrkrbh9iljd4h479cq6xmair5iqc0cbbfw7znm0";
-      name = "ksshaskpass-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "kde-cli-tools-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/1rm663f8mdif77m0wrkib534yskj0g6n-kde-cli-tools-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/kde-cli-tools-5.2.1.tar.xz";
-      sha256 = "0zxrn1j4lmlj0s6j5245sd0ykg9wa93i0d8qzca4rjxn5mh87v9q";
-      name = "kde-cli-tools-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "kdecoration-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/06pjfn5j8lwbd7dj808mjs2bsfwbc3hr-kdecoration-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/kdecoration-5.2.1.tar.xz";
-      sha256 = "0910hgh64xbap213sjj1bbxwmibi74chdyyp2qc149f5anqs3fcy";
-      name = "kdecoration-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "kwayland-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/03np6kr81s99j3ijzq236ywc8nkxpy0j-kwayland-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/kwayland-5.2.1.tar.xz";
-      sha256 = "1c7h9csiam65jkrlg81iqi9y7q3mf63af87zkf6nfalbmz6j0p8l";
-      name = "kwayland-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "khelpcenter-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/2ws6508gv1m375l4xcyf6pa8q5c26748-khelpcenter-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/khelpcenter-5.2.1.tar.xz";
-      sha256 = "17sl0va35p420s8lmyz1pzyhzmrssvakc3w06xjj7f6hvgh8iqxw";
-      name = "khelpcenter-5.2.1.tar.xz";
-    };
-  }
-  {
-    name = stdenv.lib.nameFromURL "plasma-workspace-5.2.1.tar.xz" ".tar";
-    store = "/nix/store/04b1cp5432y80dl8a55xy4nvw586f33c-plasma-workspace-5.2.1.tar.xz";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.1/plasma-workspace-5.2.1.tar.xz";
-      sha256 = "0ldls1q5f88imc4cvxizssizswfgalh9ix95ab7p5f6ylizagp63";
-      name = "plasma-workspace-5.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/kde-gtk-config-5.2.2.tar.xz";
+      sha256 = "0hyhxm6crzrcdnf06aav4pg6dfvhag5lcxprhhm83cfcrxqi05qb";
+      name = "kde-gtk-config-5.2.2.tar.xz";
     };
   }
 ]
diff --git a/pkgs/desktops/plasma-5.2/manifest.sh b/pkgs/desktops/plasma-5.2/manifest.sh
index 9b76cca08406..ec5e9f5ac3e2 100755
--- a/pkgs/desktops/plasma-5.2/manifest.sh
+++ b/pkgs/desktops/plasma-5.2/manifest.sh
@@ -5,8 +5,7 @@ if [ $# -eq 0 ]; then
   # The extra slash at the end of the URL is necessary to stop wget
   # from recursing over the whole server! (No, it's not a bug.)
   $(nix-build ../../.. -A autonix.manifest) \
-      http://download.kde.org/stable/plasma/5.2.0/ \
-      http://download.kde.org/stable/plasma/5.2.1/ \
+      http://download.kde.org/stable/plasma/5.2.2/ \
       -A '*.tar.xz'
 
 else
