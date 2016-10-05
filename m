From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] errbot module: WIP init
Date: Wed, 05 Oct 2016 15:06:04 +0000
Message-ID: <19263.patch.ad77e6484849@nixpkgs.nixlore.dev>
In-Reply-To: <19263@nixpkgs.nixlore.dev>
References: <19263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19263/commits/ad77e6484849cf7bc5e530ac86e5c8e8420497b3
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix          |  1 +
 nixos/modules/services/misc/errbot.nix | 98 ++++++++++++++++++++++++++
 2 files changed, 99 insertions(+)
 create mode 100644 nixos/modules/services/misc/errbot.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f4a39f7b9d69..a9e875503232 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -232,6 +232,7 @@
   ./services/misc/dysnomia.nix
   ./services/misc/disnix.nix
   ./services/misc/emby.nix
+  ./services/misc/errbot.nix
   ./services/misc/etcd.nix
   ./services/misc/felix.nix
   ./services/misc/folding-at-home.nix
diff --git a/nixos/modules/services/misc/errbot.nix b/nixos/modules/services/misc/errbot.nix
new file mode 100644
index 000000000000..8dc3c259ba4a
--- /dev/null
+++ b/nixos/modules/services/misc/errbot.nix
@@ -0,0 +1,98 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+# FIXME multiple instances
+
+let
+  cfg = config.services.errbot;
+  pluginEnv = pkgs.buildEnv {
+    name = "errbot-plugins";
+    paths = cfg.plugins;
+  };
+  configFile = pkgs.writeText "errbot-config.py" ''
+    import logging
+    BACKEND = '${cfg.backend}'
+    BOT_DATA_DIR = '${cfg.dataDir}'
+    BOT_EXTRA_PLUGIN_DIR = '${pluginEnv}'
+
+    BOT_LOG_LEVEL = logging.${cfg.logLevel}
+    BOT_LOG_FILE = False
+
+    BOT_ADMINS = (${concatStringsSep "," (map (name: "'${name}'") cfg.admins)})
+
+    BOT_IDENTITY = ${cfg.identity}
+
+    ${cfg.extraConfig}
+  '';
+in {
+  options = {
+    services.errbot = {
+      enable = mkEnableOption "errbot";
+
+      dataDir = mkOption {
+        type = types.str;
+        default = "/var/lib/errbot/data";
+        description = "Gitlab state directory, logs are stored here.";
+      };
+
+      plugins = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = "Gitlab path for backups.";
+      };
+
+      logLevel = mkOption {
+        type = types.str;
+        default = "DEBUG";
+        description = "Gitlab database hostname.";
+      };
+
+      admins = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        description = "Gitlab database user password.";
+      };
+
+      backend = mkOption {
+        type = types.str;
+        default = "XMPP";
+        description = "Gitlab database name.";
+      };
+
+      identity = mkOption {
+        type = types.str;
+        default = "{}";
+        description = "Gitlab database user.";
+      };
+
+      extraConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = "extraConfig";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.extraUsers.errbot.group = "errbot";
+    users.extraGroups.errbot = {};
+
+    systemd.services.errbot = {
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      preStart = ''
+        mkdir -p ${cfg.dataDir}
+        chown -R errbot:errbot ${cfg.dataDir}
+      '';
+      serviceConfig = {
+        Type = "simple";
+        User = "errbot";
+        Group = "errbot";
+        Restart = "on-failure";
+        ExecStart="${pkgs.errbot}/bin/errbot -c ${configFile}";
+        PermissionsStartOnly = true;
+      };
+    };
+  };
+}
