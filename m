From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] usbip: Init at ${kernel.version}
Date: Wed, 22 Nov 2017 21:40:57 +0000
Message-ID: <31948.patch.95ae87d4ceb0@nixpkgs.nixlore.dev>
In-Reply-To: <31948@nixpkgs.nixlore.dev>
References: <31948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31948/commits/95ae87d4ceb0e4ce7280af769d4dae8d45776a22
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/usbip/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/os-specific/linux/usbip/default.nix

diff --git a/pkgs/os-specific/linux/usbip/default.nix b/pkgs/os-specific/linux/usbip/default.nix
new file mode 100644
index 000000000000..3878a64b90e8
--- /dev/null
+++ b/pkgs/os-specific/linux/usbip/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, lib, kernel, udev, autoconf, automake, libtool }:
+
+stdenv.mkDerivation rec {
+  name = "usbip-${kernel.name}";
+
+  src = kernel.src;
+
+  buildInputs = [ udev autoconf automake libtool ];
+
+  preConfigure = ''
+    cd tools/usb/usbip/
+    ./autogen.sh
+  '';
+
+  meta = {
+    homepage = https://github.com/torvalds/linux/tree/master/tools/usb/usbip;
+    description = "allows to pass USB device from server to client over the network";
+    license = lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69e856ad5a7a..a998fe461f59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12718,6 +12718,8 @@ with pkgs;
 
     tp_smapi = callPackage ../os-specific/linux/tp_smapi { };
 
+    usbip = callPackage ../os-specific/linux/usbip { };
+
     v86d = callPackage ../os-specific/linux/v86d { };
 
     vhba = callPackage ../misc/emulators/cdemu/vhba.nix { };
