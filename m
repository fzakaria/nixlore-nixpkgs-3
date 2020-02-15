From: "Marcus Engvall" <marcus.engvall@engvall.company>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nanod: init at 20.0
Date: Sat, 15 Feb 2020 03:42:42 +0000
Message-ID: <80161.patch.b34ba2f33abd@nixpkgs.nixlore.dev>
In-Reply-To: <80161@nixpkgs.nixlore.dev>
References: <80161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80161/commits/b34ba2f33abd65ed9ed4f4260b92203455bd33bf
X-GitHub-Login: qasaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change extends the nanod package with a NixOS module to run the
daemon as a systemd service.
---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/networking/nanod.nix | 106 ++++++++++++++++++++
 2 files changed, 107 insertions(+)
 create mode 100644 nixos/modules/services/networking/nanod.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 402f222f4e92..b350dd468dc9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -650,6 +650,7 @@
   ./services/networking/mtprotoproxy.nix
   ./services/networking/murmur.nix
   ./services/networking/mxisd.nix
+  ./services/networking/nanod.nix
   ./services/networking/namecoind.nix
   ./services/networking/nat.nix
   ./services/networking/ndppd.nix
diff --git a/nixos/modules/services/networking/nanod.nix b/nixos/modules/services/networking/nanod.nix
new file mode 100644
index 000000000000..4229b7b5be64
--- /dev/null
+++ b/nixos/modules/services/networking/nanod.nix
@@ -0,0 +1,106 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let cfg = config.services.nanod;
+
+in {
+
+  options.services.nanod = {
+
+    enable = mkEnableOption "nanod";
+
+    dataDir = mkOption {
+      type = types.path;
+      default = "/var/lib/nano";
+      description =
+        "The data directory where nanod will store its state, including the block-lattice";
+    };
+
+    nodeConfig = mkOption {
+      type = types.path;
+      description =
+        "The path to the config-node.toml file. Setting this option will overwrite any other configuration setting";
+      default = pkgs.runCommand "config-node.toml" {
+        json = builtins.toJSON cfg.nodeConfigOptions;
+        passAsFile = [ "json" ];
+      } ''
+        ${pkgs.remarshal}/bin/json2toml < $jsonPath > $out
+      '';
+      defaultText =
+        "Generates a TOML configuration from services.nanod.nodeConfigOptions";
+    };
+
+    nodeConfigOptions = mkOption {
+      type = types.attrs;
+      description =
+        "Configuration options for the nano node daemon. See: https://docs.nano.org/running-a-node/configuration/";
+      example = {
+        node = { enable-voting = true; };
+        websocket = {
+          address = "::1";
+          enable = true;
+          port = 7078;
+        };
+      };
+    };
+
+    rpcConfig = mkOption {
+      type = types.path;
+      description =
+        "The path to the config-rpc.toml file. Setting this option will overwrite any other configuration setting";
+      default = pkgs.runCommand "config-rpc.toml" {
+        json = builtins.toJSON cfg.rpcConfigOptions;
+        passAsFile = [ "json" ];
+      } ''
+        ${pkgs.remarshal}/bin/json2toml < $jsonPath > $out
+      '';
+      defaultText =
+        "Generates a TOML configuration from services.nanod.rpcConfigOptions";
+    };
+
+    rpcConfigOptions = mkOption {
+      type = types.attrs;
+      description =
+        "Configuration options for the nano node RPC interface. See: https://docs.nano.org/running-a-node/configuration/";
+      example = {
+        enable-control = true;
+        address = "::1";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.users.nanod = {
+      name = "nanod";
+      group = "nanod";
+      uid = config.ids.uids.nanod;
+      description = "nanod daemon user";
+    };
+    users.groups.nanod.gid = config.ids.gids.nanod;
+
+    systemd.services.nanod = {
+      description = "NANO node daemon";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      preStart = ''
+        cp ${nodeConfig} ${cfg.dataDir}/config-node.toml
+        cp ${rpcConfig} ${cfg.dataDir}/config-rpc.toml
+      '';
+
+      serviceConfig = {
+        User = "nanod";
+        Group = "nanod";
+        ExecStart = "${pkgs.nanod}/bin/nanod --data_path ${cfg.dataDir}";
+        ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
+        Restart = "on-failure";
+
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProtectSystem = "full";
+        NoNewPrivileges = true;
+      };
+    };
+  };
+}
