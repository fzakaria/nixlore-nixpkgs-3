From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] usbmuxd service: init
Date: Tue, 17 Oct 2017 18:02:08 +0000
Message-ID: <30518.patch.f3df7da4f93d@nixpkgs.nixlore.dev>
In-Reply-To: <30518@nixpkgs.nixlore.dev>
References: <30518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30518/commits/f3df7da4f93d56f579eb5826cf518d515a80840a
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/services/hardware/usbmuxd.nix | 25 +++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 nixos/modules/services/hardware/usbmuxd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a8cb957ffe21..16af3200a4be 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -237,6 +237,7 @@
   ./services/hardware/udev.nix
   ./services/hardware/udisks2.nix
   ./services/hardware/upower.nix
+  ./services/hardware/usbmuxd.nix
   ./services/hardware/thermald.nix
   ./services/logging/SystemdJournal2Gelf.nix
   ./services/logging/awstats.nix
diff --git a/nixos/modules/services/hardware/usbmuxd.nix b/nixos/modules/services/hardware/usbmuxd.nix
new file mode 100644
index 000000000000..4d7320953f07
--- /dev/null
+++ b/nixos/modules/services/hardware/usbmuxd.nix
@@ -0,0 +1,25 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+{
+  options.services.usbmuxd.enable = mkOption {
+    type = types.bool;
+    default = false;
+    description = ''
+      Enable the usbmuxd ("USB multiplexing daemon") service. This daemon is in
+      charge of multiplexing connections over USB to an iOS device. This is
+      needed for transferring data from and to iOS devices (see ifuse). Also
+      this may enable plug-n-play tethering for iPhones.
+    '';
+  };
+
+  config = mkIf config.services.usbmuxd.enable {
+    systemd.services.usbmuxd = {
+      description = "usbmuxd";
+      wantedBy = [ "multi-user.target" ];
+      unitConfig.Documentation = "man:usbmuxd(8)";
+      serviceConfig.ExecStart = "${pkgs.usbmuxd}/bin/usbmuxd -f";
+    };
+  };
+}
