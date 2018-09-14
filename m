From: "geistesk" <github.jyf300hj@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/walabot: create module
Date: Fri, 14 Sep 2018 16:00:26 +0000
Message-ID: <46654.patch.8ef03373511b@nixpkgs.nixlore.dev>
In-Reply-To: <46654@nixpkgs.nixlore.dev>
References: <46654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46654/commits/8ef03373511ba78273aad01a0cdc591c185f491a
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module creates both the database needed for the SDK packaged as
walabot-sdk in the /var/lib/walabot directory and the udev rules for the
"Walabot Makers" device.
---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/services/hardware/walabot.nix | 46 +++++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 nixos/modules/services/hardware/walabot.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f51a30aec2e9..87a068306c19 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -288,6 +288,7 @@
   ./services/hardware/usbmuxd.nix
   ./services/hardware/thermald.nix
   ./services/hardware/undervolt.nix
+  ./services/hardware/walabot.nix
   ./services/logging/SystemdJournal2Gelf.nix
   ./services/logging/awstats.nix
   ./services/logging/fluentd.nix
diff --git a/nixos/modules/services/hardware/walabot.nix b/nixos/modules/services/hardware/walabot.nix
new file mode 100644
index 000000000000..31c90ff822eb
--- /dev/null
+++ b/nixos/modules/services/hardware/walabot.nix
@@ -0,0 +1,46 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.hardware.walabot;
+in {
+  options = {
+    hardware.walabot = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable hardware support for a "Walabot Makers" device.
+
+          This creates the statefull database needed by the `walabot-api` in
+          `/var/lib/walabot/` and installs the necessary udev rule.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.walabot-hardware = {
+      description = "Installs the Walabot SDK database";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig.Type = "oneshot";
+      script = ''
+        if [ ! -d "/var/lib/walabot" ]; then
+          mkdir -p /var/lib
+          cp -r ${pkgs.walabot-sdk}/var/lib/walabot /var/lib/
+
+          chmod 777 /var/lib/walabot/DB/
+          chmod 666 /var/lib/walabot/DB/*
+        fi
+      '';
+    };
+
+    services.udev.packages = lib.singleton (pkgs.writeTextFile {
+      name = "walabot-udev-rules";
+      destination = "/etc/udev/rules.d/50-walabot.rules";
+      text = ''
+        SUBSYSTEM=="usb", ATTR{idVendor}=="2c9c", ATTR{idProduct}="1000", MODE="0666"
+      '';
+    });
+  };
+}
