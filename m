From: "Marko Muller" <mx2uller@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hd-idle: init module
Date: Tue, 29 Dec 2026 19:41:22 +0000
Message-ID: <609079.patch.8b6d6717c10d@nixpkgs.nixlore.dev>
In-Reply-To: <609079@nixpkgs.nixlore.dev>
References: <609079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609079/commits/8b6d6717c10de2d10392253a11b737a0940ccd0a
X-GitHub-Login: Mx2uller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/hardware/hd-idle.nix | 216 ++++++++++++++++++++
 2 files changed, 217 insertions(+)
 create mode 100644 nixos/modules/services/hardware/hd-idle.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 27a7e6fa98b7..0f0387ec38ed 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -725,6 +725,7 @@
   ./services/hardware/g810-led.nix
   ./services/hardware/handheld-daemon.nix
   ./services/hardware/hddfancontrol.nix
+  ./services/hardware/hd-idle.nix
   ./services/hardware/illum.nix
   ./services/hardware/inputplumber.nix
   ./services/hardware/intel-lpmd.nix
diff --git a/nixos/modules/services/hardware/hd-idle.nix b/nixos/modules/services/hardware/hd-idle.nix
new file mode 100644
index 000000000000..454540cfeac4
--- /dev/null
+++ b/nixos/modules/services/hardware/hd-idle.nix
@@ -0,0 +1,216 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+
+  cfg = config.services.hd-idle;
+
+  globalArgs =
+    (lib.optionals (cfg.idleTime != null) [
+      "-i"
+      (toString cfg.idleTime)
+    ])
+    ++ (lib.optionals (cfg.commandType != null) [
+      "-c"
+      cfg.commandType
+    ])
+    ++ (lib.optionals (cfg.powerCondition != null) [
+      "-p"
+      (toString cfg.powerCondition)
+    ])
+    ++ (lib.optionals (cfg.symlinkPolicy != null) [
+      "-s"
+      (toString cfg.symlinkPolicy)
+    ])
+    ++ lib.optional cfg.ignoreSpinDownDetection "-I";
+
+  deviceArgs = lib.concatMap (
+    name:
+    let
+      device = cfg.devices.${name};
+    in
+    [
+      "-a"
+      name
+    ]
+    ++ lib.optionals (device.idleTime != null) [
+      "-i"
+      (toString device.idleTime)
+    ]
+    ++ lib.optionals (device.commandType != null) [
+      "-c"
+      device.commandType
+    ]
+    ++ lib.optionals (device.powerCondition != null) [
+      "-p"
+      (toString device.powerCondition)
+    ]
+  ) (lib.attrNames cfg.devices);
+
+  args = globalArgs ++ deviceArgs;
+
+in
+{
+
+  options.services.hd-idle = {
+    enable = lib.mkEnableOption "hd-idle service";
+
+    idleTime = lib.mkOption {
+      type = lib.types.nullOr lib.types.ints.unsigned;
+      default = null;
+      example = 600;
+      description = ''
+        Default idle time in seconds for all disks.
+        Setting this value to `0` will never spin down the disks.
+      '';
+    };
+
+    commandType = lib.mkOption {
+      type = lib.types.nullOr (
+        lib.types.enum [
+          "scsi"
+          "ata"
+        ]
+      );
+      default = null;
+      example = "scsi";
+      description = "Default API call to stop the device.";
+    };
+
+    powerCondition = lib.mkOption {
+      type = lib.types.nullOr (lib.types.ints.between 0 15);
+      default = null;
+      example = 0;
+      description = "Default power condition to send with the issued SCSI START STOP UNIT command.";
+    };
+
+    symlinkPolicy = lib.mkOption {
+      type = lib.types.nullOr (
+        lib.types.enum [
+          0
+          1
+        ]
+      );
+      default = null;
+      example = 0;
+      description = "Policy to resolve symlinks for devices.";
+    };
+
+    ignoreSpinDownDetection = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Trigger the spin-down command even if hd-idle considers a disk to be
+        spun down already.
+      '';
+    };
+
+    devices = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.submodule (
+          { ... }:
+          {
+            options = {
+              idleTime = lib.mkOption {
+                type = lib.types.nullOr lib.types.ints.unsigned;
+                default = null;
+                example = 300;
+                description = ''
+                  Idle time in seconds for this device.
+                '';
+              };
+
+              commandType = lib.mkOption {
+                type = lib.types.nullOr (
+                  lib.types.enum [
+                    "scsi"
+                    "ata"
+                  ]
+                );
+                default = null;
+                example = "ata";
+                description = "API call to stop this device.";
+              };
+
+              powerCondition = lib.mkOption {
+                type = lib.types.nullOr (lib.types.ints.between 0 15);
+                default = null;
+                example = 2;
+                description = "Power condition for this device.";
+              };
+            };
+          }
+        )
+      );
+      default = { };
+      example = lib.literalExpression ''
+        {
+          "sdb" = {
+            idleTime = 300;
+            commandType = "ata";
+          };
+          "/dev/disk/by-id/wwn-0x5000c500a3d1d419" = {
+            idleTime = 1200;
+          };
+        }
+      '';
+      description = "Per-device settings.";
+    };
+
+    package = lib.mkPackageOption pkgs "hd-idle" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    assertions = [
+      {
+        assertion = lib.all (name: name != "") (lib.attrNames cfg.devices);
+        message = "hd-idle: device attribute names must not be empty";
+      }
+    ];
+
+    systemd.services.hd-idle = {
+      description = "hd-idle disk spin-down daemon";
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} ${lib.escapeShellArgs args}";
+        Restart = "on-failure";
+        RestartSec = "5s";
+
+        # Hardening
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        UMask = "0077";
+        RestrictSUIDSGID = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        ProtectClock = true;
+        ProtectHostname = true;
+        PrivateNetwork = true;
+        RestrictAddressFamilies = "none";
+        IPAddressDeny = "any";
+        ProtectProc = "invisible";
+        RestrictNamespaces = true;
+        MemoryDenyWriteExecute = true;
+        LockPersonality = true;
+        RestrictRealtime = true;
+        NoNewPrivileges = true;
+        SystemCallFilter = [ "@system-service" ];
+        SystemCallArchitectures = "native";
+        DevicePolicy = "closed";
+        DeviceAllow = [ "block-sd rw" ];
+        CapabilityBoundingSet = "";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ mx2uller ];
+}
