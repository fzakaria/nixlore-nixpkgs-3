From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add task that enables automatic device power management
Date: Tue, 11 Nov 2014 22:16:47 +0000
Message-ID: <4951.patch.607f4ce50335@nixpkgs.nixlore.dev>
In-Reply-To: <4951@nixpkgs.nixlore.dev>
References: <4951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4951/commits/607f4ce503358e10387bd5371ed30226e5c16500
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/tasks/device-power-management.nix | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 nixos/modules/tasks/device-power-management.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c6187125abbf..813ef2f139d6 100755
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -362,6 +362,7 @@
   ./system/upstart/upstart.nix
   ./tasks/bcache.nix
   ./tasks/cpu-freq.nix
+  ./tasks/device-power-management.nix
   ./tasks/encrypted-devices.nix
   ./tasks/filesystems.nix
   ./tasks/filesystems/btrfs.nix
diff --git a/nixos/modules/tasks/device-power-management.nix b/nixos/modules/tasks/device-power-management.nix
new file mode 100644
index 000000000000..afa502ff0cdf
--- /dev/null
+++ b/nixos/modules/tasks/device-power-management.nix
@@ -0,0 +1,19 @@
+{ config, lib, pkgs, ... }:
+
+{
+  config = lib.mkIf config.powerManagement.enable {
+    systemd.services."device-pm" = {
+      description = "Enable automatic device power management";
+      requires = [ "systemd-udev-trigger.service" ];
+      wantedBy = [ "multi-user.target" ];
+      script = ''
+        shopt -s nullglob
+        for x in /sys/bus/{pci,usb}/devices/*/power/control ; do echo -n auto >$x ; done
+      '';
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = "yes";
+      };
+    };
+  };
+}
