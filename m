From: "koenigmaximilian" <github@koenigmaximilian.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Update bitcoin-core-generic.nix
Date: Sun, 02 Apr 2017 21:23:17 +0000
Message-ID: <24576.patch.ccf8b68d2cd0@nixpkgs.nixlore.dev>
In-Reply-To: <24576@nixpkgs.nixlore.dev>
References: <24576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24576/commits/ccf8b68d2cd03d11f2dd43056fa3480b5032350b
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchain/bitcoin-core-generic.nix       | 122 ++++++++++++++++++
 1 file changed, 122 insertions(+)

diff --git a/nixos/modules/services/blockchain/bitcoin-core-generic.nix b/nixos/modules/services/blockchain/bitcoin-core-generic.nix
index e69de29bb2d1..c237f4afb6fb 100644
--- a/nixos/modules/services/blockchain/bitcoin-core-generic.nix
+++ b/nixos/modules/services/blockchain/bitcoin-core-generic.nix
@@ -0,0 +1,122 @@
+{ config, options, pkgs, lib
+, name
+, description
+, defaultUser
+, userDescription
+, defaultGroup
+, groupDescription
+, defaultPackage
+, daemonExec
+, cliExec
+, ... }:
+
+with lib;
+
+let
+
+  stateDir = "/var/lib/${name}";
+  pidFile = "${stateDir}/${name}.pid";
+
+  cu = pkgs.coreutils;
+
+  cfg = config.services.${name};
+  opts = options.services.${name};
+
+  configFile = optionalString (!isNull cfg.extraConfig) (" -conf=${pkgs.writeText "${name}.conf" cfg.extraConfig}");
+
+in
+
+{
+
+  options = {
+
+    services.${name} = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable ${description}";
+      };
+
+      package = mkOption {
+        default = defaultPackage;
+        type = types.package;
+      };
+
+      user = mkOption {
+         default = defaultUser;
+         description = userDescription;
+         type = types.str;
+      };
+
+      group = mkOption {
+         default = defaultGroup;
+         description = groupDescription;
+         type = types.str;
+      };
+
+      dataDir = mkOption {
+        description = "Data directory";
+        type = types.path;
+      };
+
+      extraConfig = mkOption {
+        description = "Additional configuration";
+        type = types.nullOr types.str;
+      };
+
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.services.${name} = {
+
+      inherit description;
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = cfg.dataDir;
+
+        Type = "forking";
+        PIDFile = pidFile;
+
+        ExecStartPre = [
+          "+${cu}/bin/mkdir -p ${stateDir}"
+          "+${cu}/bin/chown -R ${cfg.user}:${cfg.group} ${stateDir}"
+          "+${cu}/bin/chmod -R 700 ${stateDir}"
+        ];
+        ExecStart = "${cfg.package}/bin/${daemonExec} -daemon -pid=${pidFile} -datadir=${cfg.dataDir}${configFile}";
+        ExecStop = "${cfg.package}/bin/${cliExec} -rpcwait -datadir=${cfg.dataDir}${configFile} stop";
+
+        Restart = "always";
+        PrivateTmp = true;
+        TimeoutStopSec = 60;
+      };
+    };
+
+    users = {
+      extraUsers = optionalAttrs (cfg.user == opts.user.default) (singleton {
+        name = opts.user.default;
+        uid = config.ids.uids.${opts.user.default};
+        group = opts.group.default;
+        description = opts.user.description;
+        home = cfg.dataDir;
+        createHome = true;
+      });
+
+      extraGroups = optionalAttrs (cfg.group == opts.group.default) (singleton {
+        name = opts.group.default;
+        gid = config.ids.gids.${opts.group.default};
+      });
+    };
+
+    environment.systemPackages = [ cfg.package ];
+
+  };
+
+}
