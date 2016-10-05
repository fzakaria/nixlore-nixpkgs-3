From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] errbot module: multi-instance support
Date: Wed, 05 Oct 2016 15:06:11 +0000
Message-ID: <19263.patch.2faef22cf307@nixpkgs.nixlore.dev>
In-Reply-To: <19263@nixpkgs.nixlore.dev>
References: <19263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19263/commits/2faef22cf3072be2b031dd7003067935611d58ae
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/errbot.nix | 130 +++++++++++++------------
 1 file changed, 68 insertions(+), 62 deletions(-)

diff --git a/nixos/modules/services/misc/errbot.nix b/nixos/modules/services/misc/errbot.nix
index 8dc3c259ba4a..d2197015057c 100644
--- a/nixos/modules/services/misc/errbot.nix
+++ b/nixos/modules/services/misc/errbot.nix
@@ -2,97 +2,103 @@
 
 with lib;
 
-# FIXME multiple instances
-
 let
   cfg = config.services.errbot;
-  pluginEnv = pkgs.buildEnv {
+  pluginEnv = plugins: pkgs.buildEnv {
     name = "errbot-plugins";
-    paths = cfg.plugins;
+    paths = plugins;
   };
-  configFile = pkgs.writeText "errbot-config.py" ''
+  mkConfigFile = instanceCfg: dataDir: pkgs.writeText "errbot-config.py" ''
     import logging
-    BACKEND = '${cfg.backend}'
-    BOT_DATA_DIR = '${cfg.dataDir}'
-    BOT_EXTRA_PLUGIN_DIR = '${pluginEnv}'
+    BACKEND = '${instanceCfg.backend}'
+    BOT_DATA_DIR = '${dataDir}'
+    BOT_EXTRA_PLUGIN_DIR = '${pluginEnv instanceCfg.plugins}'
 
-    BOT_LOG_LEVEL = logging.${cfg.logLevel}
+    BOT_LOG_LEVEL = logging.${instanceCfg.logLevel}
     BOT_LOG_FILE = False
 
-    BOT_ADMINS = (${concatStringsSep "," (map (name: "'${name}'") cfg.admins)})
+    BOT_ADMINS = (${concatMapStringsSep "," (name: "'${name}'") instanceCfg.admins})
 
-    BOT_IDENTITY = ${cfg.identity}
+    BOT_IDENTITY = ${instanceCfg.identity}
 
-    ${cfg.extraConfig}
+    ${instanceCfg.extraConfig}
   '';
 in {
   options = {
-    services.errbot = {
-      enable = mkEnableOption "errbot";
-
-      dataDir = mkOption {
-        type = types.str;
-        default = "/var/lib/errbot/data";
-        description = "Gitlab state directory, logs are stored here.";
-      };
-
-      plugins = mkOption {
-        type = types.nullOr types.path;
-        default = null;
-        description = "Gitlab path for backups.";
-      };
-
-      logLevel = mkOption {
-        type = types.str;
-        default = "DEBUG";
-        description = "Gitlab database hostname.";
-      };
-
-      admins = mkOption {
-        type = types.listOf types.str;
-        default = [];
-        description = "Gitlab database user password.";
-      };
-
-      backend = mkOption {
-        type = types.str;
-        default = "XMPP";
-        description = "Gitlab database name.";
-      };
-
-      identity = mkOption {
-        type = types.str;
-        default = "{}";
-        description = "Gitlab database user.";
-      };
-
-      extraConfig = mkOption {
-        type = types.lines;
-        default = "";
-        description = "extraConfig";
-      };
+    services.errbot.instances = mkOption {
+      default = {};
+      description = "Errbot instance configs";
+      type = types.attrsOf (types.submodule {
+        options = {
+          dataDir = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            description = "Gitlab state directory, logs are stored here.";
+          };
+
+          plugins = mkOption {
+            type = types.listOf types.path;
+            default = [];
+            description = "Gitlab path for backups.";
+          };
+
+          logLevel = mkOption {
+            type = types.str;
+            default = "DEBUG";
+            description = "Gitlab database hostname.";
+          };
+
+          admins = mkOption {
+            type = types.listOf types.str;
+            default = [];
+            description = "Gitlab database user password.";
+          };
+
+          backend = mkOption {
+            type = types.str;
+            default = "XMPP";
+            description = "Gitlab database name.";
+          };
+
+          identity = mkOption {
+            type = types.str;
+            default = "{}";
+            description = "Gitlab database user.";
+          };
+
+          extraConfig = mkOption {
+            type = types.lines;
+            default = "";
+            description = "extraConfig";
+          };
+        };
+      });
     };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (cfg.instances != {}) {
     users.extraUsers.errbot.group = "errbot";
     users.extraGroups.errbot = {};
 
-    systemd.services.errbot = {
+    systemd.services = mapAttrs' (name: instanceCfg: nameValuePair "errbot-${name}" (
+    let
+      dataDir = if !isNull instanceCfg.dataDir then instanceCfg.dataDir else
+        "/var/lib/errbot/${name}";
+    in {
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       preStart = ''
-        mkdir -p ${cfg.dataDir}
-        chown -R errbot:errbot ${cfg.dataDir}
+        mkdir -p ${dataDir}
+        chown -R errbot:errbot ${dataDir}
       '';
       serviceConfig = {
         Type = "simple";
         User = "errbot";
         Group = "errbot";
         Restart = "on-failure";
-        ExecStart="${pkgs.errbot}/bin/errbot -c ${configFile}";
+        ExecStart="${pkgs.errbot}/bin/errbot -c ${mkConfigFile instanceCfg dataDir}";
         PermissionsStartOnly = true;
       };
-    };
+    })) cfg.instances;
   };
 }
