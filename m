From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvidia: Add a kernel 3.14 compatibility patch
Date: Sat, 05 Apr 2014 23:22:37 +0000
Message-ID: <2140.patch.fcc538687aa9@nixpkgs.nixlore.dev>
In-Reply-To: <2140@nixpkgs.nixlore.dev>
References: <2140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2140/commits/fcc538687aa90de80de024561aa4aaf4cdb4ee33
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix       |  3 +++
 pkgs/os-specific/linux/nvidia-x11/nvidia-3.14.patch | 12 ++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/nvidia-3.14.patch

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 919e89a9f563..c02e0407f49f 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -38,6 +38,9 @@ stdenv.mkDerivation {
 
   kernel = if libsOnly then null else kernel.dev;
 
+  # Remove after linux 3.14 compatibility is added
+  patches = optional (versionAtLeast kernel.version "3.14") ./nvidia-3.14.patch;
+
   dontStrip = true;
 
   glPath = stdenv.lib.makeLibraryPath [xlibs.libXext xlibs.libX11 xlibs.libXrandr];
diff --git a/pkgs/os-specific/linux/nvidia-x11/nvidia-3.14.patch b/pkgs/os-specific/linux/nvidia-x11/nvidia-3.14.patch
new file mode 100644
index 000000000000..07fb7652d32d
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-x11/nvidia-3.14.patch
@@ -0,0 +1,12 @@
+--- a/kernel/nv-linux.h         2014-01-09 04:49:25.000000000 +0200
++++ b/kernel/nv-linux.h         2014-02-05 16:46:55.552408568 +0200
+@@ -273,8 +273,7 @@
+ #endif
+ 
+ #if !defined(NV_VMWARE) && defined(CONFIG_ACPI)
+-#include <acpi/acpi.h>
+-#include <acpi/acpi_drivers.h>
++#include <linux/acpi.h>
+ #if defined(NV_ACPI_DEVICE_OPS_HAS_MATCH) || defined(ACPI_VIDEO_HID)
+ #define NV_LINUX_ACPI_EVENTS_SUPPORTED 1
+ #endif
