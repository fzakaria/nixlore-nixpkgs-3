From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bitcoind service: init
Date: Thu, 24 Nov 2016 12:38:46 +0000
Message-ID: <20688.patch.6f16ee77ad6e@nixpkgs.nixlore.dev>
In-Reply-To: <20688@nixpkgs.nixlore.dev>
References: <20688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20688/commits/6f16ee77ad6e1bf1055dc91820bbc2fde2e8912d
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix               |   2 +
 nixos/modules/module-list.nix            |   1 +
 nixos/modules/services/misc/bitcoind.nix | 113 +++++++++++++++++++++++
 3 files changed, 116 insertions(+)
 create mode 100644 nixos/modules/services/misc/bitcoind.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index b61c1f4799ec..f5276f93d41b 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -281,6 +281,7 @@
       ipfs  = 261;
       stanchion = 262;
       riak-cs = 263;
+      bitcoind = 264;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -532,6 +533,7 @@
       ipfs = 261;
       stanchion = 262;
       riak-cs = 263;
+      #bitcoind = 264; # unused
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d82f1fbc54fd..cbe041c70d6f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -231,6 +231,7 @@
   ./services/misc/apache-kafka.nix
   ./services/misc/autofs.nix
   ./services/misc/bepasty.nix
+  ./services/misc/bitcoind.nix
   ./services/misc/canto-daemon.nix
   ./services/misc/calibre-server.nix
   ./services/misc/cfdyndns.nix
diff --git a/nixos/modules/services/misc/bitcoind.nix b/nixos/modules/services/misc/bitcoind.nix
new file mode 100644
index 000000000000..8ceccd9cd176
--- /dev/null
+++ b/nixos/modules/services/misc/bitcoind.nix
@@ -0,0 +1,113 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.bitcoind;
+
+  args = [
+    "-disablewallet"
+    "-server"
+    "-txindex"
+    "-datadir=${cfg.dataDir}"
+    "-port=${toString cfg.port}"
+    "-rpcbind=${cfg.rpcAddress}"
+    "-rpcport=${toString cfg.rpcPort}"
+    "-rpcuser=${cfg.rpcUser}"
+    "-rpcpassword=${cfg.rpcPassword}"
+  ] ++ map (x: "-rpcallowip=${x}") cfg.rpcAllowIp
+    ++ cfg.extraOptions;
+
+in {
+  options = {
+    services.bitcoind = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to enable Bitcoin daemon";
+      };
+
+      dataDir = mkOption {
+        type = types.path;
+        default = "/var/lib/bitcoind";
+        description = "Directory to contain blockchain";
+      };
+
+      port = mkOption {
+        type = types.int;
+        default = 8333;
+        description = "Port for incoming connections";
+      };
+
+      rpcAddress = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        example = "0.0.0.0";
+        description = "Address to which Bitcoin RPC listener is bound";
+      };
+
+      rpcPort = mkOption {
+        type = types.int;
+        default = 8332;
+        description = "Port to which Bitcoin RPC listener is bound";
+      };
+
+      rpcAllowIp = mkOption {
+        type = types.listOf types.str;
+        default = [ "127.0.0.1" ];
+        description = "Allowed source IP addresses to connect to the daemon";
+      };
+
+      rpcUser = mkOption {
+        type = types.str;
+        default = "guest";
+        description = "RPC user for logging in into bitcoind";
+      };
+
+      rpcPassword = mkOption {
+        type = types.str;
+        default = "guest";
+        description = "RPC password for logging in into bitcoind. WARNING: It will be globally accessible in the Nix store!";
+      };
+
+      extraOptions = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        description = "Extra command line options for the Bitcoin daemon";
+      };
+
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    users.extraUsers.bitcoind = {
+      uid = config.ids.uids.bitcoind;
+      group = "nogroup";
+      home = cfg.dataDir;
+      createHome = true;
+    };
+
+    systemd.services.bitcoind = {
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        User = "bitcoind";
+        Group = "nogroup";
+        ExecStart = "${pkgs.altcoins.bitcoind}/bin/bitcoind ${escapeShellArgs args}";
+        PermissionsStartOnly = true;
+      };
+
+      preStart = ''
+        if [ ! -d "${cfg.dataDir}" ]; then
+          mkdir -p "${cfg.dataDir}"
+          chown bitcoind:nogroup "${cfg.dataDir}"
+        fi
+      '';
+    };
+
+  };
+}
