From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ckb-next: from 0.2.9 0 -> 0.3.1 Update to new release. Changed to cmake. Added udev rules for /dev/input/by-id/ to give keyboard consistent name (for VM input, etc.)
Date: Mon, 01 Oct 2018 13:46:35 +0000
Message-ID: <47597.patch.25d4957b2671@nixpkgs.nixlore.dev>
In-Reply-To: <47597@nixpkgs.nixlore.dev>
References: <47597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47597/commits/25d4957b2671d01d73a6931ceba63c39a515f258
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ckb/ckb-modprobe.patch  | 24 ++++++++--------
 pkgs/tools/misc/ckb/daemon.patch        | 22 +++++++++++++++
 pkgs/tools/misc/ckb/default.nix         | 37 +++++++++++++++----------
 pkgs/tools/misc/ckb/dev_name.patch      | 32 +++++++++++++++++++++
 pkgs/tools/misc/ckb/libs_ckb_next.patch | 19 +++++++++++++
 pkgs/tools/misc/ckb/udev_rules.patch    |  8 ++++++
 6 files changed, 115 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/tools/misc/ckb/daemon.patch
 create mode 100644 pkgs/tools/misc/ckb/dev_name.patch
 create mode 100644 pkgs/tools/misc/ckb/libs_ckb_next.patch
 create mode 100644 pkgs/tools/misc/ckb/udev_rules.patch

diff --git a/pkgs/tools/misc/ckb/ckb-modprobe.patch b/pkgs/tools/misc/ckb/ckb-modprobe.patch
index 8024151159cf..f2c49efe7445 100644
--- a/pkgs/tools/misc/ckb/ckb-modprobe.patch
+++ b/pkgs/tools/misc/ckb/ckb-modprobe.patch
@@ -1,13 +1,13 @@
-diff --git a/src/ckb-daemon/usb_linux.c b/src/ckb-daemon/usb_linux.c
-index 8673f86..4714305 100644
---- a/src/ckb-daemon/usb_linux.c
-+++ b/src/ckb-daemon/usb_linux.c
-@@ -440,7 +440,7 @@ static void udev_enum(){
- 
- int usbmain(){
+diff --git a/src/daemon/usb_linux.c b/src/daemon/usb_linux.c
+index 69599c4..9a80aa0 100644
+--- a/src/daemon/usb_linux.c
++++ b/src/daemon/usb_linux.c
+@@ -758,7 +758,7 @@ int usbmain(){
+     /// First check whether the uinput module is loaded by the kernel.
+     ///
      // Load the uinput module (if it's not loaded already)
--    if(system("modprobe uinput") != 0)
-+    if(system("@kmod@/bin/modprobe uinput") != 0)
-         ckb_warn("Failed to load uinput module\n");
- 
-     // Create the udev object
+-    if(system("modprobe uinput") != 0) {
++    if(system("@kmod@/bin/modprobe uinput") != 0) {
+         ckb_fatal("Failed to load uinput module\n");
+         return -1;
+     }
diff --git a/pkgs/tools/misc/ckb/daemon.patch b/pkgs/tools/misc/ckb/daemon.patch
new file mode 100644
index 000000000000..8d51c30de0b1
--- /dev/null
+++ b/pkgs/tools/misc/ckb/daemon.patch
@@ -0,0 +1,22 @@
+diff --git a/src/daemon/CMakeLists.txt b/src/daemon/CMakeLists.txt
+index 09056a7..d9685f7 100644
+--- a/src/daemon/CMakeLists.txt
++++ b/src/daemon/CMakeLists.txt
+@@ -419,7 +419,7 @@ if ("${CKB_NEXT_INIT_SYSTEM}" STREQUAL "launchd")
+ elseif ("${CKB_NEXT_INIT_SYSTEM}" STREQUAL "systemd")
+     install(
+         FILES "${CMAKE_CURRENT_BINARY_DIR}/service/ckb-next-daemon.service"
+-        DESTINATION "/usr/lib/systemd/system"
++        DESTINATION "./usr/lib/systemd/system"
+         PERMISSIONS
+         OWNER_READ OWNER_WRITE
+         GROUP_READ
+@@ -456,7 +456,7 @@ endif ()
+ if (LINUX)
+   install(
+     FILES "${CMAKE_SOURCE_DIR}/linux/udev/99-ckb-daemon.rules"
+-    DESTINATION "/etc/udev/rules.d"
++    DESTINATION "./etc/udev/rules.d"
+     PERMISSIONS
+     OWNER_READ OWNER_WRITE
+     GROUP_READ
diff --git a/pkgs/tools/misc/ckb/default.nix b/pkgs/tools/misc/ckb/default.nix
index 57be1b89e469..52e9cd087c98 100644
--- a/pkgs/tools/misc/ckb/default.nix
+++ b/pkgs/tools/misc/ckb/default.nix
@@ -1,47 +1,54 @@
-{ stdenv, fetchFromGitHub, substituteAll, udev
-, pkgconfig, qtbase, qmake, zlib, kmod }:
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, systemd, udev, substituteAll
+, qtbase, zlib, kmod, libpulseaudio, libappindicator-gtk2, gnused }:
 
 stdenv.mkDerivation rec {
-  version = "0.2.9";
+  version = "0.3.1";
   name = "ckb-next-${version}";
 
   src = fetchFromGitHub {
     owner = "ckb-next";
     repo = "ckb-next";
     rev = "v${version}";
-    sha256 = "0hl41znyhp3k5l9rcgz0gig36gsg95ivrs1dyngv45q9jkr6fchm";
+    sha256 = "1jivz6k4qkjykps5z80dhbs2pgn6w2nwam52w56yg8393zskknn8";
   };
 
   buildInputs = [
-    udev
-    qtbase
-    zlib
+    systemd udev qtbase zlib gnused
+    libpulseaudio libappindicator-gtk2
   ];
 
   nativeBuildInputs = [
     pkgconfig
-    qmake
+    cmake
   ];
 
   patches = [
-    ./ckb-animations-location.patch
     (substituteAll {
       name = "ckb-modprobe.patch";
       src = ./ckb-modprobe.patch;
       inherit kmod;
     })
+    ./daemon.patch
+    ./libs_ckb_next.patch
+    ./dev_name.patch
+    #Update udev rules for /dev/input/by-id. remove on next ckb release.
+    (substituteAll {
+      name = "udev_rules.patch";
+      src = ./udev_rules.patch;
+      inherit gnused;
+    })
   ];
 
   doCheck = false;
 
-  installPhase = ''
-    runHook preInstall
+  #installPhase = ''
+  #  runHook preInstall
 
-    install -D --mode 0755 --target-directory $out/bin bin/ckb-daemon bin/ckb
-    install -D --mode 0755 --target-directory $out/libexec/ckb-animations bin/ckb-animations/*
+  #  install -D --mode 0755 --target-directory $out/bin bin/ckb-daemon bin/ckb
+  #  install -D --mode 0755 --target-directory $out/libexec/ckb-animations bin/ckb-animations/*
 
-    runHook postInstall
-  '';
+  #  runHook postInstall
+  #'';
 
   meta = with stdenv.lib; {
     description = "Driver and configuration tool for Corsair keyboards and mice";
diff --git a/pkgs/tools/misc/ckb/dev_name.patch b/pkgs/tools/misc/ckb/dev_name.patch
new file mode 100644
index 000000000000..350f00fa70ad
--- /dev/null
+++ b/pkgs/tools/misc/ckb/dev_name.patch
@@ -0,0 +1,32 @@
+From c51cc0cdea650f42ebdb1f77bf3a2b81197ac43f Mon Sep 17 00:00:00 2001
+From: Tasos Sahanidis <tasos@tasossah.com>
+Date: Sun, 12 Aug 2018 17:39:12 +0300
+Subject: [PATCH] Show virtual device type in name
+
+---
+ src/daemon/input_linux.c | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/src/daemon/input_linux.c b/src/daemon/input_linux.c
+index ef6ac040..83326c3c 100644
+--- a/src/daemon/input_linux.c
++++ b/src/daemon/input_linux.c
+@@ -64,7 +64,8 @@ int os_inputopen(usbdevice* kb){
+     int index = INDEX_OF(kb, keyboard);
+     struct uinput_user_dev indev;
+     memset(&indev, 0, sizeof(indev));
+-    snprintf(indev.name, UINPUT_MAX_NAME_SIZE, "ckb%d: %s", index, kb->name);
++    snprintf(indev.name, UINPUT_MAX_NAME_SIZE - 5, "ckb%d: %s", index, kb->name);
++    strcat(indev.name, " vKB");
+     indev.id.bustype = BUS_USB;
+     indev.id.vendor = kb->vendor;
+     indev.id.product = kb->product;
+@@ -75,6 +76,8 @@ int os_inputopen(usbdevice* kb){
+     if(fd <= 0)
+         return 0;
+     // Open mouse
++    snprintf(indev.name, UINPUT_MAX_NAME_SIZE - 5, "ckb%d: %s", index, kb->name);
++    strcat(indev.name, " vM");
+     fd = uinputopen(&indev, 1);
+     kb->uinput_mouse = fd;
+     return fd <= 0;
diff --git a/pkgs/tools/misc/ckb/libs_ckb_next.patch b/pkgs/tools/misc/ckb/libs_ckb_next.patch
new file mode 100644
index 000000000000..a7d5b81e71be
--- /dev/null
+++ b/pkgs/tools/misc/ckb/libs_ckb_next.patch
@@ -0,0 +1,19 @@
+diff --git a/src/libs/ckb-next/CMakeLists.txt b/src/libs/ckb-next/CMakeLists.txt
+index ecc591c..c512e04 100644
+--- a/src/libs/ckb-next/CMakeLists.txt
++++ b/src/libs/ckb-next/CMakeLists.txt
+@@ -75,12 +75,12 @@ if(NOT MACOS)
+         NAMESPACE
+           ${CMAKE_PROJECT_NAME}::
+         DESTINATION
+-          "/usr/lib/cmake/${CMAKE_PROJECT_NAME}/${PROJECT_NAME}")
++          "./usr/lib/cmake/${CMAKE_PROJECT_NAME}/${PROJECT_NAME}")
+ 
+     install(
+         FILES
+           "cmake/${PROJECT_NAME}Config.cmake"
+           "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}/${PROJECT_NAME}ConfigVersion.cmake"
+         DESTINATION
+-          "/usr/lib/cmake/${CMAKE_PROJECT_NAME}/${PROJECT_NAME}")
++          "./usr/lib/cmake/${CMAKE_PROJECT_NAME}/${PROJECT_NAME}")
+ endif()
diff --git a/pkgs/tools/misc/ckb/udev_rules.patch b/pkgs/tools/misc/ckb/udev_rules.patch
new file mode 100644
index 000000000000..e4a4bf7f62c5
--- /dev/null
+++ b/pkgs/tools/misc/ckb/udev_rules.patch
@@ -0,0 +1,8 @@
+diff --git a/linux/udev/99-ckb-daemon.rules b/linux/udev/99-ckb-daemon.rules
+index a768bf2..28febf2 100644
+--- a/linux/udev/99-ckb-daemon.rules
++++ b/linux/udev/99-ckb-daemon.rules
+@@ -1 +1,2 @@
+-ACTION=="add|change", SUBSYSTEM=="input", ATTRS{name}=="ckb[0-9]: [A-Za-z0-9]*", ENV{ID_INPUT_JOYSTICK}=""
++# Mark ckb devices as not a joystick and create symlinks to the virtual input devices
++ACTION=="add|change", SUBSYSTEM=="input", ATTRS{name}=="ckb[0-9]: [A-Za-z0-9]*", ENV{ID_INPUT_JOYSTICK}="", PROGRAM="@gnused@/bin/sed 's/[0-9]: /-/' /sys/class/input/%k/device/name", ENV{.INPUT_NAME}="%c, "SYMLINK+="input/by-id/%E{.INPUT_NAME}-event"
