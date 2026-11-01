From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/unpackerr: add dataDir and logDir options
Date: Sun, 01 Nov 2026 09:01:25 +0000
Message-ID: <581672.patch.5d1e33bf1238@nixpkgs.nixlore.dev>
In-Reply-To: <581672@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672/commits/5d1e33bf12383464ce3fb6e309615113eeb87330
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2705.section.md   |  2 +-
 nixos/modules/services/misc/unpackerr.nix     | 62 ++++++++++++++++++-
 2 files changed, 62 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f7263878e45f..bee1b3f59c0e 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -129,7 +129,7 @@
 - The `services.ocis` module and the `ocis_5-bin` package have been removed because they are outdated and no longer maintained in Nixpkgs.
 
 - `services.unpackerr` now passes [](#opt-services.unpackerr.settings) as `UN_*` environment variables, which take precedence over the config file saved by Unpackerr's new web UI.
-  Rename `passwords`, `exclude_paths`, and `wait_extensions` to `password`, `exclude_path`, and `wait_extension`, respectively.
+  Rename `passwords`, `exclude_paths`, and `wait_extensions` to `password`, `exclude_path`, and `wait_extension`, respectively, and set [](#opt-services.unpackerr.logDir) instead of `log_file`.
   Unpackerr 1.1 removed the top-level `delete_delay`; set it on each Servarr instance instead.
 
 - `komodo` is now 2.4.0. Komodo 2.4.0 removes Periphery passkey authentication, and `services.komodo-periphery.passkeyFiles` is removed. Set [](#opt-services.komodo-periphery.auth.corePublicKeys) before upgrading: without it, Periphery trusts the first Core that connects. Back up the Core database and the private key files before upgrading, because Komodo 2.3 cannot read them after the first start of 2.4. See the [upstream release notes](https://github.com/moghtech/komodo/releases/tag/v2.4.0) for all breaking changes.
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
