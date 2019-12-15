From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "nixos/powerd: init"
Date: Sun, 15 Dec 2019 19:23:39 +0000
Message-ID: <75706.patch.46670f43f799@nixpkgs.nixlore.dev>
In-Reply-To: <75706@nixpkgs.nixlore.dev>
References: <75706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75706/commits/46670f43f799b99688c34bdb434a66ac92baa49b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit cd74dfd4bb4e0a1dea91dfab469ab24d4aee18dc.
---
 nixos/modules/module-list.nix              |  1 -
 nixos/modules/services/hardware/powerd.nix | 80 ----------------------
 2 files changed, 81 deletions(-)
 delete mode 100644 nixos/modules/services/hardware/powerd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8524a3be86d8..e577ea9ab057 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -338,7 +338,6 @@
   ./services/hardware/nvidia-optimus.nix
   ./services/hardware/pcscd.nix
   ./services/hardware/pommed.nix
-  ./services/hardware/powerd.nix
   ./services/hardware/ratbagd.nix
   ./services/hardware/sane.nix
   ./services/hardware/sane_extra_backends/brscan4.nix
diff --git a/nixos/modules/services/hardware/powerd.nix b/nixos/modules/services/hardware/powerd.nix
deleted file mode 100644
index 80f3d98f6518..000000000000
--- a/nixos/modules/services/hardware/powerd.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.powerd;
-in {
-  options = {
-    services.powerd = {
-      enable = mkEnableOption ''
-        powerd to handle battery power levels
-      '';
-      user = mkOption {
-        type = types.str;
-        default = "root";
-        description = ''
-          User under which powerd works.
-        '';
-      };
-      checkInterval = mkOption {
-        type = types.ints.unsigned;
-        default = 60;
-        description = ''
-          Sets the interval to check the battery level in seconds.
-        '';
-      };
-      warnOnLevel = mkOption {
-        type = types.ints.unsigned;
-        default = 10;
-        description = ''
-          Sets the battery level which will trigger a warn message.
-        '';
-      };
-      warnMessage = mkOption {
-        type = types.str;
-        default = "Battery level at 10%";
-        description = ''
-          Sets the warning message.
-        '';
-      };
-      execOnLevel = mkOption {
-        type = types.ints.unsigned;
-        default = 5;
-        description = ''
-          Sets the battery level which will trigger a command execution.
-        '';
-      };
-      execCommand = mkOption {
-        type = types.str;
-        default = "poweroff";
-        description = ''
-          Sets the exec command.
-        '';
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    systemd.services.powerd = {
-      description = ''
-        powerd - Simple daemon to handle battery power levels
-      '';
-      wantedBy = [ "multi-user.target" ];
-      path = [ pkgs.bash ];
-      script = ''
-          ${pkgs.powerd}/bin/powerd \
-            --check-interval ${toString cfg.checkInterval} \
-            --warn-on-level ${toString cfg.warnOnLevel} \
-            --warn-message "${cfg.warnMessage}" \
-            --exec-on-level ${toString cfg.execOnLevel} \
-            --exec-command "${cfg.execCommand}"
-      '';
-      serviceConfig = {
-        User = cfg.user;
-      };
-    };
-  };
-
-  meta.maintainers = [ maintainers.gnidorah ];
-}
