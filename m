From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/minkipc: init
Date: Mon, 14 Dec 2026 19:56:42 +0000
Message-ID: <602453.patch.0e5acae61e9e@nixpkgs.nixlore.dev>
In-Reply-To: <602453@nixpkgs.nixlore.dev>
References: <602453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602453/commits/0e5acae61e9e54340aa425dd5e362e3f9f8d660c
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214195642.l8tZuQRb2EEdx67TjoG8OKoFd4rqiL2KiSO8pE0faIQ@z>

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/hardware/minkipc.nix   | 109 ++++++++++++++++++
 3 files changed, 112 insertions(+)
 create mode 100644 nixos/modules/services/hardware/minkipc.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f32619527df7..0db5c5a0c558 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -18,6 +18,8 @@
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
+- [MinkIPC](https://github.com/qualcomm/minkipc), userspace support for Qualcomm Trusted Execution Environments. Available as [services.minkipc](#opt-services.minkipc.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 149e80a60f7a..0b4ad4042959 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -738,6 +738,7 @@
   ./services/hardware/libinput.nix
   ./services/hardware/lirc.nix
   ./services/hardware/logiops.nix
+  ./services/hardware/minkipc.nix
   ./services/hardware/monado.nix
   ./services/hardware/nvidia-container-toolkit
   ./services/hardware/nvidia-optimus.nix
diff --git a/nixos/modules/services/hardware/minkipc.nix b/nixos/modules/services/hardware/minkipc.nix
new file mode 100644
index 000000000000..1e698ca916fa
--- /dev/null
+++ b/nixos/modules/services/hardware/minkipc.nix
@@ -0,0 +1,109 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    getExe'
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    types
+    ;
+
+  cfg = config.services.minkipc;
+in
+{
+  meta.maintainers = [ lib.maintainers.dmfrpro ];
+
+  options.services.minkipc = {
+    enable = mkEnableOption "MinkIPC userspace support for Qualcomm QTEE";
+
+    package = mkPackageOption pkgs "minkipc" { };
+
+    clientPackage = mkPackageOption pkgs "qcomtee" {
+      extraDescription = "Installed alongside MinkIPC to provide QTEE client libraries and diagnostics.";
+    };
+
+    extraPackages = mkOption {
+      type = types.listOf types.package;
+      default = [ ];
+      description = "Additional client or diagnostic packages to install.";
+    };
+
+    trustedApplicationPackages = mkOption {
+      type = types.listOf types.package;
+      default = [ ];
+      description = ''
+        Packages providing trusted applications below `lib/qtee-tas`, grouped
+        into directories matching device-tree compatible strings.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    boot.kernelModules = [ "qcomtee" ];
+
+    users.groups.qcomtee = { };
+
+    environment = {
+      systemPackages = [
+        cfg.package
+        cfg.clientPackage
+      ]
+      ++ cfg.extraPackages
+      ++ cfg.trustedApplicationPackages;
+      pathsToLink = lib.optional (cfg.trustedApplicationPackages != [ ]) "/lib/qtee-tas";
+    };
+
+    services.udev.packages = [ cfg.package ];
+
+    systemd.services = {
+      sfsconfig = {
+        description = "QTEE secure filesystem configuration";
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          ExecStart = "${cfg.package}/libexec/sfs_config";
+        };
+      };
+
+      qteesupplicant = {
+        description = "Qualcomm QTEE userspace supplicant";
+        wantedBy = [ "multi-user.target" ];
+        bindsTo = [ "dev-tee0.device" ];
+        after = [
+          "dev-tee0.device"
+          "sfsconfig.service"
+        ];
+        serviceConfig = {
+          Type = "exec";
+          User = "root";
+          Group = "qcomtee";
+          ExecStart = getExe' cfg.package "qtee_supplicant";
+          Restart = "always";
+          AmbientCapabilities = "CAP_SYS_RAWIO";
+          CapabilityBoundingSet = "CAP_SYS_RAWIO";
+          NoNewPrivileges = true;
+          ProtectSystem = "strict";
+          ReadWritePaths = [
+            "/var/lib/tee"
+            "/var/lib/qtee_supplicant"
+          ];
+        };
+      };
+    };
+
+    systemd.tmpfiles.rules = [
+      "d /var/lib/tee 0755 root root -"
+      "d /var/lib/tee/qtee_supplicant 0755 root qcomtee -"
+      "d /var/lib/qtee_supplicant 0755 root root -"
+      "d /var/lib/qtee_supplicant/vendor 0755 root root -"
+      "d /var/lib/qtee_supplicant/vendor/tzstorage 0755 root qcomtee -"
+    ];
+  };
+}
