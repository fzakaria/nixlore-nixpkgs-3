From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/unpackerr: add dataDir and logDir options
Date: Sun, 01 Nov 2026 09:01:25 +0000
Message-ID: <581672.patch.14cd77f3231a@nixpkgs.nixlore.dev>
In-Reply-To: <581672@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672/commits/14cd77f3231aba95e515e1f1ef96982ddf0269f8
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101090125.ZpUBAkIoe78BvwCREjQ-YFJw48Fx0P0ovdOrbN2XtFY@z>

Assisted-by: OpenCode (Claude Opus 5.5)
---
 nixos/modules/services/misc/unpackerr.nix | 56 +++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
index f61570ad2031..19bd51004182 100644
--- a/nixos/modules/services/misc/unpackerr.nix
+++ b/nixos/modules/services/misc/unpackerr.nix
@@ -8,19 +8,23 @@ let
   inherit (lib)
     getExe
     getExe'
+    literalMD
     mapAttrs
     mkEnableOption
     mkIf
     mkOption
     mkPackageOption
     mkRemovedOptionModule
+    optional
     ;
   inherit (lib.generators) mkValueStringDefault;
   inherit (lib.types)
     attrsOf
     bool
+    externalPath
     float
     int
+    nullOr
     oneOf
     passwdEntry
     str
@@ -56,6 +60,20 @@ in
               readOnly = true;
               type = str;
             };
+            UN_LOG_FILE = mkOption {
+              default = if isNull cfg.logDir then "" else "%L/%N/unpackerr.log";
+              defaultText = literalMD ''`/var/log/unpackerr/unpackerr.log` if [](#opt-services.unpackerr.logDir) is set, otherwise `""`'';
+              description = "Path of Unpackerr's log file in `/var/log/unpackerr`, or empty to log only to the journal.";
+              readOnly = true;
+              type = str;
+            };
+            UN_WEBSERVER_LOG_FILE = mkOption {
+              default = if isNull cfg.logDir then "" else "%L/%N/http.log";
+              defaultText = literalMD ''`/var/log/unpackerr/http.log` if [](#opt-services.unpackerr.logDir) is set, otherwise `""`'';
+              description = "Path of Unpackerr's HTTP log file in `/var/log/unpackerr`, or empty to log only to the journal.";
+              readOnly = true;
+              type = str;
+            };
           };
         };
         default = { };
@@ -86,23 +104,61 @@ in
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
         environment = mapAttrs (_: mkValueStringDefault { }) cfg.environment;
+        restartTriggers = [
+          cfg.dataDir
+          cfg.logDir
+        ];
         serviceConfig = {
           Type = "exec";
           User = cfg.user;
           Group = cfg.group;
           ExecReload = "${getExe' pkgs.coreutils "kill"} -HUP $MAINPID";
           ExecStart = getExe cfg.package;
+          LogsDirectory = mkIf (!isNull cfg.logDir) "%N";
           StateDirectory = "%N";
           Restart = "always";
         };
