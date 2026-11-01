From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/unpackerr: configure via environment variables
Date: Sun, 01 Nov 2026 09:01:24 +0000
Message-ID: <581672.patch.6b8576521732@nixpkgs.nixlore.dev>
In-Reply-To: <581672@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672/commits/6b8576521732451946ed9aa5531be1dc99333389
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2705.section.md   |  4 +
 nixos/modules/services/misc/unpackerr.nix     | 81 ++++++++++++++++---
 2 files changed, 72 insertions(+), 13 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 07db879c92e4..f7263878e45f 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -128,6 +128,10 @@
 
 - The `services.ocis` module and the `ocis_5-bin` package have been removed because they are outdated and no longer maintained in Nixpkgs.
 
+- `services.unpackerr` now passes [](#opt-services.unpackerr.settings) as `UN_*` environment variables, which take precedence over the config file saved by Unpackerr's new web UI.
+  Rename `passwords`, `exclude_paths`, and `wait_extensions` to `password`, `exclude_path`, and `wait_extension`, respectively.
+  Unpackerr 1.1 removed the top-level `delete_delay`; set it on each Servarr instance instead.
+
 - `komodo` is now 2.4.0. Komodo 2.4.0 removes Periphery passkey authentication, and `services.komodo-periphery.passkeyFiles` is removed. Set [](#opt-services.komodo-periphery.auth.corePublicKeys) before upgrading: without it, Periphery trusts the first Core that connects. Back up the Core database and the private key files before upgrading, because Komodo 2.3 cannot read them after the first start of 2.4. See the [upstream release notes](https://github.com/moghtech/komodo/releases/tag/v2.4.0) for all breaking changes.
 
 - `matrix-conduit` now uses rocksdb as the default database backend when `system.stateVersion` is set to `"27.05"` or later. A manual migration is necessary if you used sqlite as the backend before.
diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
index 9087e486615e..67e42a80ef20 100644
--- a/nixos/modules/services/misc/unpackerr.nix
+++ b/nixos/modules/services/misc/unpackerr.nix
@@ -2,23 +2,76 @@
   config,
   lib,
   pkgs,
-  utils,
   ...
 }:
 let
   inherit (lib)
+    concatMapAttrs
+    elem
     getExe
     getExe'
+    imap0
+    isAttrs
+    isList
+    mergeAttrsList
     mkEnableOption
     mkIf
     mkOption
     mkPackageOption
+    optionalAttrs
+    toUpper
+    ;
+  inherit (lib.cli) toCommandLineShellGNU;
+  inherit (lib.generators) mkValueStringDefault;
+  inherit (lib.types)
+    attrsOf
+    bool
+    float
+    int
+    listOf
+    oneOf
+    passwdEntry
+    str
+    submodule
     ;
-  inherit (lib.types) passwdEntry str;
 
   cfg = config.services.unpackerr;
-  configFormat = pkgs.formats.toml { };
-  configFile = configFormat.generate "unpackerr.conf" cfg.settings;
+
+  settingsType =
+    oneOf [
+      bool
+      int
+      float
+      str
+      (attrsOf settingsType)
+      (listOf settingsType)
+    ]
+    // {
+      description = "Unpackerr setting value";
+    };
+
+  mapSettings = [
+    "cmdhook"
+    "custom_ids"
+    "folder"
+    "headers"
+    "lidarr"
+    "radarr"
+    "readarr"
+    "roles"
+    "sonarr"
+    "webhook"
+  ];
+  toEnv =
+    keepCase: name: value:
+    if isAttrs value then
+      concatMapAttrs (
+        key: toEnv (!keepCase && elem key mapSettings) "${name}_${if keepCase then key else toUpper key}"
+      ) value
+    else if isList value then
+      mergeAttrsList (imap0 (index: toEnv false "${name}_${toString index}") value)
+    else
+      optionalAttrs (!isNull value) { ${name} = mkValueStringDefault { } value; };
 in
 {
   options = {
@@ -26,7 +79,7 @@ in
       enable = mkEnableOption "Unpackerr";
 
       settings = mkOption {
-        type = configFormat.type;
+        type = submodule { freeformType = settingsType; };
         default = { };
         example = {
           radarr.main = {
@@ -34,14 +87,15 @@ in
             url = "http://127.0.0.1:7878";
           };
           sonarr.main = {
-            api_key = "0123456789abcdef0123456789abcdef";
+            api_key = "filepath:%d/sonarr-api-key";
             url = "http://127.0.0.1:8989";
           };
         };
         description = ''
-          Unpackerr TOML configuration as a Nix attribute set.
-          Refer to [Unpackerr docs](https://unpackerr.zip/docs/install/configuration) for details.
-          For setting secrets refer to this [section](https://unpackerr.zip/docs/install/configuration/#secrets-and-passwords).
+          Unpackerr [settings](https://unpackerr.zip/docs/install/configuration),
+          passed as `UN_*` environment variables that override the config file saved by its web UI.
+          Names are a variable's segments with field names in lowercase,
+          e.g. `sonarr.main.paths = [ "/downloads" ]` sets `UN_SONARR_main_PATHS_0`.
         '';
       };
 
@@ -67,15 +121,16 @@ in
         description = "Unpackerr Archive Extractor";
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
+        environment = toEnv false "UN" cfg.settings;
         serviceConfig = {
           Type = "exec";
           User = cfg.user;
           Group = cfg.group;
           ExecReload = "${getExe' pkgs.coreutils "kill"} -HUP $MAINPID";
-          ExecStart = utils.escapeSystemdExecArgs [
-            (getExe cfg.package)
-            "--config=${configFile}"
-          ];
+          ExecStart = "${getExe cfg.package} ${
+            toCommandLineShellGNU { } { config = "%S/%N/unpackerr.toml"; }
+          }";
+          StateDirectory = "%N";
           Restart = "always";
         };
       };
