From: "cmacrae" <calum0macrae@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sd-image: Fix Raspberry Pi 4 image builder
Date: Mon, 20 Jan 2020 09:55:56 +0000
Message-ID: <78090.patch.febcf75be6a8@nixpkgs.nixlore.dev>
In-Reply-To: <78090@nixpkgs.nixlore.dev>
References: <78090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78090/commits/febcf75be6a8a481267c5d6a69d8d6d6bb784d62
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes address the issues outlined in #73487.
They allow for rebuilds of system configuration to persist on the
Raspberry Pi 4. Without these changes, SD images generated from this
expression won't write their boot configs correctly, and thus the Pi
will just reboot to the installer configuration.

Along with this, also create '/files/var/empty' to allow for sshd to
start up correctly.
---
 .../installer/cd-dvd/sd-image-raspberrypi4.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix b/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix
index c545a1e7e242..6ce85fbb9bad 100644
--- a/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix
+++ b/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix
@@ -18,14 +18,22 @@
 
   sdImage = {
     firmwareSize = 128;
-    # This is a hack to avoid replicating config.txt from boot.loader.raspberryPi
-    populateFirmwareCommands =
-      "${config.system.build.installBootLoader} ${config.system.build.toplevel} -d ./firmware";
-    # As the boot process is done entirely in the firmware partition.
-    populateRootCommands = "";
+    # /var/empty is needed for some services, such as sshd
+    populateRootCommands = "mkdir -p ./files/var/empty";
   };
 
   # the installation media is also the installation target,
   # so we don't want to provide the installation configuration.nix.
   installer.cloneConfig = false;
+
+	fileSystems = lib.mkForce {
+		"/boot" = {
+			device = "/dev/disk/by-label/FIRMWARE";
+			fsType = "vfat";
+		};
+		"/" = {
+			device = "/dev/disk/by-label/NIXOS_SD";
+			fsType = "ext4";
+		};
+	};
 }
