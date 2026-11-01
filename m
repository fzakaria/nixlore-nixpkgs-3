From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/unpackerr: clean up service
Date: Sun, 01 Nov 2026 09:01:23 +0000
Message-ID: <581672.patch.8ccd092b4151@nixpkgs.nixlore.dev>
In-Reply-To: <581672@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672/commits/8ccd092b4151a84bb7241e5c3a0913206b3b8187
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101090123.o_jaMU7GNK0NVF9pzUP-YtX-EPC8FIWDRQHkpEnCgMk@z>

Assisted-by: OpenCode (Claude Opus 5.5)
---
 nixos/modules/services/misc/unpackerr.nix | 62 ++++++++++-------------
 1 file changed, 28 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
index c85bc91dc799..9087e486615e 100644
--- a/nixos/modules/services/misc/unpackerr.nix
+++ b/nixos/modules/services/misc/unpackerr.nix
@@ -1,23 +1,24 @@
 {
   config,
-  pkgs,
   lib,
+  pkgs,
   utils,
   ...
 }:
-
 let
-  cfg = config.services.unpackerr;
-  configFormat = pkgs.formats.toml { };
-  configFile = configFormat.generate "unpackerr.conf" cfg.settings;
   inherit (lib)
+    getExe
+    getExe'
     mkEnableOption
+    mkIf
     mkOption
     mkPackageOption
-    mkIf
-    getExe
-    types
     ;
+  inherit (lib.types) passwdEntry str;
+
+  cfg = config.services.unpackerr;
+  configFormat = pkgs.formats.toml { };
+  configFile = configFormat.generate "unpackerr.conf" cfg.settings;
 in
 {
   options = {
@@ -28,18 +29,14 @@ in
         type = configFormat.type;
         default = { };
         example = {
-          radarr = [
-            {
-              url = "http://127.0.0.1:8989";
-              api_key = "0123456789abcdef0123456789abcdef";
-            }
-          ];
-          sonarr = [
-            {
-              url = "http://127.0.0.1:7878";
-              api_key = "0123456789abcdef0123456789abcdef";
-            }
-          ];
+          radarr.main = {
+            api_key = "filepath:/run/secrets/radarr/api-key";
+            url = "http://127.0.0.1:7878";
+          };
+          sonarr.main = {
+            api_key = "0123456789abcdef0123456789abcdef";
+            url = "http://127.0.0.1:8989";
+          };
         };
         description = ''
           Unpackerr TOML configuration as a Nix attribute set.
@@ -49,13 +46,13 @@ in
       };
 
       user = mkOption {
-        type = types.str;
+        type = passwdEntry str;
         default = "unpackerr";
         description = "User account under which Unpackerr runs.";
       };
 
       group = mkOption {
-        type = types.str;
+        type = passwdEntry str;
         default = "unpackerr";
         description = "Group under which Unpackerr runs.";
       };
@@ -65,37 +62,34 @@ in
   };
 
   config = mkIf cfg.enable {
-    # Upstream service: https://github.com/Unpackerr/unpackerr/blob/main/init/systemd/unpackerr.service
     systemd = {
       services.unpackerr = {
-        description = "Unpackerr - archive extraction daemon";
-        wants = [ "network.target" ];
+        description = "Unpackerr Archive Extractor";
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
           Type = "exec";
           User = cfg.user;
           Group = cfg.group;
+          ExecReload = "${getExe' pkgs.coreutils "kill"} -HUP $MAINPID";
           ExecStart = utils.escapeSystemdExecArgs [
             (getExe cfg.package)
             "--config=${configFile}"
           ];
           Restart = "always";
-          RestartSec = 10;
         };
       };
     };
 
-    users.users = mkIf (cfg.user == "unpackerr") {
-      unpackerr = {
-        inherit (cfg) group;
-        isSystemUser = true;
+    users = {
+      groups = mkIf (cfg.group == "unpackerr") { unpackerr = { }; };
+      users = mkIf (cfg.user == "unpackerr") {
+        unpackerr = {
+          inherit (cfg) group;
+          isSystemUser = true;
+        };
       };
     };
-
-    users.groups = mkIf (cfg.group == "unpackerr") {
-      unpackerr = { };
-    };
   };
 
   meta.maintainers = with lib.maintainers; [
