From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/mautrix: share common configuration across bridge modules
Date: Sun, 01 Nov 2026 14:10:10 +0000
Message-ID: <581772.patch.fedfe4efd558@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/fedfe4efd5581e922f979314e85b481077e2b89d
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Factor common option definitions, secret substitution,
application-service registration generation, and systemd hardening into
nixos/modules/services/matrix/mautrix/common.nix while keeping each
bridge in its own NixOS module under
nixos/modules/services/matrix/mautrix/.

Fixes #338249

Assisted-by: opencode (GPT-6.1 Sol)
Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: OpenCode (GPT-6.2 Sol)
---
 .../manual/release-notes/rl-2705.section.md   |  18 +
 .../services/matrix/mautrix/discord.md        |  28 +-
 .../services/matrix/mautrix/discord.nix       | 354 ++------
 .../services/matrix/mautrix/mautrix.md        |  73 ++
 .../modules/services/matrix/mautrix/meta.nix  | 771 +++++-------------
 .../modules/services/matrix/mautrix/signal.md |  11 +-
 .../services/matrix/mautrix/signal.nix        | 313 ++-----
 .../services/matrix/mautrix/telegram.md       |   6 +
 .../services/matrix/mautrix/telegram.nix      | 165 ++++
 .../services/matrix/mautrix/whatsapp.md       |  13 +-
 .../services/matrix/mautrix/whatsapp.nix      | 319 ++------
 nixos/tests/matrix/mautrix-discord.nix        |   8 +-
 nixos/tests/matrix/mautrix-meta-postgres.nix  |  12 +-
 nixos/tests/matrix/mautrix-meta-sqlite.nix    |   2 +-
 14 files changed, 673 insertions(+), 1420 deletions(-)
 create mode 100644 nixos/modules/services/matrix/mautrix/mautrix.md

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 5cc895c79330..17f4bce73beb 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -148,6 +148,24 @@
 
 - `matrix-conduit` now uses rocksdb as the default database backend when `system.stateVersion` is set to `"27.05"` or later. A manual migration is necessary if you used sqlite as the backend before.
 
+- The `services.mautrix-*` bridge modules (`mautrix-discord`, `mautrix-meta`, `mautrix-signal`,
+  `mautrix-telegram`, and `mautrix-whatsapp`) now share a common configuration helper under
+  `nixos/modules/services/matrix/mautrix/`. All bridges now expose normalized options
+  (`dataDir`, `environmentFiles`, `serviceDependencies`, `registerToSynapse`, `rateLimited`,
+  `registrationFile`, `serviceUnit`, and `registrationServiceUnit`), generate their registration
+  in a dedicated unit ordered before Synapse startup, and share secret substitution
+  (`$VAR`, `${VAR}`, `$$` escaping, `json::` values, and
+  `MAUTRIX_<BRIDGE>_BRIDGE_LOGIN_SHARED_SECRET` / `MAUTRIX_BRIDGE_LOGIN_SHARED_SECRET`).
+  - `environmentFile` is deprecated in favor of `environmentFiles` (existing configs continue to work with a warning).
+  - Secret substitution now fails if a referenced `$VAR` or `${VAR}` environment variable is unset (previously `envsubst` replaced unset variables with an empty string), and `$$` now expands to a literal `$`.
+  - Registrations now live under `/var/lib/mautrix-registrations/<service>/`. Local Synapse registration follows the new path automatically. If you copy registrations to another homeserver, update your source path to the bridge's `registrationFile`. The registration service imports existing tokens and the sender localpart on first start. Include the new directory in backups.
+  - Synapse gets read access to the registration rather than membership in the bridge's data group. Bridge services run with `UMask = "0077"` for new files; permissions on existing databases are unchanged. Registrations default to `rate_limited = false`, configurable via `rateLimited`.
+  - The default advertised appservice address uses a loopback IP instead of `localhost` for the default listeners. Meta now binds `127.0.0.1` instead of `localhost`. Telegram now listens on `127.0.0.1:29317` instead of `0.0.0.0:8080`; update reverse proxies or override the listener if the homeserver runs on another host.
+  - For `services.mautrix-signal` and `services.mautrix-whatsapp`, `settings.homeserver.address` no longer defaults to `http://localhost:8448`; it is auto-detected from a local Synapse or Conduit service and must otherwise be set explicitly.
+  - For `services.mautrix-signal`, SQLite databases now use `sqlite3-fk-wal` by default (enabling WAL mode and foreign key enforcement).
+  - For `services.mautrix-meta`, each instance now runs with its own group (`mautrix-meta-<name>`) instead of the shared `mautrix-meta` group, and `dataDir` now defaults to an absolute path (`/var/lib/mautrix-meta-<name>`, with relative paths deprecated).
+  - Before enabling `services.mautrix-telegram` with an existing Python bridge database, migrate it with `pkgs.mautrix-telegram_26_09` (e.g. by temporarily setting `services.mautrix-telegram.package = pkgs.mautrix-telegram_26_09;`). The default packaged Go bridge (26.12) cannot migrate it directly. Update the old Python settings (`telegram`, `bridge.relaybot`, `bridge.encryption`, `appservice.database`, Python `logging`, and `"relaybot"`/`"full"` permissions) to the Go schema. Legacy `MAUTRIX_TELEGRAM_*` environment variables (other than `MAUTRIX_TELEGRAM_BRIDGE_LOGIN_SHARED_SECRET`) are no longer read automatically; reference secrets in `settings` (`$VAR` / `json::$VAR`) or configure `settings.env_config_prefix`. See [Migrate from the Python bridge](#module-services-mautrix-telegram-migrate) for the setup and migration steps.
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/matrix/mautrix/discord.md b/nixos/modules/services/matrix/mautrix/discord.md
index ef356f600da7..16335bc7a005 100644
--- a/nixos/modules/services/matrix/mautrix/discord.md
+++ b/nixos/modules/services/matrix/mautrix/discord.md
@@ -1,6 +1,6 @@
 # Mautrix-Discord {#module-services-mautrix-discord}
 
-*Source:* {file}`modules/services/matrix/mautrix-discord`
+*Source:* {file}`modules/services/matrix/mautrix/discord.nix`
 
 *Upstream documentation:* <https://docs.mau.fi/bridges/go/discord/index.html>
 
@@ -11,7 +11,7 @@
 The common setup is to enable the bridge, point it at your homeserver, and set the permissions you want to allow:
 
 1. Set `services.mautrix-discord.enable` to `true`.
-2. Set `services.mautrix-discord.settings.homeserver.address` and `services.mautrix-discord.settings.homeserver.domain`.
+2. Set `services.mautrix-discord.settings.homeserver.address` and `services.mautrix-discord.settings.homeserver.domain` (auto-detected when a local Synapse or Conduit is enabled).
 3. Override `services.mautrix-discord.settings.bridge.permissions` if the default relay permissions do not fit your deployment.
 
 The module provides sensible defaults for the appservice listener, registration tokens, and relay permissions.
@@ -39,7 +39,7 @@ The module provides sensible defaults for the appservice listener, registration
 
 ### Server Defaults {#module-services-mautrix-discord-server-defaults}
 
-By default, the bridge listens on `http://localhost:29334` and generates its appservice tokens automatically.
+By default, the bridge listens on `0.0.0.0:29334` (advertised as `http://127.0.0.1:29334`) and generates its appservice tokens automatically.
 
 ## Authentication {#module-services-mautrix-discord-authentication}
 
@@ -54,26 +54,27 @@ If you want to store the bridge database outside the default SQLite file, set `s
 }
 ```
 
-If the connection needs a password, combine it with `services.mautrix-discord.environmentFile`:
+If the connection needs a password, combine it with `services.mautrix-discord.environmentFiles`:
 
 ```nix
 {
   services.mautrix-discord = {
-    environmentFile = "/run/secrets/mautrix-discord-env";
+    environmentFiles = [ "/run/secrets/mautrix-discord-env" ];
     settings.appservice.database.uri = "postgresql://mautrix:$DB_PASSWORD@localhost/mautrix-discord";
   };
 }
 ```
 
-Use `services.mautrix-discord.environmentFile` for any secret you do not want in the Nix store.
+Use `services.mautrix-discord.environmentFiles` for any secret you do not want in the Nix store.
 This includes database passwords, shared secrets, and similar values.
+String values referencing `$VARIABLE` or `${VARIABLE}` are substituted from the loaded environment files (`$$` produces a literal `$`, and a `json::` prefix parses the substituted value as JSON).
 
 Example:
 
 ```nix
 {
   services.mautrix-discord = {
-    environmentFile = "/run/secrets/mautrix-discord-env";
+    environmentFiles = [ "/run/secrets/mautrix-discord-env" ];
     settings.bridge.login_shared_secret_map = {
       "example.com" = "$SHARED_SECRET";
     };
@@ -89,11 +90,7 @@ For more detail, see the [Mautrix-Discord documentation](https://docs.mau.fi/bri
 
 ## Advanced Configuration {#module-services-mautrix-discord-advanced}
 
-The upstream default configuration is available at [example-config.yaml](https://github.com/mautrix/discord/blob/main/example-config.yaml). To print the generated default configuration from the package, run:
-
-```bash
-nix-shell -p mautrix-discord --run "mautrix-discord -e"
-```
+The upstream default configuration is available at [example-config.yaml](https://github.com/mautrix/discord/blob/main/example-config.yaml).
 
 ### Encryption {#module-services-mautrix-discord-encryption}
 
@@ -126,21 +123,22 @@ Encryption needs additional bridge-side setup. See the [bridge encryption docume
 ```nix
 {
   services.mautrix-discord = {
-    environmentFile = "/run/secrets/mautrix-discord-env";
+    environmentFiles = [ "/run/secrets/mautrix-discord-env" ];
     settings.bridge.login_shared_secret_map = {
       "example.com" = "$SHARED_SECRET";
     };
   };
 }
 ```
-where  `/run/secrets/mautrix-discord-env` contains
+where `/run/secrets/mautrix-discord-env` contains
 ```
 SHARED_SECRET=aProtectedSecret
 ```
+Alternatively, setting `MAUTRIX_BRIDGE_LOGIN_SHARED_SECRET` (or `MAUTRIX_DISCORD_BRIDGE_LOGIN_SHARED_SECRET`) in an environment file populates `bridge.login_shared_secret_map` for `settings.homeserver.domain` automatically.
 
 ## Synapse Integration {#module-services-mautrix-discord-synapse}
 
-When `services.mautrix-discord.registerToSynapse` is `true`, the bridge writes its registration file automatically and Synapse picks it up.
+When `services.mautrix-discord.registerToSynapse` is `true`, a dedicated `mautrix-discord-registration.service` writes the registration file before Synapse starts and Synapse picks it up automatically. Registrations disable rate limiting by default (`rateLimited = false`).
 
 If Synapse is enabled, this option defaults to `true`.
 
diff --git a/nixos/modules/services/matrix/mautrix/discord.nix b/nixos/modules/services/matrix/mautrix/discord.nix
index a1029a169f7a..5d377f9f59be 100644
--- a/nixos/modules/services/matrix/mautrix/discord.nix
+++ b/nixos/modules/services/matrix/mautrix/discord.nix
@@ -1,324 +1,68 @@
 {
-  lib,
   config,
+  lib,
   pkgs,
   ...
 }:
 let
-  defaultDataDir = "/var/lib/mautrix-discord";
-  cfg = config.services.mautrix-discord;
-  dataDir = cfg.dataDir;
-  format = pkgs.formats.yaml { };
-  serviceDependencies = [
-    "mautrix-discord-registration.service"
-  ]
-  ++ (lib.lists.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit)
-  ++ (lib.lists.optional config.services.matrix-conduit.enable "matrix-conduit.service")
-  ++ (lib.lists.optional config.services.dendrite.enable "dendrite.service");
-
-  registrationFile = "${dataDir}/discord-registration.yaml";
-
-  settingsFile = "${dataDir}/config.yaml";
-  settingsFileUnformatted = format.generate "discord-config-unsubstituted.yaml" cfg.settings;
-  default_token = "This value is generated when generating the registration";
-  settingsDefault = {
-    homeserver = {
-      address = "";
-      domain = "";
-    };
-
-    appservice = {
-      address = "http://localhost:29334";
-      hostname = "0.0.0.0";
-      port = 29334;
-      database = {
-        type = "sqlite3";
-        uri = "file:${defaultDataDir}/mautrix-discord.db?_txlock=immediate";
-      };
-      id = "discord";
-      bot = {
-        username = "discordbot";
-        displayname = "Discord bridge bot";
-        avatar = "mxc://maunium.net/nIdEykemnwdisvHbpxflpDlC";
-      };
-      as_token = default_token;
-      hs_token = default_token;
-    };
-
-    bridge.permissions."*" = "relay";
-
-    logging = {
-      min_level = "info";
-      writers = [
-        {
-          type = "stdout";
-          format = "pretty-colored";
-          time_format = " ";
-        }
-      ];
-    };
-  };
+  common = import ./common.nix { inherit lib pkgs; };
 in
 {
-  options = {
-    services.mautrix-discord = {
-      enable = lib.mkEnableOption "Mautrix-Discord, a Matrix-Discord puppeting/relay-bot bridge";
-
-      package = lib.mkPackageOption pkgs "mautrix-discord" { };
-
-      settings = lib.mkOption {
-        apply = lib.recursiveUpdate settingsDefault;
-        type = format.type;
-        default = settingsDefault;
-        example = lib.literalExpression ''
-          {
-            homeserver = {
-              address = "http://localhost:8008";
-              domain = "example.com";
-            };
-
-            bridge.permissions = {
-              "example.com" = "user";
-              "@admin:example.com" = "admin";
-            };
-          }
-        '';
-        description = ''
-          {file}`config.yaml` configuration as a Nix attribute set.
-
-          Configuration options should match those described in
-          [example-config.yaml](https://github.com/mautrix/discord/blob/main/example-config.yaml).
-
-          Secret tokens should be specified using {option}`environmentFile`
-          instead of this world-readable attribute set.
-        '';
-      };
-
-      registerToSynapse = lib.mkOption {
-        type = lib.types.bool;
-        default = config.services.matrix-synapse.enable;
-        defaultText = lib.literalExpression "config.services.matrix-synapse.enable";
-        description = ''
-          Whether to add the bridge's app service registration file to
-          `services.matrix-synapse.settings.app_service_config_files`.
-        '';
-      };
-
-      dataDir = lib.mkOption {
-        type = lib.types.path;
-        default = defaultDataDir;
-        defaultText = defaultDataDir;
-        description = "Directory to store the bridge's data.";
-      };
-
-      # TODO: Get upstream to add an environment File option. Refer to https://github.com/NixOS/nixpkgs/pull/404871#issuecomment-2895663652 and https://github.com/mautrix/discord/issues/187
-      environmentFile = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        default = null;
-        description = ''
-          File containing environment variables for secret substitution.
-          Variables in the config like `$VARIABLE` will be replaced.
-        '';
-      };
-
-    };
-  };
-  config = lib.mkIf cfg.enable {
-
-    assertions = [
-      {
-        assertion =
-          cfg.settings.homeserver.address or "" != "" && cfg.settings.homeserver.domain or "" != "";
-        message = "services.mautrix-discord.settings.homeserver.{address,domain} must be set.";
-      }
-    ];
-
-    users.users.mautrix-discord = {
-      isSystemUser = true;
-      group = "mautrix-discord";
-      home = dataDir;
-      description = "Mautrix-Discord bridge user";
-    };
-
-    users.groups.mautrix-discord = { };
-
-    services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      settings.app_service_config_files = [ registrationFile ];
-    };
-
-    systemd.tmpfiles.rules = [
-      "d ${cfg.dataDir} 770 mautrix-discord mautrix-discord -"
-    ];
-
-    systemd.services = {
-      matrix-synapse = lib.mkIf cfg.registerToSynapse {
-        serviceConfig.SupplementaryGroups = [
-          "mautrix-discord"
-        ];
-        # Make synapse depend on the registration service when auto-registering
-        wants = [ "mautrix-discord-registration.service" ];
-        after = [ "mautrix-discord-registration.service" ];
-      };
-
-      mautrix-discord-registration = {
-        description = "Mautrix-Discord registration generation service";
-
-        wantedBy = lib.mkIf cfg.registerToSynapse [ "multi-user.target" ];
-        before = lib.mkIf cfg.registerToSynapse [ "matrix-synapse.service" ];
-
-        path = [
-          pkgs.yq
-          pkgs.envsubst
-          cfg.package
-        ];
-
-        script = ''
-          # substitute the settings file by environment variables
-          # in this case read from EnvironmentFile
-          rm -f '${settingsFile}'
-          old_umask=$(umask)
-          umask 0177
-
-          envsubst -o '${settingsFile}' -i '${settingsFileUnformatted}'
-
-          # Check if config has tokens or uses defaults
-          as_token=$(yq -r '.appservice.as_token' '${settingsFile}')
-          hs_token=$(yq -r '.appservice.hs_token' '${settingsFile}')
-          config_has_tokens=$([[ "$as_token" != "${default_token}" && "$as_token" != "null" && "$hs_token" != "${default_token}" && "$hs_token" != "null" ]] && echo "true" || echo "false")
-
-          if [[ -f '${registrationFile}' ]]; then
-            registration_exists="true"
-          else
-            registration_exists="false"
-          fi
-
-          echo "Config has tokens: $config_has_tokens, Registration exists: $registration_exists"
-
-          # If config has default tokens but registration exists, restore tokens from registration
-          if [[ $config_has_tokens == "false" && $registration_exists == "true" ]]; then
-            echo "Restoring tokens from existing registration"
-            yq -sY '.[0].appservice.as_token = .[1].as_token | .[0].appservice.hs_token = .[1].hs_token | .[0]' \
-              '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
-            mv '${settingsFile}.tmp' '${settingsFile}'
-          fi
-
-          # If config has default tokens and no registration exists, generate new tokens
-          if [[ $config_has_tokens == "false" && $registration_exists == "false" ]]; then
-            echo "Generating new tokens for first-time setup"
-            # Generate random tokens (64 character alphanumeric strings)
-            new_as_token=$(LC_ALL=C tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 64)
-            new_hs_token=$(LC_ALL=C tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 64)
-
-            # Save generated tokens to config
-            yq -Y ".appservice.as_token = \"$new_as_token\" | .appservice.hs_token = \"$new_hs_token\"" \
-              '${settingsFile}' > '${settingsFile}.tmp'
-            mv '${settingsFile}.tmp' '${settingsFile}'
-
-            # Verify tokens were replaced
-            if [[ $(yq -r '.appservice.as_token' '${settingsFile}') == "${default_token}" ]]; then
-              echo "ERROR: Failed to replace default tokens"
-              exit 1
-            fi
-            echo "Successfully generated and saved new tokens"
-          fi
-
-          # Generate registration file with tokens from config
-          cp '${settingsFile}' '${settingsFile}.tmp'
-          echo "Generating registration file"
-          mautrix-discord --generate-registration --config='${settingsFile}.tmp' --registration='${registrationFile}'
-          rm '${settingsFile}.tmp'
-
-          # Ensure registration file has the same tokens as config (mautrix-discord may regenerate them)
-          yq -sY '.[1].as_token = .[0].appservice.as_token | .[1].hs_token = .[0].appservice.hs_token | .[1]' \
-            '${settingsFile}' '${registrationFile}' > '${registrationFile}.tmp'
-          mv '${registrationFile}.tmp' '${registrationFile}'
-
-          # Application services should not be rate limited by default.
-          yq -Y '.rate_limited = false' '${registrationFile}' > '${registrationFile}.tmp'
-          mv '${registrationFile}.tmp' '${registrationFile}'
-
-          umask $old_umask
-          chmod 640 '${registrationFile}'
-        '';
-
-        serviceConfig = {
-          Type = "oneshot";
-          RemainAfterExit = true;
-          UMask = "027";
-
-          User = "mautrix-discord";
-          Group = "mautrix-discord";
-
-          SystemCallFilter = [ "@system-service" ];
-
-          ProtectSystem = "strict";
-          ProtectHome = true;
-
-          ReadWritePaths = [ dataDir ];
-          StateDirectory = "mautrix-discord";
-          EnvironmentFile = cfg.environmentFile;
+  imports = [
+    (common.mkBridge {
+      nixosConfig = config;
+      name = "discord";
+      schema = "legacy";
+      description = "Mautrix-Discord, a Matrix-Discord puppeting/relaybot bridge";
+      extraPackages = [ pkgs.lottieconverter ];
+      defaultSettings = {
+        appservice = {
+          hostname = "0.0.0.0";
+          port = 29334;
+          id = "discord";
+          database.type = "sqlite3";
+          bot = {
+            username = "discordbot";
+            displayname = "Discord bridge bot";
+            avatar = "mxc://maunium.net/nIdEykemnwdisvHbpxflpDlC";
+          };
         };
-
-        restartTriggers = [ settingsFileUnformatted ];
+        bridge.permissions."*" = "relay";
       };
+      settingsDescription = ''
+        {file}`config.yaml` configuration as a Nix attribute set.
 
-      mautrix-discord = {
-        description = "Mautrix-Discord, a Matrix-Discord puppeting/relaybot bridge";
-
-        wantedBy = [ "multi-user.target" ];
-        wants = [ "network-online.target" ] ++ serviceDependencies;
-        after = [ "network-online.target" ] ++ serviceDependencies;
-        path = [
-          pkgs.lottieconverter
-          pkgs.ffmpeg-headless
-        ];
+        Configuration options should match those described in
+        [example-config.yaml](https://github.com/mautrix/discord/blob/main/example-config.yaml).
 
-        serviceConfig = {
-          Type = "simple";
-          User = "mautrix-discord";
-          Group = "mautrix-discord";
-          PrivateUsers = true;
-          Restart = "on-failure";
-          RestartSec = 30;
-          WorkingDirectory = dataDir;
-          ExecStart = ''
-            ${lib.getExe cfg.package} \
-              --config='${settingsFile}'
-          '';
-          EnvironmentFile = cfg.environmentFile;
-
-          ProtectSystem = "strict";
-          ProtectHome = true;
-          ProtectKernelTunables = true;
-          ProtectKernelModules = true;
-          ProtectControlGroups = true;
-          PrivateDevices = true;
-          PrivateTmp = true;
-          RestrictSUIDSGID = true;
-          RestrictRealtime = true;
-          LockPersonality = true;
-          ProtectKernelLogs = true;
-          ProtectHostname = true;
-          ProtectClock = true;
-
-          UMask = "027";
-
-          SystemCallArchitectures = "native";
-          SystemCallErrorNumber = "EPERM";
-          SystemCallFilter = "@system-service";
-          ReadWritePaths = [ cfg.dataDir ];
-        };
-
-        restartTriggers = [ settingsFileUnformatted ];
-      };
-    };
-
-  };
+        Secret tokens should be specified using {option}`environmentFiles`
+        instead of this world-readable attribute set.
+      '';
+      settingsExample = lib.literalExpression ''
+        {
+          homeserver = {
+            address = "http://localhost:8008";
+            domain = "example.com";
+          };
+
+          bridge.permissions = {
+            "example.com" = "user";
+            "@admin:example.com" = "admin";
+          };
+        }
+      '';
+      settingsDefaultText = lib.literalMD ''
+        Default SQLite database under `dataDir`, appservice listening on
+        `0.0.0.0:29334` (`http://127.0.0.1:<port>`), stdout logging, and
+        `bridge.permissions."*" = "relay"`.
+      '';
+    })
+  ];
 
   meta = {
+    doc = ./discord.md;
     maintainers = with lib.maintainers; [
       mistyttm
     ];
-    doc = ./discord.md;
   };
 }
diff --git a/nixos/modules/services/matrix/mautrix/mautrix.md b/nixos/modules/services/matrix/mautrix/mautrix.md
new file mode 100644
index 000000000000..10a9e2dac59c
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/mautrix.md
@@ -0,0 +1,73 @@
+# Shared Mautrix module helper
+
+Each single-service bridge is a regular NixOS module that imports the module
+returned by `mkBridge`. This example uses the WhatsApp package with a minimal
+set of bridge-specific defaults:
+
+```nix
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  common = import ./common.nix { inherit lib pkgs; };
+in
+{
+  imports = [
+    (common.mkBridge {
+      nixosConfig = config;
+      name = "whatsapp";
+      description = "Mautrix-WhatsApp bridge";
+      defaultSettings = {
+        appservice = {
+          port = 29318;
+          id = "whatsapp";
+          bot.username = "whatsappbot";
+          username_template = "whatsapp_{{.}}";
+        };
+        bridge.permissions."example.org" = "user";
+      };
+      settingsDescription = "Configuration for Mautrix-WhatsApp.";
+    })
+  ];
+
+  meta.maintainers = [ ];
+}
+```
+
+`mkBridge` declares `services.mautrix-<name>` and configures its units when
+enabled. Keep bridge-specific defaults, package selection, and documentation in
+the bridge module. The helper uses the `bridgev2` configuration schema unless
+overridden; Discord uses the older schema.
+
+To add an option specific to one bridge, declare it next to `imports` in the
+bridge's own module, as with any other NixOS module:
+
+```nix
+{
+  imports = [
+    (common.mkBridge {
+      # ...
+    })
+  ];
+
+  options.services.mautrix-whatsapp.enableFullHistorySync = lib.mkEnableOption "requesting a full history sync from WhatsApp";
+
+  config.services.mautrix-whatsapp.settings.network.history_sync.request_full_sync =
+    lib.mkDefault config.services.mautrix-whatsapp.enableFullHistorySync;
+}
+```
+
+For multiple instances, see `meta.nix`. Use `mkBridgeOptions` to declare
+options in each instance submodule, then pass the enabled instances to
+`mkBridgesConfig`. Give each instance its own `serviceName` so that its units,
+users, and default state directory are distinct.
+
+The registration unit expands environment references in setting values,
+generates the appservice registration, and preserves existing tokens unless
+configured replacements take precedence. The bridge reads the resulting
+runtime configuration. For local Synapse integration, the helper orders
+registration before Synapse startup and grants Synapse access through the
+registration group rather than the bridge's data group.
diff --git a/nixos/modules/services/matrix/mautrix/meta.nix b/nixos/modules/services/matrix/mautrix/meta.nix
index 9525ba2a2ed5..3a608ff9405f 100644
--- a/nixos/modules/services/matrix/mautrix/meta.nix
+++ b/nixos/modules/services/matrix/mautrix/meta.nix
@@ -1,621 +1,242 @@
 {
   config,
-  pkgs,
   lib,
+  pkgs,
   ...
 }:
-
 let
-  settingsFormat = pkgs.formats.yaml { };
-
-  upperConfig = config;
-  cfg = config.services.mautrix-meta;
-  upperCfg = cfg;
-
-  fullDataDir = cfg: "/var/lib/${cfg.dataDir}";
-
-  settingsFile = cfg: "${fullDataDir cfg}/config.yaml";
-  settingsFileUnsubstituted = cfg: settingsFormat.generate "mautrix-meta-config.yaml" cfg.settings;
+  nixosConfig = config;
+  upperCfg = config.services.mautrix-meta;
+  common = import ./common.nix { inherit lib pkgs; };
 
   metaName = name: "mautrix-meta-${name}";
-  packageName = network: if network == "instagram" then "mautrix-instagram" else "mautrix-meta";
+  executableForMode = mode: if mode == "instagram" then "mautrix-instagram" else "mautrix-meta";
+  instanceBase = name: {
+    inherit nixosConfig name;
+    serviceName = metaName name;
+    registrationName = "meta";
+    secretPrefix = "META";
+  };
 
-  enabledInstances = lib.filterAttrs (
-    name: config: config.enable
-  ) config.services.mautrix-meta.instances;
-  registerToSynapseInstances = lib.filterAttrs (
-    name: config: config.enable && config.registerToSynapse
-  ) config.services.mautrix-meta.instances;
+  enabledInstances = lib.filterAttrs (_: instance: instance.enable) upperCfg.instances;
 in
 {
-  options = {
-    services.mautrix-meta = {
-
-      package = lib.mkPackageOption pkgs "mautrix-meta" { };
-
-      instances = lib.mkOption {
-        type = lib.types.attrsOf (
-          lib.types.submodule (
-            { config, name, ... }:
-            {
-
-              options = {
-
-                enable = lib.mkEnableOption "Mautrix-Meta, a Matrix <-> Facebook and Matrix <-> Instagram hybrid puppeting/relaybot bridge";
-
-                dataDir = lib.mkOption {
-                  type = lib.types.str;
-                  default = metaName name;
-                  description = ''
-                    Path to the directory with database, registration, and other data for the bridge service.
-                    This path is relative to `/var/lib`, it cannot start with `../` (it cannot be outside of `/var/lib`).
-                  '';
-                };
-
-                registrationFile = lib.mkOption {
-                  type = lib.types.path;
-                  readOnly = true;
-                  description = ''
-                    Path to the yaml registration file of the appservice.
-                  '';
-                };
-
-                registerToSynapse = lib.mkOption {
-                  type = lib.types.bool;
-                  default = true;
-                  description = ''
-                    Whether to add registration file to `services.matrix-synapse.settings.app_service_config_files` and
-                    make Synapse wait for registration service.
-                  '';
+  options.services.mautrix-meta = {
+    package = lib.mkPackageOption pkgs "mautrix-meta" { };
+
+    instances = lib.mkOption {
+      default = { };
+      type = lib.types.attrsOf (
+        lib.types.submodule (
+          { name, config, ... }:
+          {
+            options = common.mkBridgeOptions (
+              instanceBase name
+              // {
+                bridgeCfg = config;
+                description = "Mautrix-Meta, a Matrix <-> Facebook and Matrix <-> Instagram hybrid puppeting/relaybot bridge";
+                packageOption = lib.mkOption {
+                  type = lib.types.package;
+                  default = upperCfg.package;
+                  defaultText = lib.literalExpression "config.services.mautrix-meta.package";
+                  description = "The Mautrix-Meta package to use for this instance.";
                 };
-
-                settings = lib.mkOption rec {
-                  apply = lib.recursiveUpdate default;
-                  inherit (settingsFormat) type;
-                  default = {
-                    homeserver = {
-                      software = "standard";
-
-                      domain = "";
-                      address = "";
-                    };
-
-                    appservice = {
-                      id = "";
-
-                      bot = {
-                        username = "";
-                      };
-
-                      hostname = "localhost";
-                      port = 29319;
-                      address = "http://${config.settings.appservice.hostname}:${toString config.settings.appservice.port}";
-                    };
-
-                    bridge = {
-                      permissions = { };
-                    };
-
-                    database = {
-                      type = "sqlite3-fk-wal";
-                      uri = "file:${fullDataDir config}/mautrix-meta.db?_txlock=immediate";
-                    };
-
-                    # Enable encryption by default to make the bridge more secure
-                    encryption = {
-                      allow = true;
-                      default = true;
-                      require = true;
-
-                      # Recommended options from mautrix documentation
-                      # for additional security.
-                      delete_keys = {
-                        dont_store_outbound = true;
-                        ratchet_on_decrypt = true;
-                        delete_fully_used_on_decrypt = true;
-                        delete_prev_on_new_session = true;
-                        delete_on_device_delete = true;
-                        periodically_delete_expired = true;
-                        delete_outdated_inbound = true;
-                      };
-
-                      # TODO: This effectively disables encryption. But this is the value provided when a <0.4 config is migrated. Changing it will corrupt the database.
-                      # https://github.com/mautrix/meta/blob/f5440b05aac125b4c95b1af85635a717cbc6dd0e/cmd/mautrix-meta/legacymigrate.go#L24
-                      # If you wish to encrypt the local database you should set this to an environment variable substitution and reset the bridge or somehow migrate the DB.
-                      pickle_key = "mautrix.bridge.e2ee";
-
-                      verification_levels = {
-                        receive = "cross-signed-tofu";
-                        send = "cross-signed-tofu";
-                        share = "cross-signed-tofu";
-                      };
-                    };
-
-                    logging = {
-                      min_level = "info";
-                      writers = lib.singleton {
-                        type = "stdout";
-                        format = "pretty-colored";
-                        time_format = " ";
-                      };
+                defaultDataDir = "/var/lib/${metaName name}";
+                defaultDataDirText = lib.literalExpression ''"/var/lib/mautrix-meta-''${name}"'';
+                allowRelativeDataDir = true;
+                defaultSettings = {
+                  homeserver.software = "standard";
+                  network.mode = "";
+                  bridge.permissions = { };
+                  appservice = {
+                    id = "";
+                    port = 29319;
+                    bot.username = "";
+                  };
+                  # Enable encryption by default to make the bridge more secure.
+                  encryption = {
+                    allow = true;
+                    default = true;
+                    require = true;
+                    # Retain the legacy migration key: changing it makes existing databases unreadable.
+                    # For new installations, override this with a random key via environmentFiles.
+                    pickle_key = "mautrix.bridge.e2ee";
+                    delete_keys = {
+                      dont_store_outbound = true;
+                      ratchet_on_decrypt = true;
+                      delete_fully_used_on_decrypt = true;
+                      delete_prev_on_new_session = true;
+                      delete_on_device_delete = true;
+                      periodically_delete_expired = true;
+                      delete_outdated_inbound = true;
                     };
-
-                    network = {
-                      mode = "";
+                    verification_levels = {
+                      receive = "cross-signed-tofu";
+                      send = "cross-signed-tofu";
+                      share = "cross-signed-tofu";
                     };
                   };
-                  defaultText = ''
-                    {
-                      homeserver = {
-                        software = "standard";
-                        address = "https://''${config.settings.homeserver.domain}";
-                      };
-
-                      appservice = {
-                        database = {
-                          type = "sqlite3-fk-wal";
-                          uri = "file:''${fullDataDir config}/mautrix-meta.db?_txlock=immediate";
-                        };
-
-                        hostname = "localhost";
-                        port = 29319;
-                        address = "http://''${config.settings.appservice.hostname}:''${toString config.settings.appservice.port}";
-                      };
-
-                      bridge = {
-                        # Require encryption by default to make the bridge more secure
-                        encryption = {
-                          allow = true;
-                          default = true;
-                          require = true;
-
-                          # Recommended options from mautrix documentation
-                          # for optimal security.
-                          delete_keys = {
-                            dont_store_outbound = true;
-                            ratchet_on_decrypt = true;
-                            delete_fully_used_on_decrypt = true;
-                            delete_prev_on_new_session = true;
-                            delete_on_device_delete = true;
-                            periodically_delete_expired = true;
-                            delete_outdated_inbound = true;
-                          };
-
-                          verification_levels = {
-                            receive = "cross-signed-tofu";
-                            send = "cross-signed-tofu";
-                            share = "cross-signed-tofu";
-                          };
-                        };
-                      };
-
-                      logging = {
-                        min_level = "info";
-                        writers = lib.singleton {
-                          type = "stdout";
-                          format = "pretty-colored";
-                          time_format = " ";
-                        };
-                      };
-                    };
-                  '';
-                  description = ''
-                    {file}`config.yaml` configuration as a Nix attribute set.
-                    Configuration options should match those described in the example configuration.
-                    Get an example configuration by executing one of those commands
-                      - `mautrix-meta -c example.yaml --generate-example-config`
-                      - `mautrix-instagram -c example.yaml --generate-example-config`
-
-                    Secret tokens should be specified using {option}`environmentFile`
-                    instead
-                  '';
                 };
-
-                environmentFile = lib.mkOption {
-                  type = lib.types.nullOr lib.types.path;
-                  default = null;
-                  description = ''
-                    File containing environment variables to substitute when copying the configuration
-                    out of Nix store to the `services.mautrix-meta.dataDir`.
-
-                    Can be used for storing the secrets without making them available in the Nix store.
-
-                    For example, you can set `services.mautrix-meta.settings.appservice.as_token = "$MAUTRIX_META_APPSERVICE_AS_TOKEN"`
-                    and then specify `MAUTRIX_META_APPSERVICE_AS_TOKEN="{token}"` in the environment file.
-                    This value will get substituted into the configuration file as as token.
-                  '';
-                };
-
-                serviceDependencies = lib.mkOption {
-                  type = lib.types.listOf lib.types.str;
-                  default = [
-                    config.registrationServiceUnit
-                  ]
-                  ++ (lib.lists.optional upperConfig.services.matrix-synapse.enable upperConfig.services.matrix-synapse.serviceUnit)
-                  ++ (lib.lists.optional upperConfig.services.matrix-conduit.enable "matrix-conduit.service")
-                  ++ (lib.lists.optional upperConfig.services.dendrite.enable "dendrite.service");
-
-                  defaultText = ''
-                    [ config.registrationServiceUnit ] ++
-                    (lib.lists.optional upperConfig.services.matrix-synapse.enable upperConfig.services.matrix-synapse.serviceUnit) ++
-                    (lib.lists.optional upperConfig.services.matrix-conduit.enable "matrix-conduit.service") ++
-                    (lib.lists.optional upperConfig.services.dendrite.enable "dendrite.service");
-                  '';
-                  description = ''
-                    List of Systemd services to require and wait for when starting the application service.
-                  '';
-                };
-
-                serviceUnit = lib.mkOption {
-                  type = lib.types.str;
-                  readOnly = true;
-                  description = ''
-                    The systemd unit (a service or a target) for other services to depend on if they
-                    need to be started after matrix-synapse.
-
-                    This option is useful as the actual parent unit for all matrix-synapse processes
-                    changes when configuring workers.
-                  '';
-                };
-
-                registrationServiceUnit = lib.mkOption {
-                  type = lib.types.str;
-                  readOnly = true;
-                  description = ''
-                    The registration service that generates the registration file.
-
-                    Systemd unit (a service or a target) for other services to depend on if they
-                    need to be started after mautrix-meta registration service.
-
-                    This option is useful as the actual parent unit for all matrix-synapse processes
-                    changes when configuring workers.
-                  '';
-                };
-              };
-
-              config = {
-                serviceUnit = (metaName name) + ".service";
-                registrationServiceUnit = (metaName name) + "-registration.service";
-                registrationFile = (fullDataDir config) + "/meta-registration.yaml";
-              };
-            }
-          )
-        );
-
-        description = ''
-          Configuration of multiple `mautrix-meta` instances.
-          `services.mautrix-meta.instances.facebook` and `services.mautrix-meta.instances.instagram`
-          come preconfigured with network.mode, appservice.id, bot username, display name and avatar.
-        '';
-
-        example = ''
-          {
-            facebook = {
-              enable = true;
-              settings = {
-                homeserver.domain = "example.com";
-              };
+                settingsDescription = ''
+                  {file}`config.yaml` configuration as a Nix attribute set.
+                  Configuration options should match those described in the example configuration.
+                  Get an example configuration by executing one of:
+                    - `mautrix-meta -c example.yaml --generate-example-config`
+                    - `mautrix-instagram -c example.yaml --generate-example-config`
+
+                  Secret tokens should be specified using {option}`environmentFiles`
+                  instead of this world-readable attribute set.
+                '';
+                settingsDefaultText = lib.literalMD ''
+                  Default `sqlite3-fk-wal` database under `dataDir`, appservice listening on
+                  `127.0.0.1` (port `29321` for `facebook`, `29320` for `instagram`, `29319`
+                  otherwise), encryption enabled by default, and stdout logging.
+                '';
+              }
+            );
+
+            config.settings.homeserver = lib.mkIf config.enable (common.defaultHomeserverSettings nixosConfig);
+          }
+        )
+      );
+      description = ''
+        Configuration of multiple `mautrix-meta` instances.
+        `services.mautrix-meta.instances.facebook` and `services.mautrix-meta.instances.instagram`
+        come preconfigured with `network.mode`, `appservice.id`, port, bot username,
+        display name, and avatar.
+      '';
+      example = lib.literalExpression ''
+        {
+          facebook = {
+            enable = true;
+            settings = {
+              homeserver.domain = "example.com";
+              bridge.permissions."@admin:example.com" = "admin";
             };
+          };
 
-            instagram = {
-              enable = true;
-              settings = {
-                homeserver.domain = "example.com";
-              };
+          instagram = {
+            enable = true;
+            settings = {
+              homeserver.domain = "example.com";
+              bridge.permissions."@admin:example.com" = "admin";
             };
+          };
 
-            messenger = {
-              enable = true;
-              settings = {
-                network.mode = "messenger";
-                homeserver.domain = "example.com";
-                appservice = {
-                  id = "messenger";
-                  bot = {
-                    username = "messengerbot";
-                    displayname = "Messenger bridge bot";
-                    avatar = "mxc://maunium.net/ygtkteZsXnGJLJHRchUwYWak";
-                  };
+          messenger = {
+            enable = true;
+            settings = {
+              network.mode = "messenger";
+              homeserver.domain = "example.com";
+              bridge.permissions."@admin:example.com" = "admin";
+              appservice = {
+                id = "messenger";
+                bot = {
+                  username = "messengerbot";
+                  displayname = "Messenger bridge bot";
+                  avatar = "mxc://maunium.net/ygtkteZsXnGJLJHRchUwYWak";
                 };
               };
             };
-          }
-        '';
-      };
+          };
+        }
+      '';
     };
   };
 
   config = lib.mkMerge [
-    (lib.mkIf (enabledInstances != { }) {
-      assertions = lib.mkMerge (
-        lib.attrValues (
-          lib.mapAttrs (name: cfg: [
-            {
-              assertion = cfg.settings.homeserver.domain != "" && cfg.settings.homeserver.address != "";
-              message = ''
-                The options with information about the homeserver:
-                `services.mautrix-meta.instances.${name}.settings.homeserver.domain` and
-                `services.mautrix-meta.instances.${name}.settings.homeserver.address` have to be set.
-              '';
-            }
-            {
-              assertion = builtins.elem cfg.settings.network.mode [
-                "facebook"
-                "facebook-tor"
-                "messenger"
-                "instagram"
+    (lib.mkIf (enabledInstances != { }) (
+      lib.mkMerge [
+        (common.mkBridgesConfig (
+          lib.mapAttrsToList (
+            name: instanceCfg:
+            instanceBase name
+            // {
+              bridgeCfg = instanceCfg;
+              executable = executableForMode instanceCfg.settings.network.mode;
+              description = "Mautrix-Meta bridge (${name})";
+              optionPath = "services.mautrix-meta.instances.${name}";
+              memoryDenyWriteExecute = true;
+              extraAssertions = [
+                {
+                  assertion = builtins.elem instanceCfg.settings.network.mode [
+                    "facebook"
+                    "facebook-tor"
+                    "messenger"
+                    "instagram"
+                  ];
+                  message = ''
+                    The option `services.mautrix-meta.instances.${name}.settings.network.mode` has to be set
+                    to one of: facebook, facebook-tor, messenger, instagram.
+                  '';
+                }
+                {
+                  assertion = instanceCfg.settings.appservice.id or "" != "";
+                  message = "The option `services.mautrix-meta.instances.${name}.settings.appservice.id` has to be set.";
+                }
+                {
+                  assertion = instanceCfg.settings.appservice.bot.username or "" != "";
+                  message = "The option `services.mautrix-meta.instances.${name}.settings.appservice.bot.username` has to be set.";
+                }
+                {
+                  assertion = !(instanceCfg.settings ? bridge.disable_xma);
+                  message = "services.mautrix-meta.instances.${name}: 'bridge.disable_xma' has been moved to 'network.disable_xma_always'.";
+                }
+                {
+                  assertion = !(instanceCfg.settings ? bridge.displayname_template);
+                  message = "services.mautrix-meta.instances.${name}: 'bridge.displayname_template' has been moved to 'network.displayname_template'.";
+                }
+                {
+                  assertion = !(instanceCfg.settings ? meta);
+                  message = "services.mautrix-meta.instances.${name}: 'meta' has been moved to 'network'.";
+                }
               ];
-              message = ''
-                The option `services.mautrix-meta.instances.${name}.settings.network.mode` has to be set
-                to one of: facebook, facebook-tor, messenger, instagram.
-                This configures the mode of the bridge.
-              '';
             }
-            {
-              assertion = cfg.settings.bridge.permissions != { };
-              message = ''
-                The option `services.mautrix-meta.instances.${name}.settings.bridge.permissions` has to be set.
-              '';
-            }
-            {
-              assertion = cfg.settings.appservice.id != "";
-              message = ''
-                The option `services.mautrix-meta.instances.${name}.settings.appservice.id` has to be set.
-              '';
-            }
-            {
-              assertion = cfg.settings.appservice.bot.username != "";
-              message = ''
-                The option `services.mautrix-meta.instances.${name}.settings.appservice.bot.username` has to be set.
-              '';
-            }
-            {
-              assertion = !(cfg.settings ? bridge.disable_xma);
-              message = ''
-                The option `bridge.disable_xma` has been moved to `network.disable_xma_always`. Please [migrate your configuration](https://github.com/mautrix/meta/releases/tag/v0.4.0). You may wish to use [the auto-migration code](https://github.com/mautrix/meta/blob/f5440b05aac125b4c95b1af85635a717cbc6dd0e/cmd/mautrix-meta/legacymigrate.go#L23) for reference.
-              '';
-            }
-            {
-              assertion = !(cfg.settings ? bridge.displayname_template);
-              message = ''
-                The option `bridge.displayname_template` has been moved to `network.displayname_template`. Please [migrate your configuration](https://github.com/mautrix/meta/releases/tag/v0.4.0). You may wish to use [the auto-migration code](https://github.com/mautrix/meta/blob/f5440b05aac125b4c95b1af85635a717cbc6dd0e/cmd/mautrix-meta/legacymigrate.go#L23) for reference.
-              '';
-            }
-            {
-              assertion = !(cfg.settings ? meta);
-              message = ''
-                The options in `meta` have been moved to `network`. Please [migrate your configuration](https://github.com/mautrix/meta/releases/tag/v0.4.0). You may wish to use [the auto-migration code](https://github.com/mautrix/meta/blob/f5440b05aac125b4c95b1af85635a717cbc6dd0e/cmd/mautrix-meta/legacymigrate.go#L23) for reference.
-              '';
-            }
-          ]) enabledInstances
-        )
-      );
-
-      users.users = lib.mapAttrs' (
-        name: cfg:
-        lib.nameValuePair "mautrix-meta-${name}" {
-          isSystemUser = true;
-          group = "mautrix-meta";
-          extraGroups = [ "mautrix-meta-registration" ];
-          description = "Mautrix-Meta-${name} bridge user";
-        }
-      ) enabledInstances;
-
-      users.groups.mautrix-meta = { };
-      users.groups.mautrix-meta-registration = {
-        members = lib.lists.optional config.services.matrix-synapse.enable "matrix-synapse";
-      };
-
-      services.matrix-synapse = lib.mkIf (config.services.matrix-synapse.enable) (
-        let
-          registrationFiles = lib.attrValues (
-            lib.mapAttrs (name: cfg: cfg.registrationFile) registerToSynapseInstances
-          );
-        in
+          ) enabledInstances
+        ))
         {
-          settings.app_service_config_files = registrationFiles;
-        }
-      );
-
-      systemd.services = lib.mkMerge [
-        {
-          matrix-synapse = lib.mkIf (config.services.matrix-synapse.enable) (
-            let
-              registrationServices = lib.attrValues (
-                lib.mapAttrs (name: cfg: cfg.registrationServiceUnit) registerToSynapseInstances
-              );
-            in
+          assertions = [
             {
-              wants = registrationServices;
-              after = registrationServices;
+              assertion =
+                lib.length (
+                  lib.unique (lib.mapAttrsToList (_: i: common.resolveDataDir i.dataDir) enabledInstances)
+                ) == lib.length (builtins.attrNames enabledInstances);
+              message = "services.mautrix-meta.instances must have separate data directories.";
             }
-          );
+          ];
         }
-
-        (lib.mapAttrs' (
-          name: cfg:
-          lib.nameValuePair "${metaName name}-registration" {
-            description = "Mautrix-Meta registration generation service - ${metaName name}";
-
-            path = [
-              pkgs.yq
-              pkgs.envsubst
-              upperCfg.package
-            ];
-
-            script = ''
-              # substitute the settings file by environment variables
-              # in this case read from EnvironmentFile
-              rm -f '${settingsFile cfg}'
-              old_umask=$(umask)
-              umask 0177
-              envsubst \
-                -o '${settingsFile cfg}' \
-                -i '${settingsFileUnsubstituted cfg}'
-
-              config_has_tokens=$(yq '.appservice | has("as_token") and has("hs_token")' '${settingsFile cfg}')
-              registration_already_exists=$([[ -f '${cfg.registrationFile}' ]] && echo "true" || echo "false")
-
-              echo "There are tokens in the config: $config_has_tokens"
-              echo "Registration already existed: $registration_already_exists"
-
-              # tokens not configured from config/environment file, and registration file
-              # is already generated, override tokens in config to make sure they are not lost
-              if [[ $config_has_tokens == "false" && $registration_already_exists == "true" ]]; then
-                echo "Copying as_token, hs_token from registration into configuration"
-                yq -sY '.[0].appservice.as_token = .[1].as_token
-                  | .[0].appservice.hs_token = .[1].hs_token
-                  | .[0]' '${settingsFile cfg}' '${cfg.registrationFile}' \
-                  > '${settingsFile cfg}.tmp'
-                mv '${settingsFile cfg}.tmp' '${settingsFile cfg}'
-              fi
-
-              # make sure --generate-registration does not affect config.yaml
-              cp '${settingsFile cfg}' '${settingsFile cfg}.tmp'
-
-              echo "Generating registration file"
-              ${lib.getExe' upperCfg.package (packageName cfg.settings.network.mode)} \
-                --generate-registration \
-                --config='${settingsFile cfg}.tmp' \
-                --registration='${cfg.registrationFile}'
-
-              rm '${settingsFile cfg}.tmp'
-
-              # no tokens configured, and new were just generated by generate registration for first time
-              if [[ $config_has_tokens == "false" && $registration_already_exists == "false" ]]; then
-                echo "Copying newly generated as_token, hs_token from registration into configuration"
-                yq -sY '.[0].appservice.as_token = .[1].as_token
-                  | .[0].appservice.hs_token = .[1].hs_token
-                  | .[0]' '${settingsFile cfg}' '${cfg.registrationFile}' \
-                  > '${settingsFile cfg}.tmp'
-                mv '${settingsFile cfg}.tmp' '${settingsFile cfg}'
-              fi
-
-              # Make sure correct tokens are in the registration file
-              if [[ $config_has_tokens == "true" || $registration_already_exists == "true" ]]; then
-                echo "Copying as_token, hs_token from configuration to the registration file"
-                yq -sY '.[1].as_token = .[0].appservice.as_token
-                  | .[1].hs_token = .[0].appservice.hs_token
-                  | .[1]' '${settingsFile cfg}' '${cfg.registrationFile}' \
-                  > '${cfg.registrationFile}.tmp'
-                mv '${cfg.registrationFile}.tmp' '${cfg.registrationFile}'
-              fi
-
-              umask $old_umask
-
-              chown :mautrix-meta-registration '${cfg.registrationFile}'
-              chmod 640 '${cfg.registrationFile}'
-            '';
-
-            serviceConfig = {
-              Type = "oneshot";
-              UMask = "0027";
-
-              User = "mautrix-meta-${name}";
-              Group = "mautrix-meta";
-
-              SystemCallFilter = [ "@system-service" ];
-
-              ProtectSystem = "strict";
-              ProtectHome = true;
-
-              ReadWritePaths = fullDataDir cfg;
-              StateDirectory = cfg.dataDir;
-              EnvironmentFile = cfg.environmentFile;
-            };
-
-            restartTriggers = [ (settingsFileUnsubstituted cfg) ];
-          }
-        ) enabledInstances)
-
-        (lib.mapAttrs' (
-          name: cfg:
-          lib.nameValuePair "${metaName name}" {
-            description = "Mautrix-Meta bridge - ${metaName name}";
-            wantedBy = [ "multi-user.target" ];
-            wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
-            after = [ "network-online.target" ] ++ cfg.serviceDependencies;
-
-            serviceConfig = {
-              Type = "simple";
-
-              User = "mautrix-meta-${name}";
-              Group = "mautrix-meta";
-              PrivateUsers = true;
-
-              LockPersonality = true;
-              MemoryDenyWriteExecute = true;
-              NoNewPrivileges = true;
-              PrivateDevices = true;
-              PrivateTmp = true;
-              ProtectClock = true;
-              ProtectControlGroups = true;
-              ProtectHome = true;
-              ProtectHostname = true;
-              ProtectKernelLogs = true;
-              ProtectKernelModules = true;
-              ProtectKernelTunables = true;
-              ProtectSystem = "strict";
-              Restart = "on-failure";
-              RestartSec = "30s";
-              RestrictRealtime = true;
-              RestrictSUIDSGID = true;
-              SystemCallArchitectures = "native";
-              SystemCallErrorNumber = "EPERM";
-              SystemCallFilter = [ "@system-service" ];
-              UMask = "0027";
-
-              WorkingDirectory = fullDataDir cfg;
-              ReadWritePaths = fullDataDir cfg;
-              StateDirectory = cfg.dataDir;
-              EnvironmentFile = cfg.environmentFile;
-
-              ExecStart = lib.escapeShellArgs [
-                (lib.getExe' upperCfg.package (packageName cfg.settings.network.mode))
-                "--config=${settingsFile cfg}"
-              ];
-            };
-            restartTriggers = [ (settingsFileUnsubstituted cfg) ];
-          }
-        ) enabledInstances)
-      ];
-    })
+      ]
+    ))
     {
       services.mautrix-meta.instances =
         let
           inherit (lib.modules) mkDefault;
         in
         {
-          instagram = {
-            settings = {
-              network.mode = mkDefault "instagram";
-
-              appservice = {
-                id = mkDefault "instagram";
-                port = mkDefault 29320;
-                bot = {
-                  username = mkDefault "instagrambot";
-                  displayname = mkDefault "Instagram bridge bot";
-                  avatar = mkDefault "mxc://maunium.net/JxjlbZUlCPULEeHZSwleUXQv";
-                };
-                username_template = mkDefault "instagram_{{.}}";
+          instagram.settings = {
+            network.mode = mkDefault "instagram";
+            appservice = {
+              id = mkDefault "instagram";
+              port = mkDefault 29320;
+              bot = {
+                username = mkDefault "instagrambot";
+                displayname = mkDefault "Instagram bridge bot";
+                avatar = mkDefault "mxc://maunium.net/JxjlbZUlCPULEeHZSwleUXQv";
               };
+              username_template = mkDefault "instagram_{{.}}";
             };
           };
-          facebook = {
-            settings = {
-              network.mode = mkDefault "facebook";
-
-              appservice = {
-                id = mkDefault "facebook";
-                port = mkDefault 29321;
-                bot = {
-                  username = mkDefault "facebookbot";
-                  displayname = mkDefault "Facebook bridge bot";
-                  avatar = mkDefault "mxc://maunium.net/ygtkteZsXnGJLJHRchUwYWak";
-                };
-                username_template = mkDefault "facebook_{{.}}";
+          facebook.settings = {
+            network.mode = mkDefault "facebook";
+            appservice = {
+              id = mkDefault "facebook";
+              port = mkDefault 29321;
+              bot = {
+                username = mkDefault "facebookbot";
+                displayname = mkDefault "Facebook bridge bot";
+                avatar = mkDefault "mxc://maunium.net/ygtkteZsXnGJLJHRchUwYWak";
               };
+              username_template = mkDefault "facebook_{{.}}";
             };
           };
         };
diff --git a/nixos/modules/services/matrix/mautrix/signal.md b/nixos/modules/services/matrix/mautrix/signal.md
index da65964e1504..a4def661d2fa 100644
--- a/nixos/modules/services/matrix/mautrix/signal.md
+++ b/nixos/modules/services/matrix/mautrix/signal.md
@@ -5,7 +5,7 @@
 ## Configuration {#module-services-mautrix-signal-configuration}
 
 1. Set [](#opt-services.mautrix-signal.enable) to `true`. The service will use
-   SQLite by default.
+   SQLite (`sqlite3-fk-wal`) by default.
 2. To create your configuration check the default configuration for
    [](#opt-services.mautrix-signal.settings). To obtain the complete default
    configuration, run
@@ -13,11 +13,12 @@
 
 ::: {.warning}
 Mautrix-Signal allows for some options like `encryption.pickle_key`,
-`provisioning.shared_secret`, allow the value `generate` to be set.
+`provisioning.shared_secret`, `public_media.signing_key`, and
+`direct_media.server_key` to accept the value `generate`.
 Since the configuration file is regenerated on every start of the
-service, the generated values would be discarded and might break your
-installation. Instead, set those values via
-[](#opt-services.mautrix-signal.environmentFile).
+registration service, generated values would be discarded and might break your
+installation. Instead, set persistent values via
+[](#opt-services.mautrix-signal.environmentFiles).
 :::
 
 ## Migrating from an older configuration {#module-services-mautrix-signal-migrate-configuration}
diff --git a/nixos/modules/services/matrix/mautrix/signal.nix b/nixos/modules/services/matrix/mautrix/signal.nix
index 57bff9a485ac..3926d25b7360 100644
--- a/nixos/modules/services/matrix/mautrix/signal.nix
+++ b/nixos/modules/services/matrix/mautrix/signal.nix
@@ -1,273 +1,84 @@
 {
-  lib,
   config,
+  lib,
   pkgs,
   ...
 }:
 let
-  cfg = config.services.mautrix-signal;
-  dataDir = "/var/lib/mautrix-signal";
-  registrationFile = "${dataDir}/signal-registration.yaml";
-  settingsFile = "${dataDir}/config.yaml";
-  settingsFileUnsubstituted = settingsFormat.generate "mautrix-signal-config-unsubstituted.json" cfg.settings;
-  settingsFormat = pkgs.formats.json { };
-  appservicePort = 29328;
-
-  # to be used with a list of lib.mkIf values
-  optOneOf = lib.lists.findFirst (value: value.condition) (lib.mkIf false null);
-  mkDefaults = lib.mapAttrsRecursive (n: v: lib.mkDefault v);
-  defaultConfig = {
-    network = {
-      displayname_template = "{{or .ProfileName .PhoneNumber \"Unknown user\"}}";
-    };
-    bridge = {
-      command_prefix = "!signal";
-      relay.enabled = true;
-      permissions."*" = "relay";
-    };
-    database = {
-      type = "sqlite3";
-      uri = "file:${dataDir}/mautrix-signal.db?_txlock=immediate";
-    };
-    homeserver.address = "http://localhost:8448";
-    appservice = {
-      hostname = "[::]";
-      port = appservicePort;
-      id = "signal";
-      bot = {
-        username = "signalbot";
-        displayname = "Signal Bridge Bot";
-      };
-      as_token = "";
-      hs_token = "";
-      username_template = "signal_{{.}}";
-    };
-    double_puppet = {
-      servers = { };
-      secrets = { };
-    };
-    # By default, the following keys/secrets are set to `generate`. This would break when the service
-    # is restarted, since the previously generated configuration will be overwritten everytime.
-    # If encryption is enabled, it's recommended to set those keys via `environmentFile`.
-    encryption.pickle_key = "";
-    provisioning.shared_secret = "";
-    public_media.signing_key = "";
-    direct_media.server_key = "";
-    logging = {
-      min_level = "info";
-      writers = lib.singleton {
-        type = "stdout";
-        format = "pretty-colored";
-        time_format = " ";
-      };
-    };
-  };
-
+  common = import ./common.nix { inherit lib pkgs; };
 in
 {
-  options.services.mautrix-signal = {
-    enable = lib.mkEnableOption "mautrix-signal, a Matrix-Signal puppeting bridge";
-
-    package = lib.mkPackageOption pkgs "mautrix-signal" { };
-
-    settings = lib.mkOption {
-      apply = lib.recursiveUpdate defaultConfig;
-      type = settingsFormat.type;
-      default = defaultConfig;
-      description = ''
-        {file}`config.yaml` configuration as a Nix attribute set.
-        Configuration options should match those described in the example configuration.
-        Get an example configuration by executing `mautrix-signal -c example.yaml --generate-example-config`
-        Secret tokens should be specified using {option}`environmentFile`
-        instead of this world-readable attribute set.
-      '';
-      example = {
+  imports = [
+    (common.mkBridge {
+      nixosConfig = config;
+      name = "signal";
+      description = "Mautrix-Signal, a Matrix-Signal puppeting bridge";
+      defaultSettings = {
+        network.displayname_template = "{{or .ProfileName .PhoneNumber \"Unknown user\"}}";
         bridge = {
-          private_chat_portal_meta = true;
-          mute_only_on_create = false;
-          permissions = {
-            "example.com" = "user";
-          };
-        };
-        database = {
-          type = "postgres";
-          uri = "postgresql:///mautrix_signal?host=/run/postgresql";
-        };
-        homeserver = {
-          address = "http://[::1]:8008";
-          domain = "my-domain.tld";
+          command_prefix = "!signal";
+          relay.enabled = true;
+          permissions."*" = "relay";
         };
         appservice = {
+          hostname = "[::]";
+          port = 29328;
           id = "signal";
-          ephemeral_events = false;
-        };
-        matrix.message_status_events = true;
-        provisioning = {
-          shared_secret = "disable";
-        };
-        backfill.enabled = true;
-        encryption = {
-          allow = true;
-          default = true;
-          require = true;
-          pickle_key = "$ENCRYPTION_PICKLE_KEY";
+          bot = {
+            username = "signalbot";
+            displayname = "Signal Bridge Bot";
+          };
+          username_template = "signal_{{.}}";
         };
       };
-    };
-
-    environmentFile = lib.mkOption {
-      type = lib.types.nullOr lib.types.path;
-      default = null;
-      description = ''
-        File containing environment variables to be passed to the mautrix-signal service.
-        If an environment variable `MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET` is set,
-        then its value will be used in the configuration file for the option
-        `double_puppet.secrets` without leaking it to the store, using the configured
-        `homeserver.domain` as key.
-      '';
-    };
-
-    serviceDependencies = lib.mkOption {
-      type = with lib.types; listOf str;
-      default =
-        (lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit)
-        ++ (lib.optional config.services.matrix-conduit.enable "conduit.service");
-      defaultText = lib.literalExpression ''
-        (optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit)
-        ++ (optional config.services.matrix-conduit.enable "conduit.service")
-      '';
-      description = ''
-        List of systemd units to require and wait for when starting the application service.
+      settingsDescription = ''
+        {file}`config.yaml` configuration as a Nix attribute set.
+        Configuration options should match those described in the example configuration.
+        Get an example configuration by executing `mautrix-signal -c example.yaml --generate-example-config`.
+        Secret tokens should be specified using {option}`environmentFiles`
+        instead of this world-readable attribute set.
       '';
-    };
-
-    registerToSynapse = lib.mkOption {
-      type = lib.types.bool;
-      default = config.services.matrix-synapse.enable;
-      defaultText = lib.literalExpression ''
-        config.services.matrix-synapse.enable
+      settingsExample = lib.literalExpression ''
+        {
+          bridge = {
+            private_chat_portal_meta = true;
+            mute_only_on_create = false;
+            permissions = {
+              "example.com" = "user";
+            };
+          };
+          database = {
+            type = "postgres";
+            uri = "postgresql:///mautrix-signal?host=/run/postgresql";
+          };
+          homeserver = {
+            address = "http://[::1]:8008";
+            domain = "my-domain.tld";
+          };
+          appservice = {
+            id = "signal";
+            ephemeral_events = false;
+          };
+          matrix.message_status_events = true;
+          provisioning.shared_secret = "disable";
+          backfill.enabled = true;
+          encryption = {
+            allow = true;
+            default = true;
+            require = true;
+            pickle_key = "$ENCRYPTION_PICKLE_KEY";
+          };
+        }
       '';
-      description = ''
-        Whether to add the bridge's app service registration file to
-        `services.matrix-synapse.settings.app_service_config_files`.
+      settingsDefaultText = lib.literalMD ''
+        Default `sqlite3-fk-wal` database under `dataDir`, appservice listening on
+        `[::]:29328` (`http://127.0.0.1:<port>`), stdout logging, and
+        `bridge.permissions."*" = "relay"`.
       '';
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-
-    users.users.mautrix-signal = {
-      isSystemUser = true;
-      group = "mautrix-signal";
-      home = dataDir;
-      description = "Mautrix-Signal bridge user";
-    };
+    })
+  ];
 
-    users.groups.mautrix-signal = { };
-
-    services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      settings.app_service_config_files = [ registrationFile ];
-    };
-    systemd.services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      serviceConfig.SupplementaryGroups = [ "mautrix-signal" ];
-    };
-
-    # Note: this is defined here to avoid the docs depending on `config`
-    services.mautrix-signal.settings.homeserver = optOneOf (
-      with config.services;
-      [
-        (lib.mkIf matrix-synapse.enable (mkDefaults {
-          domain = matrix-synapse.settings.server_name;
-        }))
-        (lib.mkIf matrix-conduit.enable (mkDefaults {
-          domain = matrix-conduit.settings.global.server_name;
-          address = "http://localhost:${toString matrix-conduit.settings.global.port}";
-        }))
-      ]
-    );
-
-    systemd.services.mautrix-signal = {
-      description = "mautrix-signal, a Matrix-Signal puppeting bridge.";
-
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      after = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      # ffmpeg is required for conversion of voice messages
-      path = [ pkgs.ffmpeg-headless ];
-
-      preStart = ''
-        # substitute the settings file by environment variables
-        # in this case read from EnvironmentFile
-        test -f '${settingsFile}' && rm -f '${settingsFile}'
-        old_umask=$(umask)
-        umask 0177
-        ${pkgs.envsubst}/bin/envsubst \
-          -o '${settingsFile}' \
-          -i '${settingsFileUnsubstituted}'
-        umask $old_umask
-
-        # generate the appservice's registration file if absent
-        if [ ! -f '${registrationFile}' ]; then
-          ${cfg.package}/bin/mautrix-signal \
-            --generate-registration \
-            --config='${settingsFile}' \
-            --registration='${registrationFile}'
-        fi
-        chmod 640 ${registrationFile}
-
-        umask 0177
-        # 1. Overwrite registration tokens in config
-        # 2. If environment variable MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET
-        #    is set, set it as the login shared secret value for the configured
-        #    homeserver domain.
-        ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
-          | .[0].appservice.hs_token = .[1].hs_token
-          | .[0]
-          | if env.MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET then .double_puppet.secrets.[.homeserver.domain] = env.MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET else . end' \
-          '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
-        mv '${settingsFile}.tmp' '${settingsFile}'
-        umask $old_umask
-      '';
-
-      serviceConfig = {
-        User = "mautrix-signal";
-        Group = "mautrix-signal";
-        EnvironmentFile = cfg.environmentFile;
-        StateDirectory = baseNameOf dataDir;
-        WorkingDirectory = dataDir;
-        ExecStart = ''
-          ${cfg.package}/bin/mautrix-signal \
-          --config='${settingsFile}' \
-          --registration='${registrationFile}'
-        '';
-        LockPersonality = true;
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateTmp = true;
-        PrivateUsers = true;
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectSystem = "strict";
-        Restart = "on-failure";
-        RestartSec = "30s";
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallErrorNumber = "EPERM";
-        SystemCallFilter = [ "@system-service" ];
-        Type = "simple";
-        UMask = "0027";
-      };
-      restartTriggers = [ settingsFileUnsubstituted ];
-    };
-  };
   meta = {
-    buildDocsInSandbox = false;
     doc = ./signal.md;
     maintainers = with lib.maintainers; [
       pentane
diff --git a/nixos/modules/services/matrix/mautrix/telegram.md b/nixos/modules/services/matrix/mautrix/telegram.md
index 06d470cb1ae9..f06f0984276e 100644
--- a/nixos/modules/services/matrix/mautrix/telegram.md
+++ b/nixos/modules/services/matrix/mautrix/telegram.md
@@ -36,6 +36,12 @@ provides `pkgs.mautrix-telegram_26_09` specifically for this migration step.
 4. Port the migrated settings to NixOS. Use `settings.network` for MTProto
    credentials and `settings.database` for the database connection. Preserve
    the original encryption pickle key if encryption was enabled.
+   Note that legacy `MAUTRIX_TELEGRAM_*` environment variables (such as
+   `MAUTRIX_TELEGRAM_TELEGRAM_API_ID`, `MAUTRIX_TELEGRAM_TELEGRAM_API_HASH`,
+   and `MAUTRIX_TELEGRAM_APPSERVICE_*`) are no longer read automatically,
+   except for `MAUTRIX_TELEGRAM_BRIDGE_LOGIN_SHARED_SECRET`. Reference
+   variables from `environmentFiles` explicitly in `settings` (`$VAR` /
+   `json::$VAR`) or opt into `settings.env_config_prefix`.
 5. Archive the old `config.json` securely. The Go module uses `config.yaml`;
    archiving the old configuration does not migrate the database.
 6. Remove the `package` override to start the default packaged bridge (26.12)
diff --git a/nixos/modules/services/matrix/mautrix/telegram.nix b/nixos/modules/services/matrix/mautrix/telegram.nix
index e2596c5e246a..ddf1449b9f86 100644
--- a/nixos/modules/services/matrix/mautrix/telegram.nix
+++ b/nixos/modules/services/matrix/mautrix/telegram.nix
@@ -6,6 +6,130 @@
 }:
 let
   common = import ./common.nix { inherit lib pkgs; };
+  cfg = config.services.mautrix-telegram;
+
+  legacySettings = [
+    {
+      path = [ "telegram" ];
+      replacement = "settings.network";
+    }
+    {
+      path = [
+        "appservice"
+        "database"
+      ];
+      replacement = "settings.database";
+    }
+    {
+      path = [
+        "appservice"
+        "database_opts"
+      ];
+      replacement = "settings.database";
+    }
+    {
+      path = [
+        "appservice"
+        "provisioning"
+      ];
+      replacement = "settings.provisioning";
+    }
+    {
+      path = [
+        "appservice"
+        "public"
+      ];
+      replacement = "settings.public_media";
+    }
+    {
+      path = [
+        "appservice"
+        "bot_username"
+      ];
+      replacement = "settings.appservice.bot.username";
+    }
+    {
+      path = [
+        "appservice"
+        "bot_displayname"
+      ];
+      replacement = "settings.appservice.bot.displayname";
+    }
+    {
+      path = [
+        "appservice"
+        "bot_avatar"
+      ];
+      replacement = "settings.appservice.bot.avatar";
+    }
+    {
+      path = [
+        "bridge"
+        "relaybot"
+      ];
+      replacement = "settings.bridge.relay";
+    }
+    {
+      path = [
+        "bridge"
+        "encryption"
+      ];
+      replacement = "settings.encryption";
+    }
+    {
+      path = [
+        "bridge"
+        "login_shared_secret_map"
+      ];
+      replacement = "settings.double_puppet.secrets";
+    }
+    {
+      path = [
+        "bridge"
+        "double_puppet_server_map"
+      ];
+      replacement = "settings.double_puppet.servers";
+    }
+    {
+      path = [
+        "bridge"
+        "double_puppet_allow_discovery"
+      ];
+      replacement = "settings.double_puppet.allow_discovery";
+    }
+    {
+      path = [
+        "bridge"
+        "username_template"
+      ];
+      replacement = "settings.appservice.username_template";
+    }
+    {
+      path = [
+        "bridge"
+        "displayname_template"
+      ];
+      replacement = "settings.network.displayname_template";
+    }
+  ];
+
+  legacyLoggingKeys = [
+    "version"
+    "formatters"
+    "handlers"
+    "loggers"
+    "root"
+  ];
+
+  presentLegacyLoggingKeys = lib.filter (k: cfg.settings.logging or { } ? ${k}) legacyLoggingKeys;
+
+  legacyPermissions = lib.filterAttrs (
+    _: v:
+    lib.elem v [
+      "relaybot"
+      "full"
+    ]
+  ) (cfg.settings.bridge.permissions or { });
 in
 {
   imports = [
@@ -61,6 +185,47 @@ in
         `127.0.0.1:29317` (`http://127.0.0.1:<port>`), stdout logging, and
         `bridge.permissions."*" = "relay"`.
       '';
+      extraAssertions =
+        map (item: {
+          assertion = !(lib.hasAttrByPath item.path cfg.settings);
+          message = ''
+            services.mautrix-telegram.settings.${lib.concatStringsSep "." item.path} is a legacy Python bridge option and is ignored by the Go bridge.
+            Migrate it to `services.mautrix-telegram.${item.replacement}`.
+            See the NixOS manual section "Migrate from the Python bridge" for migration instructions.
+          '';
+        }) legacySettings
+        ++ [
+          {
+            assertion = presentLegacyLoggingKeys == [ ];
+            message = ''
+              services.mautrix-telegram.settings.logging contains legacy Python bridge keys (${lib.concatStringsSep ", " presentLegacyLoggingKeys}).
+              The Go bridge uses zeroconfig (`logging.min_level` and `logging.writers`).
+              See the NixOS manual section "Migrate from the Python bridge" for migration instructions.
+            '';
+          }
+          {
+            assertion = legacyPermissions == { };
+            message = ''
+              services.mautrix-telegram.settings.bridge.permissions uses legacy Python permission levels (${lib.concatStringsSep ", " (lib.unique (lib.attrValues legacyPermissions))}).
+              Replace `"relaybot"` with `"relay"` and `"full"` with `"user"` (or `"puppeting"`).
+              See the NixOS manual section "Migrate from the Python bridge" for migration instructions.
+            '';
+          }
+          {
+            assertion =
+              (cfg.settings.env_config_prefix or null != null)
+              || (
+                (cfg.settings.network.api_id or cfg.settings.network.app_id or null != null)
+                && (cfg.settings.network.api_hash or cfg.settings.network.app_hash or null != null)
+              );
+            message = ''
+              services.mautrix-telegram.settings.network.{api_id,api_hash} must be set (or configure `settings.env_config_prefix` to supply them via environment variables).
+              Legacy `MAUTRIX_TELEGRAM_*` environment variables (such as `MAUTRIX_TELEGRAM_TELEGRAM_API_ID` and `MAUTRIX_TELEGRAM_TELEGRAM_API_HASH`) are no longer read automatically by the Go bridge.
+              Reference variables from `environmentFiles` in `settings` instead (e.g. `network.api_id = "json::$TELEGRAM_API_ID"` and `network.api_hash = "$TELEGRAM_API_HASH"`).
+              See the NixOS manual section "Migrate from the Python bridge" for migration instructions.
+            '';
+          }
+        ];
     })
   ];
 
diff --git a/nixos/modules/services/matrix/mautrix/whatsapp.md b/nixos/modules/services/matrix/mautrix/whatsapp.md
index 7a589a372996..d268f59c59f3 100644
--- a/nixos/modules/services/matrix/mautrix/whatsapp.md
+++ b/nixos/modules/services/matrix/mautrix/whatsapp.md
@@ -5,7 +5,7 @@
 ## Configuration {#module-services-mautrix-whatsapp-configuration}
 
 1. Set [](#opt-services.mautrix-whatsapp.enable) to `true`. The service will use
-   SQLite by default.
+   SQLite (`sqlite3-fk-wal`) by default.
 2. To create your configuration check the default configuration for
    [](#opt-services.mautrix-whatsapp.settings). To obtain the complete default
    configuration, run
@@ -13,17 +13,18 @@
 
 ::: {.warning}
 Mautrix-Whatsapp allows for some options like `encryption.pickle_key`,
-`provisioning.shared_secret`, to allow the value `generate` to be set.
+`provisioning.shared_secret`, `public_media.signing_key`, and
+`direct_media.server_key` to accept the value `generate`.
 Since the configuration file is regenerated on every start of the
-service, the generated values would be discarded and might break your
-installation. Instead, set those values via
-[](#opt-services.mautrix-whatsapp.environmentFile).
+registration service, generated values would be discarded and might break your
+installation. Instead, set persistent values via
+[](#opt-services.mautrix-whatsapp.environmentFiles).
 :::
 
 ## Migrating from an older configuration {#module-services-mautrix-whatsapp-migrate-configuration}
 
 With Mautrix-Whatsapp v0.11.0 the configuration has been rearranged. Mautrix-Whatsapp
-performs an automatic configuration migration so your pre-0.7.0 configuration
+performs an automatic configuration migration so your pre-0.11.0 configuration
 should just continue to work.
 
 In case you want to update your NixOS configuration, compare the migrated configuration
diff --git a/nixos/modules/services/matrix/mautrix/whatsapp.nix b/nixos/modules/services/matrix/mautrix/whatsapp.nix
index 4d6558ea34ce..4b10ccff18e9 100644
--- a/nixos/modules/services/matrix/mautrix/whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix/whatsapp.nix
@@ -1,275 +1,88 @@
 {
-  lib,
   config,
+  lib,
   pkgs,
   ...
 }:
 let
-  cfg = config.services.mautrix-whatsapp;
-  dataDir = "/var/lib/mautrix-whatsapp";
-  registrationFile = "${dataDir}/whatsapp-registration.yaml";
-  settingsFile = "${dataDir}/config.yaml";
-  settingsFileUnsubstituted = settingsFormat.generate "mautrix-whatsapp-config-unsubstituted.json" cfg.settings;
-  settingsFormat = pkgs.formats.json { };
-  appservicePort = 29318;
-
-  # to be used with a list of lib.mkIf values
-  optOneOf = lib.lists.findFirst (value: value.condition) (lib.mkIf false null);
-  mkDefaults = lib.mapAttrsRecursive (n: v: lib.mkDefault v);
-  defaultConfig = {
-    network = {
-      displayname_template = "{{or .BusinessName .PushName .Phone}} (WA)";
-      identity_change_notices = true;
-      history_sync = {
-        request_full_sync = true;
-      };
-    };
-    bridge = {
-      command_prefix = "!wa";
-      relay.enabled = true;
-      permissions."*" = "relay";
-    };
-    database = {
-      type = "sqlite3-fk-wal";
-      uri = "file:${dataDir}/mautrix-whatsapp.db?_txlock=immediate";
-    };
-    homeserver.address = "http://localhost:8448";
-    appservice = {
-      hostname = "[::]";
-      port = appservicePort;
-      id = "whatsapp";
-      bot = {
-        username = "whatsappbot";
-        displayname = "WhatsApp Bridge Bot";
-      };
-      as_token = "";
-      hs_token = "";
-      username_template = "whatsapp_{{.}}";
-    };
-    double_puppet = {
-      servers = { };
-      secrets = { };
-    };
-    # By default, the following keys/secrets are set to `generate`. This would break when the service
-    # is restarted, since the previously generated configuration will be overwritten everytime.
-    # If encryption is enabled, it's recommended to set those keys via `environmentFile`.
-    encryption.pickle_key = "";
-    provisioning.shared_secret = "";
-    public_media.signing_key = "";
-    direct_media.server_key = "";
-    logging = {
-      min_level = "info";
-      writers = lib.singleton {
-        type = "stdout";
-        format = "pretty-colored";
-        time_format = " ";
-      };
-    };
-  };
-
+  common = import ./common.nix { inherit lib pkgs; };
 in
 {
-  options.services.mautrix-whatsapp = {
-    enable = lib.mkEnableOption "mautrix-whatsapp, a Matrix-WhatsApp puppeting bridge";
-
-    package = lib.mkPackageOption pkgs "mautrix-whatsapp" { };
-
-    settings = lib.mkOption {
-      apply = lib.recursiveUpdate defaultConfig;
-      type = settingsFormat.type;
-      default = defaultConfig;
-      description = ''
-        {file}`config.yaml` configuration as a Nix attribute set.
-        Configuration options should match those described in the example configuration.
-        Get an example configuration by executing `mautrix-whatsapp -c example.yaml --generate-example-config`
-        Secret tokens should be specified using {option}`environmentFile`
-        instead of this world-readable attribute set.
-      '';
-      example = {
-        bridge = {
-          private_chat_portal_meta = true;
-          mute_only_on_create = false;
-          permissions = {
-            "example.com" = "user";
-          };
-        };
-        database = {
-          type = "postgres";
-          uri = "postgresql:///mautrix_whatsapp?host=/run/postgresql";
+  imports = [
+    (common.mkBridge {
+      nixosConfig = config;
+      name = "whatsapp";
+      description = "Mautrix-WhatsApp, a Matrix-WhatsApp puppeting bridge";
+      defaultSettings = {
+        network = {
+          displayname_template = "{{or .BusinessName .PushName .Phone}} (WA)";
+          identity_change_notices = true;
+          history_sync.request_full_sync = true;
         };
-        homeserver = {
-          address = "http://[::1]:8008";
-          domain = "my-domain.tld";
+        bridge = {
+          command_prefix = "!wa";
+          relay.enabled = true;
+          permissions."*" = "relay";
         };
         appservice = {
+          hostname = "[::]";
+          port = 29318;
           id = "whatsapp";
-          ephemeral_events = false;
-        };
-        matrix.message_status_events = true;
-        provisioning = {
-          shared_secret = "disable";
-        };
-        backfill.enabled = true;
-        encryption = {
-          allow = true;
-          default = true;
-          require = true;
-          pickle_key = "$ENCRYPTION_PICKLE_KEY";
+          bot = {
+            username = "whatsappbot";
+            displayname = "WhatsApp Bridge Bot";
+          };
+          username_template = "whatsapp_{{.}}";
         };
       };
-    };
-
-    environmentFile = lib.mkOption {
-      type = lib.types.nullOr lib.types.path;
-      default = null;
-      description = ''
-        File containing environment variables to be passed to the mautrix-whatsapp service.
-        If an environment variable `MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET` is set,
-        then its value will be used in the configuration file for the option
-        `double_puppet.secrets` without leaking it to the store, using the configured
-        `homeserver.domain` as key.
-      '';
-    };
-
-    serviceDependencies = lib.mkOption {
-      type = with lib.types; listOf str;
-      default =
-        lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit
-        ++ lib.optional config.services.matrix-conduit.enable "conduit.service";
-      defaultText = lib.literalExpression ''
-        optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit
-        ++ optional config.services.matrix-conduit.enable "conduit.service"
-      '';
-      description = ''
-        List of systemd units to require and wait for when starting the application service.
+      settingsDescription = ''
+        {file}`config.yaml` configuration as a Nix attribute set.
+        Configuration options should match those described in the example configuration.
+        Get an example configuration by executing `mautrix-whatsapp -c example.yaml --generate-example-config`.
+        Secret tokens should be specified using {option}`environmentFiles`
+        instead of this world-readable attribute set.
       '';
-    };
-
-    registerToSynapse = lib.mkOption {
-      type = lib.types.bool;
-      default = config.services.matrix-synapse.enable;
-      defaultText = lib.literalExpression "config.services.matrix-synapse.enable";
-      description = ''
-        Whether to add the bridge's app service registration file to
-        `services.matrix-synapse.settings.app_service_config_files`.
+      settingsExample = lib.literalExpression ''
+        {
+          bridge = {
+            private_chat_portal_meta = true;
+            mute_only_on_create = false;
+            permissions = {
+              "example.com" = "user";
+            };
+          };
+          database = {
+            type = "postgres";
+            uri = "postgresql:///mautrix-whatsapp?host=/run/postgresql";
+          };
+          homeserver = {
+            address = "http://[::1]:8008";
+            domain = "my-domain.tld";
+          };
+          appservice = {
+            id = "whatsapp";
+            ephemeral_events = false;
+          };
+          matrix.message_status_events = true;
+          provisioning.shared_secret = "disable";
+          backfill.enabled = true;
+          encryption = {
+            allow = true;
+            default = true;
+            require = true;
+            pickle_key = "$ENCRYPTION_PICKLE_KEY";
+          };
+        }
       '';
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-
-    users.users.mautrix-whatsapp = {
-      isSystemUser = true;
-      group = "mautrix-whatsapp";
-      home = dataDir;
-      description = "Mautrix-WhatsApp bridge user";
-    };
-
-    users.groups.mautrix-whatsapp = { };
-
-    services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      settings.app_service_config_files = [ registrationFile ];
-    };
-    systemd.services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      serviceConfig.SupplementaryGroups = [ "mautrix-whatsapp" ];
-    };
-
-    # Note: this is defined here to avoid the docs depending on `config`
-    services.mautrix-whatsapp.settings.homeserver = optOneOf (
-      with config.services;
-      [
-        (lib.mkIf matrix-synapse.enable (mkDefaults {
-          domain = matrix-synapse.settings.server_name;
-        }))
-        (lib.mkIf matrix-conduit.enable (mkDefaults {
-          domain = matrix-conduit.settings.global.server_name;
-          address = "http://localhost:${toString matrix-conduit.settings.global.port}";
-        }))
-      ]
-    );
-
-    systemd.services.mautrix-whatsapp = {
-      description = "Mautrix-WhatsApp, a Matrix-WhatsApp puppeting bridge";
-
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      after = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      # ffmpeg is required for conversion of voice messages
-      path = [ pkgs.ffmpeg-headless ];
-
-      preStart = ''
-        # substitute the settings file by environment variables
-        # in this case read from EnvironmentFile
-        test -f '${settingsFile}' && rm -f '${settingsFile}'
-        old_umask=$(umask)
-        umask 0177
-        ${pkgs.envsubst}/bin/envsubst \
-          -o '${settingsFile}' \
-          -i '${settingsFileUnsubstituted}'
-        umask $old_umask
-
-        # generate the appservice's registration file if absent
-        if [ ! -f '${registrationFile}' ]; then
-          ${cfg.package}/bin/mautrix-whatsapp \
-            --generate-registration \
-            --config='${settingsFile}' \
-            --registration='${registrationFile}'
-        fi
-        chmod 640 ${registrationFile}
-
-        umask 0177
-        # 1. Overwrite registration tokens in config
-        # 2. If environment variable MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET
-        #    is set, set it as the login shared secret value for the configured
-        #    homeserver domain.
-        ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
-          | .[0].appservice.hs_token = .[1].hs_token
-          | .[0]
-          | if env.MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET then .double_puppet.secrets.[.homeserver.domain] = env.MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET else . end' \
-          '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
-        mv '${settingsFile}.tmp' '${settingsFile}'
-        umask $old_umask
+      settingsDefaultText = lib.literalMD ''
+        Default `sqlite3-fk-wal` database under `dataDir`, appservice listening on
+        `[::]:29318` (`http://127.0.0.1:<port>`), stdout logging, and
+        `bridge.permissions."*" = "relay"`.
       '';
+    })
+  ];
 
-      serviceConfig = {
-        User = "mautrix-whatsapp";
-        Group = "mautrix-whatsapp";
-        EnvironmentFile = cfg.environmentFile;
-        StateDirectory = baseNameOf dataDir;
-        WorkingDirectory = dataDir;
-        ExecStart = ''
-          ${cfg.package}/bin/mautrix-whatsapp \
-          --config='${settingsFile}' \
-          --registration='${registrationFile}'
-        '';
-        LockPersonality = true;
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateTmp = true;
-        PrivateUsers = true;
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectSystem = "strict";
-        Restart = "on-failure";
-        RestartSec = "30s";
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallErrorNumber = "EPERM";
-        SystemCallFilter = [ "@system-service" ];
-        Type = "simple";
-        UMask = "0027";
-      };
-      restartTriggers = [ settingsFileUnsubstituted ];
-    };
-  };
   meta = {
-    buildDocsInSandbox = false;
     doc = ./whatsapp.md;
     maintainers = with lib.maintainers; [
       pentane
diff --git a/nixos/tests/matrix/mautrix-discord.nix b/nixos/tests/matrix/mautrix-discord.nix
index fe27b1db8843..94112bfff5f5 100644
--- a/nixos/tests/matrix/mautrix-discord.nix
+++ b/nixos/tests/matrix/mautrix-discord.nix
@@ -165,7 +165,7 @@ in
         homeserver.wait_for_open_port(8009)
 
     with subtest("verify registration file was created"):
-        homeserver.wait_until_succeeds("test -f /var/lib/mautrix-discord/discord-registration.yaml")
+        homeserver.wait_until_succeeds("test -f /var/lib/mautrix-registrations/mautrix-discord/registration.yaml")
 
         # Verify the module wrote the expected bridge configuration.
         config_homeserver_address = homeserver.succeed("yq -r '.homeserver.address' /var/lib/mautrix-discord/config.yaml").strip()
@@ -183,7 +183,7 @@ in
         config_logging_min_level = homeserver.succeed("yq -r '.logging.min_level' /var/lib/mautrix-discord/config.yaml").strip()
         config_logging_writer_type = homeserver.succeed("yq -r '.logging.writers[0].type' /var/lib/mautrix-discord/config.yaml").strip()
         config_logging_writer_format = homeserver.succeed("yq -r '.logging.writers[0].format' /var/lib/mautrix-discord/config.yaml").strip()
-        reg_rate_limited = homeserver.succeed("yq -r '.rate_limited' /var/lib/mautrix-discord/discord-registration.yaml").strip()
+        reg_rate_limited = homeserver.succeed("yq -r '.rate_limited' /var/lib/mautrix-registrations/mautrix-discord/registration.yaml").strip()
 
         assert config_homeserver_address == "http://homeserver:8008", \
           f"Unexpected homeserver address: {config_homeserver_address}"
@@ -221,8 +221,8 @@ in
         # Verify tokens were generated and are not default values
         config_as_token = homeserver.succeed("yq -r '.appservice.as_token' /var/lib/mautrix-discord/config.yaml").strip()
         config_hs_token = homeserver.succeed("yq -r '.appservice.hs_token' /var/lib/mautrix-discord/config.yaml").strip()
-        reg_as_token = homeserver.succeed("yq -r '.as_token' /var/lib/mautrix-discord/discord-registration.yaml").strip()
-        reg_hs_token = homeserver.succeed("yq -r '.hs_token' /var/lib/mautrix-discord/discord-registration.yaml").strip()
+        reg_as_token = homeserver.succeed("yq -r '.as_token' /var/lib/mautrix-registrations/mautrix-discord/registration.yaml").strip()
+        reg_hs_token = homeserver.succeed("yq -r '.hs_token' /var/lib/mautrix-registrations/mautrix-discord/registration.yaml").strip()
 
         print(f"Config as_token: {config_as_token[:20]}...")
         print(f"Config hs_token: {config_hs_token[:20]}...")
diff --git a/nixos/tests/matrix/mautrix-meta-postgres.nix b/nixos/tests/matrix/mautrix-meta-postgres.nix
index bf28b889ecec..d854daeafde8 100644
--- a/nixos/tests/matrix/mautrix-meta-postgres.nix
+++ b/nixos/tests/matrix/mautrix-meta-postgres.nix
@@ -73,10 +73,12 @@ in
         services.mautrix-meta.instances.instagram = {
           enable = true;
 
-          environmentFile = pkgs.writeText "my-secrets" ''
-            AS_TOKEN=${asToken}
-            HS_TOKEN=${hsToken}
-          '';
+          environmentFiles = [
+            (pkgs.writeText "my-secrets" ''
+              AS_TOKEN=${asToken}
+              HS_TOKEN=${hsToken}
+            '')
+          ];
 
           settings = {
             homeserver = {
@@ -194,7 +196,7 @@ in
         return get_token_from("hs_token", file)
 
     config_yaml = "/var/lib/mautrix-meta-instagram/config.yaml"
-    registration_yaml = "/var/lib/mautrix-meta-instagram/meta-registration.yaml"
+    registration_yaml = "/var/lib/mautrix-registrations/mautrix-meta-instagram/registration.yaml"
 
     expected_as_token = "${asToken}"
     expected_hs_token = "${hsToken}"
diff --git a/nixos/tests/matrix/mautrix-meta-sqlite.nix b/nixos/tests/matrix/mautrix-meta-sqlite.nix
index 085910eeb19b..df9ac15d62fc 100644
--- a/nixos/tests/matrix/mautrix-meta-sqlite.nix
+++ b/nixos/tests/matrix/mautrix-meta-sqlite.nix
@@ -213,7 +213,7 @@ in
         return get_token_from("hs_token", file)
 
     config_yaml = "/var/lib/mautrix-meta-facebook/config.yaml"
-    registration_yaml = "/var/lib/mautrix-meta-facebook/meta-registration.yaml"
+    registration_yaml = "/var/lib/mautrix-registrations/mautrix-meta-facebook/registration.yaml"
 
     start_all()
 
