From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] swapspace: add nixos module
Date: Mon, 18 May 2020 21:47:03 +0000
Message-ID: <88093.patch.bf1559350d8e@nixpkgs.nixlore.dev>
In-Reply-To: <88093@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093/commits/bf1559350d8ec2c5a3c8613397eae0839113222c
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/services/system/swapspace.nix | 92 +++++++++++++++++++++
 2 files changed, 93 insertions(+)
 create mode 100644 nixos/modules/services/system/swapspace.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fdf93f2e17c5..f414088f57d6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -977,6 +977,7 @@
   ./services/system/nscd.nix
   ./services/system/saslauthd.nix
   ./services/system/self-deploy.nix
+  ./services/system/swapspace.nix
   ./services/system/uptimed.nix
   ./services/torrent/deluge.nix
   ./services/torrent/flexget.nix
diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
new file mode 100644
index 000000000000..d3a10641c75c
--- /dev/null
+++ b/nixos/modules/services/system/swapspace.nix
@@ -0,0 +1,92 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let cfg = config.services.swapspace;
+in {
+  ###### interface
+
+  options = {
+
+    services.swapspace = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to create swapfiles dynamically using the SwapSpace manager.
+          Files will be added and removed based on current memory usage.
+        '';
+      };
+
+      path = mkOption {
+        type = types.path;
+        default = "/var/lib/swap";
+        description = ''
+          Location of the swap files. This directory will be restrticted to root.
+        '';
+      };
+
+      cooldown = mkOption {
+        type = types.nullOr types.int;
+        default = null;
+        description = ''
+          Cooldown period between changes.
+          SwapSpace will wait at least this many seconds before an action,
+          like removing a swapfile after adding one.
+        '';
+      };
+
+      minSwapSize = mkOption {
+        type = types.nullOr types.int;
+        default = null;
+        description = ''
+          Minimum size of a swapfile.
+        '';
+      };
+
+      maxSwapSize = mkOption {
+        type = types.nullOr types.int;
+        default = null;
+        description = ''
+          Maximum size of a swapfile.
+        '';
+      };
+
+      extraArgs = mkOption {
+        type = types.str;
+        default = "";
+        description = ''
+          Any extra arguments to pass to SwapSpace.
+        '';
+        example = "-P -v -u 5";
+      };
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+    systemd.services.swapspace = with pkgs; {
+      description = "SwapSpace Daemon";
+      preStart = ''
+        mkdir -p "${cfg.path}"
+        chmod 700 "${cfg.path}"
+      '';
+      serviceConfig = {
+        Type = "simple";
+        ExecStart =
+          ''${pkgs.swapspace}/sbin/swapspace --swappath="${cfg.path}"''
+          + optionalString (cfg.cooldown != null)
+          " --cooldown=${toString cfg.cooldown}"
+          + optionalString (cfg.minSwapSize != null)
+          " --min_swapsize=${toString cfg.minSwapSize}"
+          + optionalString (cfg.maxSwapSize != null)
+          " --max_swapsize=${toString cfg.maxSwapSize}" + " ${cfg.extraArgs}";
+        Restart = "always";
+        RestartSec = 30;
+      };
+      after = [ "local-fs.target" "systemd-udev-settle.service" ];
+      wantedBy = [ "multi-user.target" ];
+    };
+  };
+}
