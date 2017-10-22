From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-ethereum service: init
Date: Sun, 22 Oct 2017 05:12:56 +0000
Message-ID: <30675.patch.4251b6e44338@nixpkgs.nixlore.dev>
In-Reply-To: <30675@nixpkgs.nixlore.dev>
References: <30675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30675/commits/4251b6e44338b9d92c9dfb82d24e1ad92acea2b7
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix           |   2 +
 nixos/modules/module-list.nix        |   1 +
 nixos/modules/services/misc/geth.nix | 156 +++++++++++++++++++++++++++
 3 files changed, 159 insertions(+)
 create mode 100644 nixos/modules/services/misc/geth.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 7d9d9984cf28..079052c05f0e 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -299,6 +299,7 @@
       kanboard = 281;
       pykms = 282;
       kodi = 283;
+      geth = 284;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -567,6 +568,7 @@
       kanboard = 281;
       pykms = 282;
       kodi = 283;
+      geth = 284;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6f00a97dd3ff..18e53834ded4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -297,6 +297,7 @@
   ./services/misc/fstrim.nix
   ./services/misc/gammu-smsd.nix
   ./services/misc/geoip-updater.nix
+  ./services/misc/geth.nix
   ./services/misc/gitea.nix
   #./services/misc/gitit.nix
   ./services/misc/gitlab.nix
diff --git a/nixos/modules/services/misc/geth.nix b/nixos/modules/services/misc/geth.nix
new file mode 100644
index 000000000000..f5bc6816a237
--- /dev/null
+++ b/nixos/modules/services/misc/geth.nix
@@ -0,0 +1,156 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.geth;
+
+  homeDir = "/var/lib/geth/";
+
+  httpRpcModules = ''[${lib.strings.concatStringsSep ", " (map(mod: "\"${mod}\"") cfg.httpRpcModules)}]'';
+
+  gethConf = pkgs.writeText "geth.toml" ''
+    [Eth]
+    ${optionalString (cfg.syncMode != null) "SyncMode = \"${cfg.syncmode}\""}
+    ${optionalString (cfg.minerThreads != null) "MinerThreads = ${cfg.minerThreads}"}
+    ${optionalString (cfg.etherbase != null) "EtherBase = ${cfg.etherbase}"}
+
+    [Node]
+    ${optionalString (!cfg.enableUSB) "NoUSB = true"}
+    ${optionalString (cfg.httpRpcAddr != null) "HTTPHost = \"${cfg.httpRpcaddr}\""}
+    ${optionalString (cfg.httpRpcPort != null) "HTTPPort = ${cfg.httpRpcPort}"}
+    ${optionalString (lib.lists.length cfg.httpRpcModules > 0) "HTTPModules = ${httpRpcModules}"}
+  '';
+
+in {
+
+  options.services.geth = {
+
+    enable = mkOption {
+      description = "Enable the go-ethereum service.";
+      type = types.bool;
+      default = false;
+    };
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.go-ethereum;
+      defaultText = "pkgs.go-ethereum";
+      description = "go-ethereum derivation to use.";
+    };
+
+    user = mkOption {
+     default = "geth";
+     description = "User account under which geth runs.";
+    };
+
+    # Base geth options
+
+    enableUSB = mkOption {
+      description = "Enable hardware wallet support.";
+      type = types.bool;
+      default = false;
+    };
+
+    syncMode = mkOption {
+      description = "Blockchain sync mode.";
+      type = types.nullOr types.str;
+      default = null;
+    };
+
+    # Mining options
+
+    enableMining = mkOption {
+      description = "Enable mining.";
+      type = types.bool;
+      default = false;
+    };
+
+    minerThreads = mkOption {
+      description = "Number of CPU threads to use for mining.";
+      type = types.nullOr types.int;
+      default = null;
+    };
+
+    etherbase = mkOption {
+      description = "Public address for block mining rewards.";
+      type = types.nullOr types.str;
+      default = null;
+    };
+
+    # HTTP RPC options
+
+    httpRpcEnable = mkOption {
+      description = "Enable the HTTP-RPC server.";
+      type = types.bool;
+      default = false;
+    };
+
+    httpRpcAddr = mkOption {
+      description = "HTTP-RPC server listening interface.";
+      type = types.types.nullOr types.str;
+      default = null;
+    };
+
+    httpRpcPort = mkOption {
+      description = "HTTP-RPC server listening port.";
+      type = types.types.nullOr types.int;
+      default = null;
+    };
+
+    httpRpcModules = mkOption {
+      description = "API's offered over the HTTP-RPC interface.";
+      type = types.listOf types.str;
+      default = [];
+      example = [ "eth" "net" "web3" "personal" "clique" ];
+    };
+
+    # Extras
+
+    extraOptions = mkOption {
+      description = "Extra command line options for geth.";
+      type = types.nullOr types.str;
+      default = null;
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    users = mkIf (cfg.user == "geth") {
+      extraUsers.geth = {
+        uid = config.ids.uids.geth;
+        home = homeDir;
+        createHome = true;
+        group = "geth";
+      };
+
+      extraGroups.geth = {
+        gid = config.ids.uids.geth;
+      };
+    };
+
+    systemd.services.geth = {
+      description = "Go ethereum daemon";
+
+      after = [ "network.target" "local-fs.target" "remote-fs.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = ''${pkgs.go-ethereum}/bin/geth --config ${gethConf} \
+          ${optionalString cfg.enableMining "--mine"} \
+          ${optionalString cfg.httpRpcEnable "--rpc"} \
+          ${optionalString (cfg.extraOptions != null) "${cfg.extraOptions}"}
+        '';
+        User = cfg.user;
+        RestartSec = "30s";
+        Restart = "always";
+        StartLimitInterval = "1m";
+        PrivateTmp = true;
+        PrivateDevices = !cfg.enableUSB;
+        ProtectHome = true;
+      };
+    };
+
+  };
+}
