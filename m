From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.palace: fix import without audio devices
Date: Wed, 30 Dec 2026 00:03:39 +0000
Message-ID: <609206.patch.00974b23d1f9@nixpkgs.nixlore.dev>
In-Reply-To: <609206@nixpkgs.nixlore.dev>
References: <609206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609206/commits/00974b23d1f9a939c4dc677e7dbad8a31b50c6b1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../python-modules/palace/default.nix         |  8 ++-
 .../palace/no-audio-devices.patch             | 52 +++++++++++++++++++
 2 files changed, 58 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/palace/no-audio-devices.patch

diff --git a/pkgs/development/python-modules/palace/default.nix b/pkgs/development/python-modules/palace/default.nix
index a9ef15d156d0..9e51d0af9bfb 100644
--- a/pkgs/development/python-modules/palace/default.nix
+++ b/pkgs/development/python-modules/palace/default.nix
@@ -20,8 +20,12 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-kt0Wc3XRQrSug6k2gwH1WetUWWz8AmT+Nm+FTXwZFfw=";
   };
 
-  # Upstream is inactive since 2021 and only supports Cython 0.29
-  patches = [ ./cython-3.patch ];
+  patches = [
+    # Upstream is inactive since 2021 and only supports Cython 0.29
+    ./cython-3.patch
+    # Importing palace crashes when there is no playback or capture device
+    ./no-audio-devices.patch
+  ];
 
   # Nix uses Release CMake configuration instead of what is assumed by palace.
   postPatch = ''
diff --git a/pkgs/development/python-modules/palace/no-audio-devices.patch b/pkgs/development/python-modules/palace/no-audio-devices.patch
new file mode 100644
index 000000000000..8d892b3cc4ad
--- /dev/null
+++ b/pkgs/development/python-modules/palace/no-audio-devices.patch
@@ -0,0 +1,52 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Tue, 29 Dec 2026 01:36:08 -0300
+Subject: [PATCH] Fix import without audio devices
+
+---
+ src/palace.pyx | 25 ++++++++++++++++---------
+ 1 file changed, 16 insertions(+), 9 deletions(-)
+
+diff --git a/src/palace.pyx b/src/palace.pyx
+index c812ff6..a41f607 100644
+--- a/src/palace.pyx
++++ b/src/palace.pyx
+@@ -424,22 +424,29 @@ cdef class DeviceNames:
+     cdef readonly tuple capture
+ 
+     def __cinit__(self) -> None:
++        cdef str default_name
+         cdef list basic = devmgr.enumerate(alure.DeviceEnumeration.Basic)
+-        default: int = basic.index(devmgr.default_device_name(
+-            alure.DefaultDeviceType.Basic))
+-        basic[0], basic[default] = basic[default], basic[0]
++        default_name = devmgr.default_device_name(
++            alure.DefaultDeviceType.Basic)
++        if default_name in basic:
++            default: int = basic.index(default_name)
++            basic[0], basic[default] = basic[default], basic[0]
+         self.basic = tuple(basic)
+ 
+         cdef list full = devmgr.enumerate(alure.DeviceEnumeration.Full)
+-        default: int = full.index(devmgr.default_device_name(
+-            alure.DefaultDeviceType.Full))
+-        full[0], full[default] = full[default], full[0]
++        default_name = devmgr.default_device_name(
++            alure.DefaultDeviceType.Full)
++        if default_name in full:
++            default: int = full.index(default_name)
++            full[0], full[default] = full[default], full[0]
+         self.full = tuple(full)
+ 
+         cdef list capture = devmgr.enumerate(alure.DeviceEnumeration.Capture)
+-        default: int = capture.index(devmgr.default_device_name(
+-            alure.DefaultDeviceType.Capture))
+-        capture[0], capture[default] = capture[default], capture[0]
++        default_name = devmgr.default_device_name(
++            alure.DefaultDeviceType.Capture)
++        if default_name in capture:
++            default: int = capture.index(default_name)
++            capture[0], capture[default] = capture[default], capture[0]
+         self.capture = tuple(capture)
+ 
+     def __repr__(self) -> str:
