From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] electrum-server service: init
Date: Thu, 24 Nov 2016 12:38:47 +0000
Message-ID: <20688.patch.91e65408007c@nixpkgs.nixlore.dev>
In-Reply-To: <20688@nixpkgs.nixlore.dev>
References: <20688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20688/commits/91e65408007cfab826c3e191d33e4f7a1ea4f746
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/misc/electrum-server.nix | 172 ++++++++++++++++++
 3 files changed, 175 insertions(+)
 create mode 100644 nixos/modules/services/misc/electrum-server.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index f5276f93d41b..ec03009ad694 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -282,6 +282,7 @@
       stanchion = 262;
       riak-cs = 263;
       bitcoind = 264;
+      electrum-server = 265;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -534,6 +535,7 @@
       stanchion = 262;
       riak-cs = 263;
       #bitcoind = 264; # unused
+      #electrum-server = 265; # unused
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cbe041c70d6f..b08bcc494576 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -246,6 +246,7 @@
   ./services/misc/emby.nix
   ./services/misc/errbot.nix
   ./services/misc/etcd.nix
+  ./services/misc/electrum-server.nix
   ./services/misc/felix.nix
   ./services/misc/folding-at-home.nix
   ./services/misc/gammu-smsd.nix
diff --git a/nixos/modules/services/misc/electrum-server.nix b/nixos/modules/services/misc/electrum-server.nix
new file mode 100644
index 000000000000..b6803ba96520
--- /dev/null
+++ b/nixos/modules/services/misc/electrum-server.nix
@@ -0,0 +1,172 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.electrum-server;
+
+  configFile = pkgs.writeText "electrum.conf" ''
+    [server]
+    # hostname. set it to a FQDN in order to be reached from outside
+    host = ${cfg.hostname}
+    # paths
+    # logfile = /var/log/electrum.log
+    # ports
+    electrum_rpc_port = ${toString cfg.rpcPort}
+    stratum_tcp_port = ${toString cfg.stratumPort}
+    # SSL
+    ${optionalString (cfg.sslCert != null) "ssl_certfile = ${cfg.sslCert}"}
+    ${optionalString (cfg.sslKey != null) "ssl_keyfile = ${cfg.sslKey}"}
+    ${optionalString (cfg.stratumSSLPort != null) "stratum_tcp_ssl_port = ${toString cfg.stratumSSLPort}"}
+
+    [leveldb]
+    # path to your database
+    path = ${cfg.dataDir}
+    pruning_limit = ${toString cfg.pruningLimit}
+
+    [bitcoind]
+    bitcoind_host = ${cfg.bitcoindHost}
+    bitcoind_port = ${toString cfg.bitcoindPort}
+    bitcoind_user = ${cfg.bitcoindUser}
+    bitcoind_password = ${cfg.bitcoindPassword}
+  '';
+
+in {
+  options = {
+    services.electrum-server = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to enable Electrum server daemon";
+      };
+
+      dataDir = mkOption {
+        type = types.path;
+        default = "/var/lib/electrum-server";
+        description = "Data directory for Electrum server database";
+      };
+
+      hostname = mkOption {
+        type = types.str;
+        default = "localhost";
+        description = "Hostname to bind Electrum server to";
+      };
+
+      rpcPort = mkOption {
+        type = types.int;
+        default = 8000;
+        description = "RPC port for Electrum server";
+      };
+
+      stratumPort = mkOption {
+        type = types.int;
+        default = 50001;
+        description = "Stratum port for Electrum server";
+      };
+
+      stratumSSLPort = mkOption {
+        type = types.nullOr types.int;
+        default = null;
+        example = 50002;
+        description = "SSL Stratum port for Electrum server";
+      };
+
+      sslCert = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "SSL certificate to use.";
+      };
+
+      sslKey = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "SSL key to use.";
+      };
+
+      bitcoindHost = mkOption {
+        type = types.str;
+        default = "localhost";
+        description = "Bitcoin server host to use with Electrum";
+      };
+
+      bitcoindPort = mkOption {
+        type = types.int;
+        default = 8332;
+        description = "Bitcoin server port to use with Electrum";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "electrum-server";
+        description = "User to run Electrum server";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "nogroup";
+        description = "Group to run Electrum server";
+      };
+
+      bitcoindUser = mkOption {
+        type = types.str;
+        default = "guest";
+        description = "Bitcoin server user";
+      };
+
+      bitcoindPassword = mkOption {
+        type = types.str;
+        default = "guest";
+        description = "Bitcoin server password. WARNING: it will be globally accessible in the Nix store!";
+      };
+
+      pruningLimit = mkOption {
+        type = types.int;
+        default = 100;
+        description = "For each address, history will be pruned if it is longer than this limit";
+      };
+
+    };
+  };
+
+  config = mkIf cfg.enable (mkMerge [
+    (mkIf (cfg.sslCert != null || cfg.sslKey != null) {
+      services.electrum-server.stratumSSLPort = mkDefault 50002;
+    })
+
+    { assertions = singleton {
+        assertion = all (x: x == (cfg.stratumSSLPort != null)) [(cfg.sslCert != null) (cfg.sslKey != null)];
+        message = "You should specify both SSL certificate and key for Electrum server";
+      };
+
+      users.extraUsers = mkIf (cfg.user == "electrum-server") {
+        electrum-server = {
+          uid = config.ids.uids.electrum-server;
+          group = cfg.group;
+          home = cfg.dataDir;
+          createHome = true;
+        };
+      };
+
+      systemd.services.electrum-server = {
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+
+        serviceConfig = {
+          User = cfg.user;
+          Group = cfg.group;
+          ExecStart = "${pkgs.electrum-server}/bin/run_electrum_server.py --conf ${configFile}";
+          PermissionsStartOnly = true;
+        };
+
+        preStart = ''
+          if [ ! -d "${cfg.dataDir}" ]; then
+            mkdir -p "${cfg.dataDir}"
+            chown "${cfg.user}:${cfg.group}" "${cfg.dataDir}"
+          fi
+        '';
+      };
+    }
+  ]);
+}
