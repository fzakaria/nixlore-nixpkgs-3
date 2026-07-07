From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hardware: add antec case temperature sensor support
Date: Tue, 07 Jul 2026 06:02:46 +0000
Message-ID: <539162.patch.948027944fee@nixpkgs.nixlore.dev>
In-Reply-To: <539162@nixpkgs.nixlore.dev>
References: <539162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539162/commits/948027944fee9bf3519caafa500534b1d2c0000a
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 .../hardware/antec-flux-pro-display.nix       | 78 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 3 files changed, 81 insertions(+)
 create mode 100644 nixos/modules/hardware/antec-flux-pro-display.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d4db3c192897..b25c4dc6d24e 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -113,6 +113,8 @@
 
 - [tap](https://github.com/bluesky-social/indigo/tree/main/cmd/tap), an ATProtocol firehose synchronisation utility. Available as [services.tap](#opt-services.tap.enable).
 
+- [antec-flux-pro-display](https://github.com/Reikooters/antec-flux-pro-display) a service to enable support for the Antec Flux Pro Case temperature display. Available as [hardware.antec-flux-pro-display.enable](#opt-hardware.antec-flux-pro-display.enable)
+
 - [Nezha](https://github.com/nezhahq/nezha), a self-hosted, lightweight server and website monitoring and O&M tool. Available as [services.nezha](#opt-services.nezha.enable).
 
 - [LibreQoS](https://libreqos.io/), a traffic shaping and quality-of-experience management platform for ISPs. Available as [services.libreqos](#opt-services.libreqos.enable).
diff --git a/nixos/modules/hardware/antec-flux-pro-display.nix b/nixos/modules/hardware/antec-flux-pro-display.nix
new file mode 100644
index 000000000000..2182ee332cc9
--- /dev/null
+++ b/nixos/modules/hardware/antec-flux-pro-display.nix
@@ -0,0 +1,78 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib.modules) mkIf;
+  inherit (lib.meta) getExe;
+  inherit (lib.types) int str submodule;
+  inherit (lib.options) mkEnableOption mkOption mkPackageOption;
+  toConf = lib.generators.toKeyValue { };
+
+  cfg = config.hardware.antec-flux-pro-display;
+in
+{
+  meta.maintainers = [ lib.maintainers.kruziikrel13 ];
+
+  options.hardware.antec-flux-pro-display = {
+    enable = mkEnableOption "support for Antec Flux Pro GPU and CPU Temperature Sensor.";
+    package = mkPackageOption pkgs "antec-flux-pro-display" {};
+    settings = mkOption {
+      description = "Settings written to /etc/antec-flux-pro-display/config.conf";
+      type = submodule {
+        options = {
+          cpu_device = mkOption {
+            type = str;
+            description = "CPU temperature device name.";
+            example = "k10temp";
+          };
+          cpu_temp_type = mkOption {
+            type = str;
+            description = "CPU temperature sensor label.";
+            example = "tctl";
+          };
+          gpu_device = mkOption {
+            type = str;
+            description = "GPU temperature device name.";
+            example = "amdgpu";
+          };
+          gpu_temp_type = mkOption {
+            type = str;
+            description = "GPU temperature sensor label.";
+            example = "edge";
+          };
+          update_interval = mkOption {
+            type = int;
+            description = "Update interval in milliseconds.";
+            default = 1000;
+          };
+        };
+      };
+      default = { };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.udev.packages = [ cfg.package ];
+    environment.etc."antec-flux-pro-display/config.conf".text = toConf cfg.settings;
+
+    systemd.services.antec-flux-pro-display = {
+      description = "Antec Flux Pro Display Service";
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = getExe cfg.package;
+        Restart = "always";
+        RestartSec = 5;
+        ProtectSystem = "strict";
+        ProtectHome = "true";
+        PrivateTmp = "true";
+        NoNewPrivileges = "true";
+      };
+      restartTriggers = [ config.environment.etc."antec-flux-pro-display/config.conf".source ];
+      wantedBy = [ "multi-user.target" ];
+      after = [ "systemd-udevd.service" ];
+    };
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9aa75d68218f..fd5c2568b4a3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -51,6 +51,7 @@
   ./config/xdg/terminal-exec.nix
   ./config/zram.nix
   ./hardware/acpilight.nix
+  ./hardware/antec-flux-pro-display.nix
   ./hardware/all-firmware.nix
   ./hardware/all-hardware.nix
   ./hardware/apple-touchbar.nix
