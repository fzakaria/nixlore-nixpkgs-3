From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/unpackerr: configure via environment variables
Date: Sun, 01 Nov 2026 09:01:24 +0000
Message-ID: <581672.patch.f8c005a10756@nixpkgs.nixlore.dev>
In-Reply-To: <581672@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672/commits/f8c005a10756bda6066ca709ba0c40b4c29e2f9c
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101090124.LHrfL7PlAis2LPxbCt84ibp7YBfloVCMI-YwWeG3oKE@z>

Assisted-by: OpenCode (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2705.section.md   |  4 ++
 nixos/modules/services/misc/unpackerr.nix     | 70 +++++++++++++------
 nixos/tests/unpackerr.nix                     | 10 +--
 3 files changed, 56 insertions(+), 28 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 07db879c92e4..93a77686b611 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -128,6 +128,10 @@
 
 - The `services.ocis` module and the `ocis_5-bin` package have been removed because they are outdated and no longer maintained in Nixpkgs.
 
+- Unpackerr 1 has breaking changes; read the [upstream upgrade guide](https://unpackerr.zip/docs/install/upgrading).
+  In addition, `services.unpackerr.settings` is replaced by [](#opt-services.unpackerr.environment), which takes Unpackerr's `UN_*` environment variables by name; they override the config file saved by the web UI.
+  Rewrite each setting as the variable listed in the [configuration reference](https://unpackerr.zip/docs/install/configuration): for example, `folder = [ { path = "/downloads"; } ]` becomes `UN_FOLDER_0_PATH = "/downloads"`.
+
 - `komodo` is now 2.4.0. Komodo 2.4.0 removes Periphery passkey authentication, and `services.komodo-periphery.passkeyFiles` is removed. Set [](#opt-services.komodo-periphery.auth.corePublicKeys) before upgrading: without it, Periphery trusts the first Core that connects. Back up the Core database and the private key files before upgrading, because Komodo 2.3 cannot read them after the first start of 2.4. See the [upstream release notes](https://github.com/moghtech/komodo/releases/tag/v2.4.0) for all breaking changes.
 
 - `matrix-conduit` now uses rocksdb as the default database backend when `system.stateVersion` is set to `"27.05"` or later. A manual migration is necessary if you used sqlite as the backend before.
diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
index 9087e486615e..f61570ad2031 100644
--- a/nixos/modules/services/misc/unpackerr.nix
+++ b/nixos/modules/services/misc/unpackerr.nix
@@ -2,46 +2,75 @@
   config,
   lib,
   pkgs,
-  utils,
   ...
 }:
 let
   inherit (lib)
     getExe
     getExe'
+    mapAttrs
     mkEnableOption
     mkIf
     mkOption
     mkPackageOption
+    mkRemovedOptionModule
+    ;
+  inherit (lib.generators) mkValueStringDefault;
+  inherit (lib.types)
+    attrsOf
+    bool
+    float
+    int
+    oneOf
+    passwdEntry
+    str
+    submodule
     ;
-  inherit (lib.types) passwdEntry str;
 
   cfg = config.services.unpackerr;
-  configFormat = pkgs.formats.toml { };
-  configFile = configFormat.generate "unpackerr.conf" cfg.settings;
 in
 {
+  imports = [
+    (mkRemovedOptionModule [ "services" "unpackerr" "settings" ] ''
+      Set Unpackerr's `UN_*` environment variables in `services.unpackerr.environment` instead.
+      Their names are listed at https://unpackerr.zip/docs/install/configuration.
+    '')
+  ];
+
   options = {
     services.unpackerr = {
       enable = mkEnableOption "Unpackerr";
 
-      settings = mkOption {
-        type = configFormat.type;
+      environment = mkOption {
+        type = submodule {
+          freeformType = attrsOf (oneOf [
+            bool
+            int
+            float
+            str
+          ]);
+          options = {
+            UN_CONFIG_FILE = mkOption {
+              default = "%S/%N/unpackerr.toml";
+              description = "Path of Unpackerr's config file in `/var/lib/unpackerr`.";
+              readOnly = true;
+              type = str;
+            };
+          };
+        };
         default = { };
         example = {
-          radarr.main = {
-            api_key = "filepath:/run/secrets/radarr/api-key";
-            url = "http://127.0.0.1:7878";
-          };
-          sonarr.main = {
-            api_key = "0123456789abcdef0123456789abcdef";
-            url = "http://127.0.0.1:8989";
-          };
+          UN_RADARR_main_API_KEY = "filepath:/run/secrets/radarr/api-key";
+          UN_RADARR_main_URL = "http://127.0.0.1:7878";
+          UN_SONARR_main_API_KEY = "filepath:%d/sonarr-api-key";
+          UN_SONARR_main_PATHS_0 = "/downloads";
+          UN_SONARR_main_URL = "http://127.0.0.1:8989";
         };
         description = ''
-          Unpackerr TOML configuration as a Nix attribute set.
-          Refer to [Unpackerr docs](https://unpackerr.zip/docs/install/configuration) for details.
-          For setting secrets refer to this [section](https://unpackerr.zip/docs/install/configuration/#secrets-and-passwords).
+          Unpackerr [environment variables](https://unpackerr.zip/docs/install/configuration),
+          which override the config file saved by its web UI.
+          Values undergo systemd [specifier expansion](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#Specifiers),
+          so write `%%` for a literal `%`.
         '';
       };
 
@@ -67,15 +96,14 @@ in
         description = "Unpackerr Archive Extractor";
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
+        environment = mapAttrs (_: mkValueStringDefault { }) cfg.environment;
         serviceConfig = {
           Type = "exec";
           User = cfg.user;
           Group = cfg.group;
           ExecReload = "${getExe' pkgs.coreutils "kill"} -HUP $MAINPID";
-          ExecStart = utils.escapeSystemdExecArgs [
-            (getExe cfg.package)
-            "--config=${configFile}"
-          ];
+          ExecStart = getExe cfg.package;
+          StateDirectory = "%N";
           Restart = "always";
         };
       };
diff --git a/nixos/tests/unpackerr.nix b/nixos/tests/unpackerr.nix
index 6e25ce1fb9dc..f481d18ef933 100644
--- a/nixos/tests/unpackerr.nix
+++ b/nixos/tests/unpackerr.nix
@@ -21,13 +21,9 @@
       services.unpackerr = {
         enable = true;
         group = "users";
-        settings = {
-          start_delay = "15s";
-          folder = [
-            {
-              path = "/srv/unpackerr";
-            }
-          ];
+        environment = {
+          UN_START_DELAY = "15s";
+          UN_FOLDER_0_PATH = "/srv/unpackerr";
         };
       };
     };
