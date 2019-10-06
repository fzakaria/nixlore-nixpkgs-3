From: "Andy Chun @noneucat" <andy@lolc.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/leap-motion: add module
Date: Sun, 06 Oct 2019 11:31:28 +0000
Message-ID: <70522.patch.4eb5df74949d@nixpkgs.nixlore.dev>
In-Reply-To: <70522@nixpkgs.nixlore.dev>
References: <70522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70522/commits/4eb5df74949d2d1bef03a5b3ad41e03b259d31ce
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/leap-motion.nix | 30 ++++++++++++++++++++++++++
 nixos/modules/module-list.nix          |  1 +
 2 files changed, 31 insertions(+)
 create mode 100644 nixos/modules/hardware/leap-motion.nix

diff --git a/nixos/modules/hardware/leap-motion.nix b/nixos/modules/hardware/leap-motion.nix
new file mode 100644
index 000000000000..e91c4a8b9d69
--- /dev/null
+++ b/nixos/modules/hardware/leap-motion.nix
@@ -0,0 +1,30 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.hardware.leap-motion;
+in {
+  options.hardware.leap-motion = {
+    enable = mkEnableOption "Core software for the Leap Motion as well as udev rules for the device";
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.leap-motion ];
+    services.udev.packages = [ pkgs.leap-motion ];
+
+    systemd.services.leapd = {
+      description = "Leap Motion Daemon";
+      after = [ "systemd-udev-settle.service" ];
+      wantedBy = [ "default.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        Restart = "always";
+        ExecStart = "${pkgs.leap-motion}/bin/leapd";
+        KillSignal = "SIGKILL";
+      };
+    };
+  };
+}
+
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fb6bc8e1efe6..303d944d3bfd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -51,6 +51,7 @@
   ./hardware/device-tree.nix
   ./hardware/sensor/iio.nix
   ./hardware/ksm.nix
+  ./hardware/leap-motion.nix
   ./hardware/ledger.nix
   ./hardware/logitech.nix
   ./hardware/mcelog.nix
