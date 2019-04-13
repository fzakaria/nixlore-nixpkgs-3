From: =?utf-8?q?G=C3=BCrkan_G=C3=BCr?= <gurkan.gur@innogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krunner-pass: Add dbus to CMakeLists
Date: Sat, 13 Apr 2019 15:36:45 +0000
Message-ID: <59404.patch.04f0cb7c87f1@nixpkgs.nixlore.dev>
In-Reply-To: <59404@nixpkgs.nixlore.dev>
References: <59404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59404/commits/04f0cb7c87f1a12a381fe52a7fe9816d8add9028
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/krunner-pass/default.nix     |  1 +
 pkgs/tools/security/krunner-pass/pass-dbus.patch | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/tools/security/krunner-pass/pass-dbus.patch

diff --git a/pkgs/tools/security/krunner-pass/default.nix b/pkgs/tools/security/krunner-pass/default.nix
index dac6df56a796..4508e4cc067b 100644
--- a/pkgs/tools/security/krunner-pass/default.nix
+++ b/pkgs/tools/security/krunner-pass/default.nix
@@ -28,6 +28,7 @@ mkDerivation rec {
 
   patches = [
     ./pass-path.patch
+    ./pass-dbus.patch
   ];
 
   CXXFLAGS = [
diff --git a/pkgs/tools/security/krunner-pass/pass-dbus.patch b/pkgs/tools/security/krunner-pass/pass-dbus.patch
new file mode 100644
index 000000000000..58b93cda0e5c
--- /dev/null
+++ b/pkgs/tools/security/krunner-pass/pass-dbus.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index c02f9d0..85c5b99 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -5,7 +5,7 @@
+      ${ECM_MODULE_PATH} ${ECM_KDE_MODULE_DIR} ${CMAKE_MODULE_PATH}
+ )
+ 
+-find_package (Qt5 ${QT_MIN_VERSION} REQUIRED CONFIG COMPONENTS Widgets Core Quick)
++find_package (Qt5 ${QT_MIN_VERSION} REQUIRED CONFIG COMPONENTS Widgets Core Quick DBus)
+ find_package (KF5 ${KF5_MIN_VERSION} REQUIRED COMPONENTS I18n Service Runner TextWidgets ConfigWidgets PlasmaQuick Notifications)
+ 
+ include(KDEInstallDirs)
