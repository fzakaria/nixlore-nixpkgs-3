From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos: Removes zfs support from "new_kernel" installer variants
Date: Fri, 19 Apr 2019 02:11:01 +0000
Message-ID: <59863.patch.9bb5551f8563@nixpkgs.nixlore.dev>
In-Reply-To: <59863@nixpkgs.nixlore.dev>
References: <59863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59863/commits/9bb5551f85634005b2198db848d7d28bdcb45330
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because of the phases where zfs support is not yet
available for the new kernel, forcing "new_kernel" variants not to be
built. This might be affecting aarch64-linux more often than
x86_64-linux.

The x86_64-linux image is seldom used, most likely uses are for
extremely new hardware exhibiting issues on the current LTS. The
aarch64-linux image is more likely to be used considering how board
support is always improving. It was the previous default on
aarch64-linux.
---
 .../cd-dvd/installation-cd-graphical-kde-new-kernel.nix  | 9 ++++-----
 .../cd-dvd/installation-cd-minimal-new-kernel.nix        | 9 ++++-----
 .../installer/cd-dvd/sd-image-aarch64-new-kernel.nix     | 9 ++++-----
 nixos/modules/profiles/base.nix                          | 2 +-
 nixos/modules/profiles/latest-kernel.nix                 | 6 ++++++
 5 files changed, 19 insertions(+), 16 deletions(-)
 create mode 100644 nixos/modules/profiles/latest-kernel.nix

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde-new-kernel.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde-new-kernel.nix
index 3336d512cfd8..7456bba5ca47 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde-new-kernel.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde-new-kernel.nix
@@ -1,7 +1,6 @@
-{ pkgs, ... }:
-
 {
-  imports = [ ./installation-cd-graphical-kde.nix ];
-
-  boot.kernelPackages = pkgs.linuxPackages_latest;
+  imports = [
+    ./installation-cd-graphical-kde.nix
+    ../../profiles/latest-kernel.nix
+  ];
 }
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-minimal-new-kernel.nix b/nixos/modules/installer/cd-dvd/installation-cd-minimal-new-kernel.nix
index 3911a2b01b1e..26b7cc6c2947 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-minimal-new-kernel.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-minimal-new-kernel.nix
@@ -1,7 +1,6 @@
-{ pkgs, ... }:
-
 {
-  imports = [ ./installation-cd-minimal.nix ];
-
-  boot.kernelPackages = pkgs.linuxPackages_latest;
+  imports = [
+    ./installation-cd-minimal.nix
+    ../../profiles/latest-kernel.nix
+  ];
 }
diff --git a/nixos/modules/installer/cd-dvd/sd-image-aarch64-new-kernel.nix b/nixos/modules/installer/cd-dvd/sd-image-aarch64-new-kernel.nix
index 2882fbcc7305..718c02ff7b3d 100644
--- a/nixos/modules/installer/cd-dvd/sd-image-aarch64-new-kernel.nix
+++ b/nixos/modules/installer/cd-dvd/sd-image-aarch64-new-kernel.nix
@@ -1,7 +1,6 @@
-{ pkgs, ... }:
-
 {
-  imports = [ ./sd-image-aarch64.nix ];
-
-  boot.kernelPackages = pkgs.linuxPackages_latest;
+  imports = [
+    ./sd-image-aarch64.nix
+    ../../profiles/latest-kernel.nix
+  ];
 }
diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
index 2a2fe119d30c..bc45658d01bf 100644
--- a/nixos/modules/profiles/base.nix
+++ b/nixos/modules/profiles/base.nix
@@ -49,7 +49,7 @@
   ];
 
   # Include support for various filesystems.
-  boot.supportedFilesystems = [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "zfs" "ntfs" "cifs" ];
+  boot.supportedFilesystems = lib.mkDefault [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "zfs" "ntfs" "cifs" ];
 
   # Configure host id for ZFS to work
   networking.hostId = lib.mkDefault "8425e349";
diff --git a/nixos/modules/profiles/latest-kernel.nix b/nixos/modules/profiles/latest-kernel.nix
new file mode 100644
index 000000000000..6d1bb16dc827
--- /dev/null
+++ b/nixos/modules/profiles/latest-kernel.nix
@@ -0,0 +1,6 @@
+{ pkgs, ... }:
+
+{
+  boot.kernelPackages = pkgs.linuxPackages_latest;
+  boot.supportedFilesystems = [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "ntfs" "cifs" ];
+}
