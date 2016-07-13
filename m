From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] bootchart service: init
Date: Wed, 13 Jul 2016 18:49:00 +0000
Message-ID: <16930.patch.fd0d04262495@nixpkgs.nixlore.dev>
In-Reply-To: <16930@nixpkgs.nixlore.dev>
References: <16930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16930/commits/fd0d04262495a2e7bb1b8ef9909973cb1aa8eb78
X-GitHub-Login: akavel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix           |  1 +
 nixos/modules/system/boot/bootchart.nix | 46 +++++++++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 nixos/modules/system/boot/bootchart.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index be72c0ef29c0..8c35e5f198cf 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -503,6 +503,7 @@
   ./services/x11/xserver.nix
   ./system/activation/activation-script.nix
   ./system/activation/top-level.nix
+  ./system/boot/bootchart.nix
   ./system/boot/coredump.nix
   ./system/boot/emergency-mode.nix
   ./system/boot/initrd-network.nix
diff --git a/nixos/modules/system/boot/bootchart.nix b/nixos/modules/system/boot/bootchart.nix
new file mode 100644
index 000000000000..2b28ed915793
--- /dev/null
+++ b/nixos/modules/system/boot/bootchart.nix
@@ -0,0 +1,46 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.boot.bootchart;
+
+in
+
+{
+
+  options = {
+
+    boot.bootchart.enable = mkEnableOption "systemd-bootchart, boot performance analysis tool";
+
+    boot.bootchart.extraConfig = mkOption {
+      default = "";
+      type = types.lines;
+      example = "Samples=500";
+      description = ''
+        Extra config options for systemd-bootchart. See man bootchart.conf
+        for available options.
+      '';
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.packages = [ pkgs.systemd-bootchart ];
+
+    boot.kernelParams = [ "init2=${pkgs.systemd-bootchart}/lib/systemd/systemd-bootchart" ];
+
+    systemd.services.systemd-bootchart.wantedBy = [ "sysinit.target" ];
+
+    environment.etc."systemd/bootchart.conf".text = ''
+      [Bootchart]
+      ${cfg.extraConfig}
+    '';
+
+    system.requiredKernelConfig = [ config.lib.kernelConfig.isYes "SCHEDSTATS" ];
+
+  };
+
+}
