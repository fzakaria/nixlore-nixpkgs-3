From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/unpackerr: add dataDir and logDir options
Date: Sun, 01 Nov 2026 09:01:25 +0000
Message-ID: <581672.patch.b801ab6256d9@nixpkgs.nixlore.dev>
In-Reply-To: <581672@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672/commits/b801ab6256d9df69083ac9cce3a3dd6ac59405e8
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Claude Opus 5.5)
---
 nixos/modules/services/misc/unpackerr.nix | 62 ++++++++++++++++++++++-
 1 file changed, 61 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
index 9bfcc4f82b4f..99329b402ad0 100644
--- a/nixos/modules/services/misc/unpackerr.nix
+++ b/nixos/modules/services/misc/unpackerr.nix
@@ -13,11 +13,13 @@ let
     imap0
     isAttrs
     isList
+    literalMD
     mergeAttrsList
     mkEnableOption
     mkIf
     mkOption
     mkPackageOption
+    optional
     optionalAttrs
     toUpper
     ;
@@ -25,9 +27,11 @@ let
   inherit (lib.types)
     attrsOf
     bool
+    externalPath
     float
     int
     listOf
+    nullOr
     oneOf
     passwdEntry
     str
@@ -78,7 +82,25 @@ in
       enable = mkEnableOption "Unpackerr";
 
       settings = mkOption {
-        type = submodule { freeformType = settingsType; };
+        type = submodule {
+          freeformType = settingsType;
+          options = {
+            log_file = mkOption {
+              default = if isNull cfg.logDir then null else "%L/%N/unpackerr.log";
+              defaultText = literalMD "`/var/log/unpackerr/unpackerr.log` if [](#opt-services.unpackerr.logDir) is set, otherwise `null`";
+              description = "Path of Unpackerr's log file, derived from [](#opt-services.unpackerr.logDir).";
+              readOnly = true;
+              type = nullOr str;
+            };
+            webserver.log_file = mkOption {
+              default = if isNull cfg.logDir then null else "%L/%N/http.log";
+              defaultText = literalMD "`/var/log/unpackerr/http.log` if [](#opt-services.unpackerr.logDir) is set, otherwise `null`";
+              description = "Path of Unpackerr's HTTP log file, derived from [](#opt-services.unpackerr.logDir).";
+              readOnly = true;
+              type = nullOr str;
+            };
+          };
+        };
         default = { };
         example = {
           radarr.main = {
@@ -110,23 +132,61 @@ in
         description = "Group under which Unpackerr runs.";
       };
 
+      dataDir = mkOption {
+        default = "/var/lib/unpackerr";
+        description = ''
+          Directory for the config file saved by the web UI,
+          and for the history if [](#opt-services.unpackerr.logDir) is `null`.
+          If not `/var/lib/unpackerr`, it is bind-mounted there.
+        '';
+        type = externalPath;
+      };
+
+      logDir = mkOption {
+        default = null;
+        description = ''
+          Directory for the log files and the history,
+          or `null` to log only to the journal.
+          If not `/var/log/unpackerr`, it is bind-mounted there.
+        '';
+        example = "/var/log/unpackerr";
+        type = nullOr externalPath;
+      };
+
       package = mkPackageOption pkgs "unpackerr" { };
     };
   };
 
   config = mkIf cfg.enable {
     systemd = {
+      mounts =
+        optional (cfg.dataDir != "/var/lib/unpackerr") {
+          options = "bind";
+          what = cfg.dataDir;
+          where = "/var/lib/unpackerr";
+        }
+        ++ optional (!isNull cfg.logDir && cfg.logDir != "/var/log/unpackerr") {
+          options = "bind";
+          what = cfg.logDir;
+          where = "/var/log/unpackerr";
+        };
+
       services.unpackerr = {
         description = "Unpackerr Archive Extractor";
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
         environment = toEnv false "UN" cfg.settings;
+        restartTriggers = [
+          cfg.dataDir
+          cfg.logDir
+        ];
         serviceConfig = {
           Type = "exec";
           User = cfg.user;
           Group = cfg.group;
           ExecReload = "${getExe' pkgs.coreutils "kill"} -HUP $MAINPID";
           ExecStart = "${getExe cfg.package} --config=%S/%N/unpackerr.toml";
+          LogsDirectory = mkIf (!isNull cfg.logDir) "%N";
           StateDirectory = "%N";
           Restart = "always";
         };
