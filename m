From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] mautrix-telegram: 0.15.3 -> 26.09
Date: Sun, 01 Nov 2026 14:10:06 +0000
Message-ID: <581772.patch.b332e8075ab3@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/b332e8075ab36ea6457000c6392736c05eebf049
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to the Go bridge and port the NixOS module with its shared helpers. This release can migrate an existing Python bridge database.

Based-on: 017ac895a3eb955591a6e9fe30a5ad73c062fd91
Co-authored-by: eymeric <hatchchien@protonmail.com>
Assisted-by: opencode (GPT-6.1 Sol)
Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: OpenCode (GPT-6.2 Sol)
---
 doc/release-notes/rl-2705.section.md          |   7 +
 nixos/doc/manual/redirects.json               |   6 +
 nixos/modules/module-list.nix                 |   2 +-
 .../services/matrix/mautrix-telegram.nix      | 259 -------
 .../services/matrix/mautrix/common.nix        | 656 ++++++++++++++++++
 .../matrix/mautrix/generate-registration.sh   |  72 ++
 .../matrix/mautrix/substitute-config.py       |  40 ++
 .../services/matrix/mautrix/telegram.md       |  41 ++
 .../services/matrix/mautrix/telegram.nix      |  74 ++
 .../0001-Re-add-entrypoint.patch              |  27 -
 .../0002-use-importlib-resources.patch        |  36 -
 pkgs/by-name/ma/mautrix-telegram/package.nix  | 113 +--
 12 files changed, 922 insertions(+), 411 deletions(-)
 delete mode 100644 nixos/modules/services/matrix/mautrix-telegram.nix
 create mode 100644 nixos/modules/services/matrix/mautrix/common.nix
 create mode 100644 nixos/modules/services/matrix/mautrix/generate-registration.sh
 create mode 100644 nixos/modules/services/matrix/mautrix/substitute-config.py
 create mode 100644 nixos/modules/services/matrix/mautrix/telegram.md
 create mode 100644 nixos/modules/services/matrix/mautrix/telegram.nix
 delete mode 100644 pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch
 delete mode 100644 pkgs/by-name/ma/mautrix-telegram/0002-use-importlib-resources.patch

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 17227d6b8b3c..c5cd04ead95d 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -46,6 +46,13 @@
 
 - `rea` has been updated from 7.1.0 to 7.2.0. The `--filter-output` option now requires decimal slice bounds, and several tools return different result schemas. See the [upstream release notes](https://github.com/morluto/rea/releases/tag/rea-agents-7.2.0) for migration details.
 
+- `mautrix-telegram` 26.09 replaces the Python bridge (0.15.3) with the Go rewrite.
+  To keep an existing bridge, stop the Python bridge and back up its database, configuration, and appservice registration.
+  Run 26.09 against the existing database to migrate it. Check the migrated configuration and verify the bridge works.
+  Migrating the bridge database does not delete messages from Telegram or from existing Matrix rooms. For a Telegram group that is not a supergroup, only one bridged user keeps the original portal room; other users get new rooms that do not inherit the original room history.
+  Starting with an empty bridge database instead loses the links between existing Matrix rooms and Telegram chats.
+  The old relaybot is not migrated. See the [upstream migration notes](https://github.com/mautrix/telegram/releases/tag/v0.2604.0) for relay setup and changes to group portals and management rooms.
+
 - `secretive` has been updated from 3.0.4 to 4.0.0, which requires macOS 15 or later. See the [upstream release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0).
 
 - `terraform-providers.trozz_pocketid` has been replaced by `terraform-providers.pocket-id_pocketid`, since the provider has migrated to the `pocket-id/pocketid` registry address.
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 6c780b2b8a4d..4900cd6831ac 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1671,6 +1671,12 @@
   "module-services-mautrix-signal-migrate-configuration": [
     "index.html#module-services-mautrix-signal-migrate-configuration"
   ],
+  "module-services-mautrix-telegram": [
+    "index.html#module-services-mautrix-telegram"
+  ],
+  "module-services-mautrix-telegram-migrate": [
+    "index.html#module-services-mautrix-telegram-migrate"
+  ],
   "module-services-mautrix-whatsapp": [
     "index.html#module-services-mautrix-whatsapp"
   ],
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 54b7958a3f45..c7235d4e4ed4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -864,7 +864,7 @@
   ./services/matrix/mautrix-discord.nix
   ./services/matrix/mautrix-meta.nix
   ./services/matrix/mautrix-signal.nix
-  ./services/matrix/mautrix-telegram.nix
+  ./services/matrix/mautrix/telegram.nix
   ./services/matrix/mautrix-whatsapp.nix
   ./services/matrix/mjolnir.nix
   ./services/matrix/pantalaimon.nix
diff --git a/nixos/modules/services/matrix/mautrix-telegram.nix b/nixos/modules/services/matrix/mautrix-telegram.nix
deleted file mode 100644
index efb966223136..000000000000
--- a/nixos/modules/services/matrix/mautrix-telegram.nix
+++ /dev/null
@@ -1,259 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-let
-  dataDir = "/var/lib/mautrix-telegram";
-  registrationFile = "${dataDir}/telegram-registration.yaml";
-  cfg = config.services.mautrix-telegram;
-  settingsFormat = pkgs.formats.json { };
-  settingsFileUnsubstituted = settingsFormat.generate "mautrix-telegram-config.json" cfg.settings;
-  settingsFile = "${dataDir}/config.json";
-
-in
-{
-  options = {
-    services.mautrix-telegram = {
-      enable = lib.mkEnableOption "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge";
-
-      package = lib.mkPackageOption pkgs "mautrix-telegram" { };
-
-      settings = lib.mkOption rec {
-        apply = lib.recursiveUpdate default;
-        inherit (settingsFormat) type;
-        default = {
-          homeserver = {
-            software = "standard";
-          };
-
-          appservice = rec {
-            database = "sqlite:///${dataDir}/mautrix-telegram.db";
-            database_opts = { };
-            hostname = "0.0.0.0";
-            port = 8080;
-            address = "http://localhost:${toString port}";
-          };
-
-          bridge = {
-            permissions."*" = "relaybot";
-            relaybot.whitelist = [ ];
-            double_puppet_server_map = { };
-            login_shared_secret_map = { };
-          };
-
-          logging = {
-            version = 1;
-
-            formatters.precise.format = "[%(levelname)s@%(name)s] %(message)s";
-
-            handlers.console = {
-              class = "logging.StreamHandler";
-              formatter = "precise";
-            };
-
-            loggers = {
-              mau.level = "INFO";
-              telethon.level = "INFO";
-
-              # prevent tokens from leaking in the logs:
-              # https://github.com/tulir/mautrix-telegram/issues/351
-              aiohttp.level = "WARNING";
-            };
-
-            # log to console/systemd instead of file
-            root = {
-              level = "INFO";
-              handlers = [ "console" ];
-            };
-          };
-        };
-        example = lib.literalExpression ''
-          {
-            homeserver = {
-              address = "http://localhost:8008";
-              domain = "public-domain.tld";
-            };
-
-            appservice.public = {
-              prefix = "/public";
-              external = "https://public-appservice-address/public";
-            };
-
-            bridge.permissions = {
-              "example.com" = "full";
-              "@admin:example.com" = "admin";
-            };
-            telegram = {
-              connection.use_ipv6 = true;
-            };
-          }
-        '';
-        description = ''
-          {file}`config.yaml` configuration as a Nix attribute set.
-          Configuration options should match those described in
-          [example-config.yaml](https://github.com/mautrix/telegram/blob/master/mautrix_telegram/example-config.yaml).
-
-          Secret tokens should be specified using {option}`environmentFile`
-          instead of this world-readable attribute set.
-        '';
-      };
-
-      environmentFile = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        default = null;
-        description = ''
-          File containing environment variables to be passed to the mautrix-telegram service,
-          in which secret tokens can be specified securely by defining values for e.g.
-          `MAUTRIX_TELEGRAM_APPSERVICE_AS_TOKEN`,
-          `MAUTRIX_TELEGRAM_APPSERVICE_HS_TOKEN`,
-          `MAUTRIX_TELEGRAM_TELEGRAM_API_ID`,
-          `MAUTRIX_TELEGRAM_TELEGRAM_API_HASH` and optionally
-          `MAUTRIX_TELEGRAM_TELEGRAM_BOT_TOKEN`.
-
-          These environment variables can also be used to set other options by
-          replacing hierarchy levels by `.`, converting the name to uppercase
-          and prepending `MAUTRIX_TELEGRAM_`.
-          For example, the first value above maps to
-          {option}`settings.appservice.as_token`.
-
-          The environment variable values can be prefixed with `json::` to have
-          them be parsed as JSON. For example, `login_shared_secret_map` can be
-          set as follows:
-          `MAUTRIX_TELEGRAM_BRIDGE_LOGIN_SHARED_SECRET_MAP=json::{"example.com":"secret"}`.
-        '';
-      };
-
-      serviceDependencies = lib.mkOption {
-        type = with lib.types; listOf str;
-        default = lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit;
-        defaultText = lib.literalExpression ''
-          lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit
-        '';
-        description = ''
-          List of Systemd services to require and wait for when starting the application service.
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
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-
-    users.users.mautrix-telegram = {
-      isSystemUser = true;
-      group = "mautrix-telegram";
-      home = dataDir;
-      description = "Mautrix-Telegram bridge user";
-    };
-
-    users.groups.mautrix-telegram = { };
-
-    services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      settings.app_service_config_files = [ registrationFile ];
-    };
-    systemd.services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      serviceConfig.SupplementaryGroups = [ "mautrix-telegram" ];
-    };
-
-    systemd.services.mautrix-telegram = {
-      description = "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge.";
-
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      after = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      path = [
-        pkgs.lottieconverter
-        pkgs.ffmpeg-headless
-      ];
-
-      # mautrix-telegram tries to generate a dotfile in the home directory of
-      # the running user if using a postgresql database:
-      #
-      #  File "python3.10/site-packages/asyncpg/connect_utils.py", line 257, in _dot_postgre>
-      #    return (pathlib.Path.home() / '.postgresql' / filename).resolve()
-      #  File "python3.10/pathlib.py", line 1000, in home
-      #    return cls("~").expanduser()
-      #  File "python3.10/pathlib.py", line 1440, in expanduser
-      #    raise RuntimeError("Could not determine home directory.")
-      # RuntimeError: Could not determine home directory.
-      environment.HOME = dataDir;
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
-          ${cfg.package}/bin/mautrix-telegram \
-            --generate-registration \
-            --config='${settingsFile}' \
-            --registration='${registrationFile}'
-        fi
-
-        old_umask=$(umask)
-        umask 0177
-        # 1. Overwrite registration tokens in config
-        #    is set, set it as the login shared secret value for the configured
-        #    homeserver domain.
-        ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
-          | .[0].appservice.hs_token = .[1].hs_token
-          | .[0]' \
-          '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
-        mv '${settingsFile}.tmp' '${settingsFile}'
-
-        umask $old_umask
-      ''
-      + lib.optionalString (cfg.package ? alembic) ''
-        # run automatic database init and migration scripts
-        ${cfg.package.alembic}/bin/alembic -x config='${settingsFile}' upgrade head
-      '';
-
-      serviceConfig = {
-        User = "mautrix-telegram";
-        Group = "mautrix-telegram";
-        Type = "simple";
-        Restart = "always";
-
-        ProtectSystem = "strict";
-        ProtectHome = true;
-        ProtectKernelTunables = true;
-        ProtectKernelModules = true;
-        ProtectControlGroups = true;
-
-        PrivateTmp = true;
-        WorkingDirectory = cfg.package; # necessary for the database migration scripts to be found
-        StateDirectory = baseNameOf dataDir;
-        UMask = "0027";
-        EnvironmentFile = cfg.environmentFile;
-
-        ExecStart = ''
-          ${cfg.package}/bin/mautrix-telegram \
-            --config='${settingsFile}'
-        '';
-      };
-    };
-  };
-
-  meta.maintainers = with lib.maintainers; [
-    euxane
-    vskilet
-  ];
-}
diff --git a/nixos/modules/services/matrix/mautrix/common.nix b/nixos/modules/services/matrix/mautrix/common.nix
new file mode 100644
index 000000000000..3e5e661856ce
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/common.nix
@@ -0,0 +1,656 @@
+{ lib, pkgs }:
+let
+  format = pkgs.formats.json { };
+
+  logging = {
+    min_level = "info";
+    writers = [
+      {
+        type = "stdout";
+        format = "pretty-colored";
+        time_format = " ";
+      }
+    ];
+  };
+
+  sandbox = {
+    LockPersonality = true;
+    NoNewPrivileges = true;
+    PrivateDevices = true;
+    PrivateTmp = true;
+    ProtectClock = true;
+    ProtectControlGroups = true;
+    ProtectHome = true;
+    ProtectHostname = true;
+    ProtectKernelLogs = true;
+    ProtectKernelModules = true;
+    ProtectKernelTunables = true;
+    ProtectSystem = "strict";
+    RestrictRealtime = true;
+    RestrictSUIDSGID = true;
+    SystemCallArchitectures = "native";
+    SystemCallErrorNumber = "EPERM";
+    SystemCallFilter = [ "@system-service" ];
+    UMask = "0077";
+  };
+
+  substituteConfig = pkgs.writers.writePython3Bin "mautrix-substitute-config" { } (
+    builtins.readFile ./substitute-config.py
+  );
+
+  generateRegistration = pkgs.writeShellApplication {
+    name = "mautrix-generate-registration";
+    runtimeInputs = [
+      pkgs.coreutils
+      pkgs.yq
+      substituteConfig
+    ];
+    text = builtins.readFile ./generate-registration.sh;
+  };
+
+  resolveDataDir =
+    dataDir:
+    lib.removeSuffix "/" (if lib.hasPrefix "/" dataDir then dataDir else "/var/lib/${dataDir}");
+
+  formatHost = host: if lib.hasInfix ":" host && !(lib.hasPrefix "[" host) then "[${host}]" else host;
+
+  connectHost =
+    rawHost:
+    let
+      host = lib.removePrefix "[" (lib.removeSuffix "]" rawHost);
+    in
+    if host == "" || host == "0.0.0.0" then
+      "127.0.0.1"
+    else if host == "::" then
+      "[::1]"
+    else
+      formatHost host;
+
+  defaultDependencies =
+    nixosConfig:
+    lib.optional nixosConfig.services.matrix-synapse.enable nixosConfig.services.matrix-synapse.serviceUnit
+    ++ lib.optional nixosConfig.services.matrix-conduit.enable "conduit.service"
+    ++ lib.optional nixosConfig.services.dendrite.enable "dendrite.service";
+
+  defaultHomeserverSettings =
+    nixosConfig:
+    if nixosConfig.services.matrix-synapse.enable then
+      let
+        listeners =
+          (nixosConfig.services.matrix-synapse.settings.listeners or [ ])
+          ++ lib.concatMap (w: w.worker_listeners or [ ]) (
+            lib.attrValues (nixosConfig.services.matrix-synapse.workers or { })
+          );
+        clientListener = lib.findFirst (
+          l: (l.port or null) != null && lib.any (r: lib.elem "client" (r.names or [ ])) (l.resources or [ ])
+        ) null listeners;
+        scheme = if clientListener != null && (clientListener.tls or false) then "https" else "http";
+        port = if clientListener != null then clientListener.port else 8008;
+        bindAddresses =
+          if clientListener != null && (clientListener.bind_addresses or null) != null then
+            clientListener.bind_addresses
+          else
+            [ ];
+        host =
+          if lib.elem "127.0.0.1" bindAddresses || lib.elem "0.0.0.0" bindAddresses then
+            "127.0.0.1"
+          else if
+            lib.any (
+              a:
+              lib.elem a [
+                "::1"
+                "::"
+                "[::1]"
+                "[::]"
+              ]
+            ) bindAddresses
+          then
+            "[::1]"
+          else if bindAddresses != [ ] then
+            connectHost (lib.head bindAddresses)
+          else
+            "127.0.0.1";
+      in
+      {
+        domain = lib.mkDefault nixosConfig.services.matrix-synapse.settings.server_name;
+        address = lib.mkDefault "${scheme}://${host}:${toString port}";
+      }
+    else
+      lib.optionalAttrs nixosConfig.services.matrix-conduit.enable {
+        domain = lib.mkDefault nixosConfig.services.matrix-conduit.settings.global.server_name;
+        address = lib.mkDefault "http://${
+          connectHost (nixosConfig.services.matrix-conduit.settings.global.address or "127.0.0.1")
+        }:${toString nixosConfig.services.matrix-conduit.settings.global.port}";
+      };
+
+  mkBridgeOptions =
+    {
+      nixosConfig,
+      bridgeCfg,
+      name,
+      serviceName ? "mautrix-${name}",
+      registrationName ? name,
+      secretPrefix ? lib.toUpper registrationName,
+      schema ? "bridgev2",
+      description,
+      packageOption ? lib.mkPackageOption pkgs "mautrix-${name}" { },
+      defaultDataDir ? "/var/lib/${serviceName}",
+      defaultDataDirText ? lib.literalExpression ''"${defaultDataDir}"'',
+      allowRelativeDataDir ? false,
+      defaultSettings ? { },
+      settingsDescription,
+      settingsExample ? null,
+      settingsDefaultText ? null,
+    }:
+    let
+      dataDir = resolveDataDir bridgeCfg.dataDir;
+      database = {
+        type = "sqlite3-fk-wal";
+        uri = "file:${dataDir}/mautrix-${registrationName}.db?_txlock=immediate";
+      };
+      appserviceHost =
+        let
+          host = lib.removePrefix "[" (lib.removeSuffix "]" bridgeCfg.settings.appservice.hostname);
+        in
+        # Dual-stack wildcards ([::]) accept IPv4 loopback, and Synapse's HTTP client
+        # rejects IPv6 literal hostnames in appservice URLs.
+        if
+          lib.elem host [
+            ""
+            "0.0.0.0"
+            "::"
+          ]
+        then
+          "127.0.0.1"
+        else
+          formatHost host;
+      baseAppservice = {
+        hostname = "127.0.0.1";
+        address = "http://${appserviceHost}:${toString bridgeCfg.settings.appservice.port}";
+        as_token = "";
+        hs_token = "";
+      };
+      schemaDefaults =
+        if schema == "bridgev2" then
+          {
+            inherit database logging;
+            appservice = baseAppservice;
+            double_puppet = {
+              servers = { };
+              secrets = { };
+            };
+            # The historical double-puppeting variables are not upstream config keys.
+            env_config_prefix = null;
+            # Never regenerate these keys on every service start.
+            encryption.pickle_key = "";
+            provisioning.shared_secret = "";
+            public_media.signing_key = "";
+            direct_media.server_key = "";
+          }
+        else
+          {
+            inherit logging;
+            appservice = baseAppservice // {
+              inherit database;
+            };
+          };
+      defaults = lib.recursiveUpdate schemaDefaults defaultSettings;
+    in
+    {
+      enable = lib.mkEnableOption description;
+
+      package = packageOption;
+
+      dataDir = lib.mkOption {
+        type = if allowRelativeDataDir then lib.types.str else lib.types.strMatching "/.+";
+        default = defaultDataDir;
+        defaultText = defaultDataDirText;
+        description = ''
+          Absolute path to the directory where the bridge stores its database
+          and runtime configuration.
+        '';
+      };
+
+      registrationFile = lib.mkOption {
+        type = lib.types.path;
+        readOnly = true;
+        default = "/var/lib/mautrix-registrations/${serviceName}/registration.yaml";
+        defaultText = lib.literalMD "`/var/lib/mautrix-registrations/${serviceName}/registration.yaml`";
+        description = "Generated application-service registration file to install on the homeserver.";
+      };
+
+      serviceUnit = lib.mkOption {
+        type = lib.types.str;
+        readOnly = true;
+        default = "${serviceName}.service";
+        description = "Systemd bridge unit for other services to depend on.";
+      };
+
+      registrationServiceUnit = lib.mkOption {
+        type = lib.types.str;
+        readOnly = true;
+        default = "${serviceName}-registration.service";
+        description = "Systemd unit that prepares the runtime configuration and application-service registration.";
+      };
+
+      settings = lib.mkOption (
+        {
+          type = format.type;
+          default = { };
+          apply = lib.recursiveUpdate defaults;
+          description = settingsDescription;
+        }
+        // lib.optionalAttrs (settingsDefaultText != null) { defaultText = settingsDefaultText; }
+        // lib.optionalAttrs (settingsExample != null) { example = settingsExample; }
+      );
+
+      environmentFiles = lib.mkOption {
+        type = lib.types.listOf lib.types.path;
+        default = [ ];
+        description = ''
+          Files containing systemd environment assignments, loaded in order
+          for both registration and the bridge. Used for secret substitution:
+          references such as `$VARIABLE` and `''${VARIABLE}` inside string values
+          of `settings` are expanded (`$$` produces a literal `$`, and a `json::`
+          prefix parses the substituted value as JSON).
+
+          Setting `MAUTRIX_${secretPrefix}_BRIDGE_LOGIN_SHARED_SECRET` (or
+          `MAUTRIX_BRIDGE_LOGIN_SHARED_SECRET` as a fallback) configures the
+          double-puppeting shared secret for `settings.homeserver.domain`.
+        ''
+        + lib.optionalString (schema == "bridgev2") ''
+
+          To use the bridge's native environment overrides without referencing
+          each variable in `settings`, set `settings.env_config_prefix` to a
+          distinct prefix such as `"BRIDGECFG_"`. For example,
+          `BRIDGECFG_APPSERVICE__PORT` then sets `appservice.port`. The bridge
+          interprets every variable with that prefix as a configuration key.
+        '';
+      };
+
+      environmentFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          Deprecated: use `environmentFiles` instead.
+          File containing systemd environment assignments for secret substitution.
+        '';
+      };
+
+      serviceDependencies = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = defaultDependencies nixosConfig;
+        defaultText = lib.literalMD "The enabled local Matrix homeserver units.";
+        description = "Systemd units to want and wait for before starting the bridge, but not registration generation.";
+      };
+
+      registerToSynapse = lib.mkOption {
+        type = lib.types.bool;
+        default = nixosConfig.services.matrix-synapse.enable;
+        defaultText = lib.literalExpression "config.services.matrix-synapse.enable";
+        description = ''
+          Whether to add the bridge's application-service registration file to
+          `services.matrix-synapse.settings.app_service_config_files` and order
+          registration generation before Synapse starts.
+        '';
+      };
+
+      rateLimited = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Whether the application service registration should be rate-limited by the homeserver.";
+      };
+    };
+
+  mkInstanceData =
+    {
+      nixosConfig,
+      bridgeCfg,
+      name,
+      serviceName ? "mautrix-${name}",
+      registrationName ? name,
+      secretPrefix ? lib.toUpper registrationName,
+      schema ? "bridgev2",
+      executable ? "mautrix-${name}",
+      description,
+      optionPath ? "services.${serviceName}",
+      extraPackages ? [ ],
+      memoryDenyWriteExecute ? false,
+      extraAssertions ? [ ],
+      extraWarnings ? [ ],
+    }:
+    let
+      unit = serviceName;
+      registrationUnit = "${unit}-registration.service";
+      registrar = "mxreg-${lib.removePrefix "mautrix-" unit}";
+      registrationDir = dirOf bridgeCfg.registrationFile;
+      legacyRegistration = "${dataDir}/${registrationName}-registration.yaml";
+      importUnit = "${unit}-import-registration";
+      dataDir = resolveDataDir bridgeCfg.dataDir;
+      isUnderVarLib = lib.hasPrefix "/var/lib/" dataDir;
+      settingsFile = "${dataDir}/config.yaml";
+      configFile = format.generate "${unit}.json" bridgeCfg.settings;
+      envFiles =
+        lib.optional (bridgeCfg.environmentFile != null) bridgeCfg.environmentFile
+        ++ bridgeCfg.environmentFiles;
+      executablePath = lib.getExe' bridgeCfg.package executable;
+      commonServiceConfig =
+        sandbox
+        // {
+          User = unit;
+          Group = unit;
+          WorkingDirectory = dataDir;
+          EnvironmentFile = envFiles;
+        }
+        // (
+          if isUnderVarLib then
+            {
+              StateDirectory = lib.removePrefix "/var/lib/" dataDir;
+              StateDirectoryMode = "0750";
+            }
+          else
+            {
+              ReadWritePaths = [ dataDir ];
+            }
+        );
+    in
+    {
+      inherit unit registrationUnit registrar;
+      inherit (bridgeCfg) registrationFile;
+      registerToSynapse = bridgeCfg.registerToSynapse && nixosConfig.services.matrix-synapse.enable;
+
+      assertions = [
+        {
+          assertion = builtins.match "[a-zA-Z0-9_-]+" unit != null && builtins.stringLength unit <= 31;
+          message = "${optionPath}: service/user name '${unit}' must be a valid system user name (at most 31 characters).";
+        }
+        {
+          assertion =
+            bridgeCfg.settings.homeserver.domain or "" != ""
+            && bridgeCfg.settings.homeserver.address or "" != "";
+          message = "${optionPath}.settings.homeserver.{address,domain} must be set.";
+        }
+        {
+          assertion = bridgeCfg.settings.bridge.permissions or { } != { };
+          message = "${optionPath}.settings.bridge.permissions must not be empty.";
+        }
+        {
+          assertion =
+            !(bridgeCfg.settings.public_media.enabled or false)
+            || (bridgeCfg.settings.public_media.signing_key or "") != "";
+          message = "${optionPath}.settings.public_media.signing_key must be configured when public_media is enabled.";
+        }
+        {
+          assertion =
+            !(bridgeCfg.settings.direct_media.enabled or false)
+            || (bridgeCfg.settings.direct_media.server_key or "") != "";
+          message = "${optionPath}.settings.direct_media.server_key must be configured when direct_media is enabled.";
+        }
+        {
+          assertion = !bridgeCfg.registerToSynapse || nixosConfig.services.matrix-synapse.enable;
+          message = "${optionPath}.registerToSynapse requires services.matrix-synapse.enable.";
+        }
+        {
+          assertion =
+            dataDir != ""
+            && dataDir != "/var/lib"
+            && !(lib.hasPrefix "${dataDir}/" "/var/lib/mautrix-registrations/")
+            && !(lib.hasPrefix "/var/lib/mautrix-registrations/" "${dataDir}/")
+            && !lib.hasInfix "//" dataDir
+            && !lib.any (
+              part:
+              lib.elem part [
+                "."
+                ".."
+              ]
+            ) (lib.splitString "/" dataDir);
+          message = "${optionPath}.dataDir must be a dedicated directory outside the registration tree without '.', '..', or empty path segments.";
+        }
+      ]
+      ++ extraAssertions;
+
+      warnings =
+        lib.optional (
+          bridgeCfg.environmentFile != null
+        ) "${optionPath}.environmentFile is deprecated; use ${optionPath}.environmentFiles instead."
+        ++
+          lib.optional (!lib.hasPrefix "/" bridgeCfg.dataDir)
+            "${optionPath}.dataDir should be an absolute path (e.g. \"/var/lib/${bridgeCfg.dataDir}\"); relative paths are deprecated."
+        ++ extraWarnings;
+
+      user = {
+        ${registrar} = {
+          isSystemUser = true;
+          group = registrar;
+          description = "${description} registration generator";
+        };
+        ${unit} = {
+          isSystemUser = true;
+          group = unit;
+          home = dataDir;
+          description = "${description} user";
+        };
+      };
+
+      group = {
+        ${unit} = { };
+        ${registrar} = { };
+      };
+
+      tmpfilesRules = lib.optional (!isUnderVarLib) "d ${dataDir} 0750 ${unit} ${unit} -";
+
+      services = {
+        # Read old files as their original owner, never as root. On subsequent
+        # boots the registrar's own copy is authoritative.
+        ${importUnit} = {
+          description = "Import the legacy ${description} registration";
+          unitConfig.ConditionPathExists = [
+            "!${bridgeCfg.registrationFile}"
+            legacyRegistration
+          ];
+          serviceConfig = sandbox // {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            User = unit;
+            Group = registrar;
+            SupplementaryGroups = [ unit ];
+            RuntimeDirectory = importUnit;
+            RuntimeDirectoryMode = "0750";
+            ExecStart = lib.escapeShellArgs [
+              "${pkgs.coreutils}/bin/install"
+              "-m0640"
+              legacyRegistration
+              "/run/${importUnit}/registration.yaml"
+            ];
+          };
+        };
+        "${unit}-registration" = {
+          description = "Prepare ${description} configuration and registration";
+          requires = [ "${importUnit}.service" ];
+          after = [ "${importUnit}.service" ];
+          restartTriggers = [ configFile ];
+          serviceConfig = sandbox // {
+            User = registrar;
+            # Only the daemon reads the rendered config; only the registration
+            # gets the reader group shared with Synapse.
+            Group = unit;
+            SupplementaryGroups = [ registrar ];
+            StateDirectory = lib.removePrefix "/var/lib/" registrationDir;
+            StateDirectoryMode = "0711";
+            WorkingDirectory = registrationDir;
+            EnvironmentFile = envFiles;
+            Type = "oneshot";
+            RemainAfterExit = true;
+            ExecStart = lib.escapeShellArgs [
+              (lib.getExe generateRegistration)
+              configFile
+              (toString bridgeCfg.registrationFile)
+              executablePath
+              schema
+              secretPrefix
+              (lib.boolToString bridgeCfg.rateLimited)
+              "/run/${importUnit}/registration.yaml"
+              registrar
+            ];
+          };
+        };
+
+        ${unit} = {
+          inherit description;
+          wantedBy = [ "multi-user.target" ];
+          requires = [ registrationUnit ];
+          wants = [
+            "network-online.target"
+          ]
+          ++ bridgeCfg.serviceDependencies;
+          after = [
+            "network-online.target"
+            registrationUnit
+          ]
+          ++ bridgeCfg.serviceDependencies;
+          path = [
+            pkgs.ffmpeg-headless
+          ]
+          ++ extraPackages;
+          environment.HOME = dataDir;
+          preStart = ''
+            install -m0600 ${lib.escapeShellArg "${registrationDir}/config.yaml"} config.yaml.new
+            mv -T config.yaml.new config.yaml
+          '';
+          restartTriggers = [ configFile ];
+          serviceConfig = commonServiceConfig // {
+            Type = "simple";
+            PrivateUsers = true;
+            MemoryDenyWriteExecute = lib.mkIf memoryDenyWriteExecute true;
+            Restart = "on-failure";
+            RestartSec = "30s";
+            ExecStart = lib.escapeShellArgs [
+              executablePath
+              "--config=${settingsFile}"
+            ];
+          };
+        };
+      };
+    };
+
+  mkBridgesConfig =
+    instances:
+    let
+      built = map mkInstanceData instances;
+      registered = lib.filter (b: b.registerToSynapse) built;
+    in
+    {
+      assertions = lib.concatMap (b: b.assertions) built;
+      warnings = lib.concatMap (b: b.warnings) built;
+      users.users =
+        lib.foldl' (acc: b: acc // b.user) { } built
+        // lib.optionalAttrs (registered != [ ]) {
+          matrix-synapse.extraGroups = map (b: b.registrar) registered;
+        };
+      users.groups = lib.foldl' (acc: b: acc // b.group) { } built;
+      systemd.tmpfiles.rules = lib.concatMap (b: b.tmpfilesRules) built;
+      services.matrix-synapse = lib.mkIf (registered != [ ]) {
+        settings.app_service_config_files = map (b: b.registrationFile) registered;
+      };
+      systemd.services = lib.mkMerge (
+        [
+          {
+            # Workers require the main process, so this also orders worker startup.
+            matrix-synapse = lib.mkIf (registered != [ ]) {
+              wants = map (b: b.registrationUnit) registered;
+              after = map (b: b.registrationUnit) registered;
+            };
+          }
+        ]
+        ++ map (b: b.services) built
+      );
+    };
+
+  mkBridge =
+    {
+      nixosConfig,
+      name,
+      serviceName ? "mautrix-${name}",
+      registrationName ? name,
+      secretPrefix ? lib.toUpper registrationName,
+      schema ? "bridgev2",
+      executable ? "mautrix-${name}",
+      description,
+      packageOption ? lib.mkPackageOption pkgs "mautrix-${name}" { },
+      defaultDataDir ? "/var/lib/${serviceName}",
+      defaultDataDirText ? lib.literalExpression ''"${defaultDataDir}"'',
+      allowRelativeDataDir ? false,
+      defaultSettings ? { },
+      settingsDescription,
+      settingsExample ? null,
+      settingsDefaultText ? null,
+      extraPackages ? [ ],
+      memoryDenyWriteExecute ? false,
+      extraAssertions ? [ ],
+      extraWarnings ? [ ],
+    }:
+    let
+      bridgeCfg = nixosConfig.services.${serviceName};
+    in
+    {
+      options.services.${serviceName} = mkBridgeOptions {
+        inherit
+          nixosConfig
+          bridgeCfg
+          name
+          serviceName
+          registrationName
+          secretPrefix
+          schema
+          description
+          packageOption
+          defaultDataDir
+          defaultDataDirText
+          allowRelativeDataDir
+          defaultSettings
+          settingsDescription
+          settingsExample
+          settingsDefaultText
+          ;
+      };
+
+      config = lib.mkIf bridgeCfg.enable (
+        lib.mkMerge [
+          {
+            services.${serviceName}.settings.homeserver = defaultHomeserverSettings nixosConfig;
+          }
+          (mkBridgesConfig [
+            {
+              inherit
+                nixosConfig
+                bridgeCfg
+                name
+                serviceName
+                registrationName
+                secretPrefix
+                schema
+                executable
+                description
+                extraPackages
+                memoryDenyWriteExecute
+                extraAssertions
+                extraWarnings
+                ;
+            }
+          ])
+        ]
+      );
+    };
+in
+{
+  inherit
+    defaultDependencies
+    defaultHomeserverSettings
+    format
+    logging
+    mkBridge
+    mkBridgesConfig
+    mkBridgeOptions
+    resolveDataDir
+    ;
+}
diff --git a/nixos/modules/services/matrix/mautrix/generate-registration.sh b/nixos/modules/services/matrix/mautrix/generate-registration.sh
new file mode 100644
index 000000000000..f697839de039
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/generate-registration.sh
@@ -0,0 +1,72 @@
+config_template="$1"
+registration_file="$2"
+executable="$3"
+schema="$4"
+secret_prefix="$5"
+rate_limited="$6"
+legacy_registration="$7"
+registration_group="$8"
+
+umask 0077
+state_dir=$PWD
+stage=$(mktemp -d "$state_dir/.stage.XXXXXXXX")
+trap 'rm -rf -- "$stage"' EXIT
+cd "$stage"
+mautrix-substitute-config "$config_template" config.yaml.tmp
+mv config.yaml.tmp config.yaml
+
+# Keep the common secret interface independent of the upstream schema.
+# shellcheck disable=SC2016
+yq -Y \
+  --arg schema "$schema" \
+  --arg prefix "$secret_prefix" '
+  (env["MAUTRIX_" + $prefix + "_BRIDGE_LOGIN_SHARED_SECRET"] // env.MAUTRIX_BRIDGE_LOGIN_SHARED_SECRET) as $secret
+  | if ($secret // "") == "" then .
+    elif $schema == "bridgev2" then .double_puppet.secrets[.homeserver.domain] = $secret
+    else .bridge.login_shared_secret_map[.homeserver.domain] = $secret end
+' config.yaml > config.yaml.tmp
+mv config.yaml.tmp config.yaml
+
+# Explicit tokens take precedence; otherwise retain the existing registration.
+previous_registration=$registration_file
+if [ ! -f "$previous_registration" ]; then
+  previous_registration=$legacy_registration
+fi
+if [ -f "$previous_registration" ]; then
+  cp "$previous_registration" registration.yaml.old
+  # shellcheck disable=SC2016
+  yq -sY '
+    def configured: . != null and . != "" and . != "generate"
+      and . != "This value is generated when generating the registration";
+    .[1] as $registration | .[0]
+    | if (.appservice.as_token | configured) then . else .appservice.as_token = $registration.as_token end
+    | if (.appservice.hs_token | configured) then . else .appservice.hs_token = $registration.hs_token end
+  ' config.yaml registration.yaml.old > config.yaml.tmp
+  mv config.yaml.tmp config.yaml
+else
+  echo "{}" > registration.yaml.old
+fi
+
+# Registration generation may rewrite the input and rotate its tokens.
+cp config.yaml config-registration.yaml
+"$executable" --generate-registration \
+  --config=config-registration.yaml --registration=registration.yaml.new
+# shellcheck disable=SC2016
+yq -sY \
+  --argjson rate_limited "$rate_limited" '
+  def configured: . != null and . != "" and . != "generate"
+    and . != "This value is generated when generating the registration";
+  .[0] as $config | .[1] as $new_reg | .[2] as $old_reg | $new_reg
+  | if ($config.appservice.as_token | configured) then .as_token = $config.appservice.as_token else . end
+  | if ($config.appservice.hs_token | configured) then .hs_token = $config.appservice.hs_token else . end
+  | if ($old_reg | type == "object" and has("sender_localpart")) then .sender_localpart = $old_reg.sender_localpart else . end
+  | .rate_limited = $rate_limited
+' config.yaml registration.yaml.new registration.yaml.old > registration.yaml.tmp
+yq -sY '
+  .[0].appservice.as_token = .[1].as_token
+  | .[0].appservice.hs_token = .[1].hs_token | .[0]
+' config.yaml registration.yaml.tmp > config.yaml.tmp
+chgrp "$registration_group" registration.yaml.tmp
+chmod 640 config.yaml.tmp registration.yaml.tmp
+mv -T config.yaml.tmp "$state_dir/config.yaml"
+mv -T registration.yaml.tmp "$registration_file"
diff --git a/nixos/modules/services/matrix/mautrix/substitute-config.py b/nixos/modules/services/matrix/mautrix/substitute-config.py
new file mode 100644
index 000000000000..39f98557a0fa
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/substitute-config.py
@@ -0,0 +1,40 @@
+import json
+import os
+import re
+import sys
+
+VAR_RE = re.compile(
+    r"\$\$|\$([A-Za-z_][A-Za-z0-9_]*)|(?:\$\{([A-Za-z_][A-Za-z0-9_]*)\})"
+)
+
+
+def sub(m):
+    if m.group(0) == "$$":
+        return "$"
+    var = m.group(1) or m.group(2)
+    if var not in os.environ:
+        sys.exit(
+            f"Error: environment variable '{var}' referenced in "
+            "configuration is not set"
+        )
+    return os.environ[var]
+
+
+def walk(n):
+    if isinstance(n, dict):
+        return {k: walk(v) for k, v in n.items()}
+    if isinstance(n, list):
+        return [walk(v) for v in n]
+    if isinstance(n, str):
+        res = VAR_RE.sub(sub, n)
+        if res.startswith("json::"):
+            return json.loads(res[6:])
+        return res
+    return n
+
+
+with open(sys.argv[1]) as f:
+    data = json.load(f)
+
+with open(sys.argv[2], "w") as f:
+    json.dump(walk(data), f)
diff --git a/nixos/modules/services/matrix/mautrix/telegram.md b/nixos/modules/services/matrix/mautrix/telegram.md
new file mode 100644
index 000000000000..3004926ed852
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/telegram.md
@@ -0,0 +1,41 @@
+# Mautrix-Telegram {#module-services-mautrix-telegram}
+
+Mautrix-Telegram bridges Matrix and Telegram. For a new installation, create a
+private environment file containing `TELEGRAM_API_ID` and `TELEGRAM_API_HASH`,
+then configure the bridge:
+
+```nix
+{
+  services.mautrix-telegram = {
+    enable = true;
+    environmentFiles = [ "/etc/mautrix/telegram.env" ];
+    settings = {
+      bridge.permissions."@alice:example.org" = "user";
+      network.api_id = "json::$TELEGRAM_API_ID";
+      network.api_hash = "$TELEGRAM_API_HASH";
+    };
+  };
+}
+```
+
+Use the path provided by your secret manager, or create a root-owned file with
+mode `0600`. The module does not create it. Set `settings.homeserver.address`
+and `settings.homeserver.domain` if the defaults do not match your homeserver.
+
+## Migrate from the Python bridge {#module-services-mautrix-telegram-migrate}
+
+Stop the Python bridge and back up its database, configuration, and appservice
+registration. Update the NixOS settings before running the packaged Go bridge
+(26.09) against the existing database to migrate it.
+
+Use `settings.network` for MTProto credentials and `settings.database` for the
+database connection. Preserve the original encryption pickle key if encryption
+was enabled. The Go module uses `config.yaml`, not the old `config.json`.
+Archive the old configuration securely after verifying the migration; moving it
+does not migrate the database.
+
+Existing Telegram and Matrix messages are not erased by migration. In a
+multi-user bridge, only one user keeps the original portal for a Telegram group
+that is not a supergroup. New portal rooms do not inherit that room's history.
+See the [upstream migration notes](https://github.com/mautrix/telegram/releases/tag/v0.2604.0)
+for relaybot, group portal, and management room changes.
diff --git a/nixos/modules/services/matrix/mautrix/telegram.nix b/nixos/modules/services/matrix/mautrix/telegram.nix
new file mode 100644
index 000000000000..e2596c5e246a
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/telegram.nix
@@ -0,0 +1,74 @@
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
+      name = "telegram";
+      description = "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge";
+      extraPackages = [ pkgs.lottieconverter ];
+      defaultSettings = {
+        network.displayname_template = "{{ if .Deleted }}Deleted account {{ .UserID }}{{ else }}{{ .FullName }}{{ end }}";
+        bridge = {
+          command_prefix = "!tg";
+          relay.enabled = true;
+          permissions."*" = "relay";
+        };
+        appservice = {
+          port = 29317;
+          id = "telegram";
+          bot = {
+            username = "telegrambot";
+            displayname = "Telegram Bridge Bot";
+          };
+          username_template = "telegram_{{.}}";
+        };
+      };
+      settingsDescription = ''
+        {file}`config.yaml` configuration as a Nix attribute set.
+        Configuration options should match those described in the example configuration.
+        Get an example configuration by executing `mautrix-telegram -c example.yaml --generate-example-config`.
+        Secret tokens (including MTProto API credentials `network.api_id` and `network.api_hash`)
+        should be specified using {option}`environmentFiles` instead of this world-readable
+        attribute set. Reference the API ID with `json::$TELEGRAM_API_ID` to read
+        it as an integer, and the API hash with `$TELEGRAM_API_HASH` to keep it a string.
+      '';
+      settingsExample = lib.literalExpression ''
+        {
+          homeserver = {
+            address = "http://localhost:8008";
+            domain = "example.com";
+          };
+          bridge.permissions = {
+            "example.com" = "user";
+            "@admin:example.com" = "admin";
+          };
+          network = {
+            api_id = "json::$TELEGRAM_API_ID";
+            api_hash = "$TELEGRAM_API_HASH";
+          };
+        }
+      '';
+      settingsDefaultText = lib.literalMD ''
+        Default `sqlite3-fk-wal` database under `dataDir`, appservice listening on
+        `127.0.0.1:29317` (`http://127.0.0.1:<port>`), stdout logging, and
+        `bridge.permissions."*" = "relay"`.
+      '';
+    })
+  ];
+
+  meta = {
+    doc = ./telegram.md;
+    maintainers = with lib.maintainers; [
+      euxane
+      vskilet
+    ];
+  };
+}
diff --git a/pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch b/pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch
deleted file mode 100644
index a1a732bbbeab..000000000000
--- a/pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From f4a612e1c8501d2a1683003bb121daa6d46155ca Mon Sep 17 00:00:00 2001
-From: Maximilian Bosch <maximilian@mbosch.me>
-Date: Sun, 29 Nov 2020 20:45:16 +0100
-Subject: [PATCH 1/2] Re-add entrypoint
-
----
- setup.py | 6 ++++++
- 1 file changed, 6 insertions(+)
-
-diff --git a/setup.py b/setup.py
-index ea001e5..e1ca536 100644
---- a/setup.py
-+++ b/setup.py
-@@ -54,6 +54,12 @@ setuptools.setup(
-     extras_require=extras_require,
-     python_requires="~=3.7",
-
-+    entry_points={
-+        'console_scripts': [
-+            'mautrix-telegram=mautrix_telegram.__main__:main'
-+        ]
-+    },
-+
-     classifiers=[
-         "Development Status :: 4 - Beta",
-         "License :: OSI Approved :: GNU Affero General Public License v3 or later (AGPLv3+)",
-
diff --git a/pkgs/by-name/ma/mautrix-telegram/0002-use-importlib-resources.patch b/pkgs/by-name/ma/mautrix-telegram/0002-use-importlib-resources.patch
deleted file mode 100644
index bcacda11ca52..000000000000
--- a/pkgs/by-name/ma/mautrix-telegram/0002-use-importlib-resources.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/mautrix_telegram/web/public/__init__.py b/mautrix_telegram/web/public/__init__.py
-index cde3735..d911779 100644
---- a/mautrix_telegram/web/public/__init__.py
-+++ b/mautrix_telegram/web/public/__init__.py
-@@ -23,7 +23,7 @@ import time
- 
- from aiohttp import web
- from mako.template import Template
--import pkg_resources
-+from importlib.resources import files
- 
- from mautrix.types import UserID
- from mautrix.util.signed_token import sign_token, verify_token
-@@ -45,11 +45,11 @@ class PublicBridgeWebsite(AuthAPI):
-         self.secret_key = "".join(random.choices(string.ascii_lowercase + string.digits, k=64))
- 
-         self.login = Template(
--            pkg_resources.resource_string("mautrix_telegram", "web/public/login.html.mako")
-+            files("mautrix_telegram").joinpath("web/public/login.html.mako").read_bytes()
-         )
- 
-         self.mx_login = Template(
--            pkg_resources.resource_string("mautrix_telegram", "web/public/matrix-login.html.mako")
-+            files("mautrix_telegram").joinpath("web/public/matrix-login.html.mako").read_bytes()
-         )
- 
-         self.app = web.Application(loop=loop)
-@@ -58,7 +58,7 @@ class PublicBridgeWebsite(AuthAPI):
-         self.app.router.add_route("GET", "/matrix-login", self.get_matrix_login)
-         self.app.router.add_route("POST", "/matrix-login", self.post_matrix_login)
-         self.app.router.add_static(
--            "/", pkg_resources.resource_filename("mautrix_telegram", "web/public/")
-+            "/", str(files("mautrix_telegram").joinpath("web/public/"))
-         )
- 
-     def make_token(self, mxid: str, endpoint: str = "/login", expires_in: int = 900) -> str:
diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
index 2f6546a74b33..856de0b9f6f0 100644
--- a/pkgs/by-name/ma/mautrix-telegram/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram/package.nix
@@ -1,115 +1,52 @@
 {
   lib,
-  fetchPypi,
+  stdenv,
+  nix-update-script,
+  buildGoModule,
   fetchFromGitHub,
-  python3,
-  openssl,
-
-  withE2BE ? true,
+  olm,
+  withGoolm ? false,
 }:
 
-let
-  # tulir-telethon is a fork of telethon used only by mautrix-telegram. It is
-  # built standalone rather than via telethon.overrideAttrs so it does not
-  # inherit telethon's `disabled = pythonAtLeast "3.14"` (which exists only
-  # because telethon's *tests* fail on 3.14). This fork skips the test suite.
-  #
-  # Kept as a local let binding rather than a top-level package: the upstream
-  # Python version is EOL (being rewritten in Go), so splitting it out would
-  # only add maintenance surface for code that will soon be replaced.
-  tulir-telethon = python3.pkgs.buildPythonPackage {
-    pname = "tulir_telethon";
-    version = "1.99.0a6";
-    pyproject = true;
-    src = fetchFromGitHub {
-      owner = "tulir";
-      repo = "Telethon";
-      tag = "v1.99.0a6";
-      hash = "sha256-ulnA+xKbZDOTzXYmF9oBWNBNhgxSiF+mKx1ijoCyo/w=";
-    };
-    postPatch = ''
-      substituteInPlace telethon/crypto/libssl.py --replace-fail \
-        "ctypes.util.find_library('ssl')" "'${lib.getLib openssl}/lib/libssl.so'"
-    '';
-    build-system = [
-      python3.pkgs.setuptools
-    ];
-    dependencies = with python3.pkgs; [
-      pyaes
-      rsa
-    ];
-    dontUsePytestCheck = true;
-  };
-in
-python3.pkgs.buildPythonApplication (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "mautrix-telegram";
-  version = "0.15.3";
-  pyproject = true;
+  version = "26.09";
+  tag = "v0.2609.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "telegram";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-w3BqWyAJV/lZPoOFDzxhootpw451lYruwM9efwS6cEc=";
+    inherit (finalAttrs) tag;
+    hash = "sha256-M8kQap14MRh3tlqOe7JxLkJlsNsJY/COztv0AqvdgF0=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  vendorHash = "sha256-qW/v/QmhQRF2SAMUNXE2mfVGVEp+DU3gESWVRKHqfGM=";
 
-  patches = [
-    ./0001-Re-add-entrypoint.patch
-    ./0002-use-importlib-resources.patch
+  ldflags = [
+    "-X"
+    "main.Tag=${finalAttrs.tag}"
   ];
 
-  pythonRelaxDeps = [
-    "mautrix"
-    "ruamel.yaml"
-  ];
+  buildInputs = (lib.optional (!withGoolm) olm) ++ [ stdenv.cc.cc.lib ];
 
-  dependencies =
-    with python3.pkgs;
-    [
-      ruamel-yaml
-      python-magic
-      commonmark
-      aiohttp
-      yarl
-      (mautrix.override { withOlm = withE2BE; })
-      tulir-telethon
-      asyncpg
-      mako
-      setuptools
-      # speedups
-      cryptg
-      aiodns
-      brotli
-      # qr_login
-      pillow
-      qrcode
-      # formattednumbers
-      phonenumbers
-      # metrics
-      prometheus-client
-      # sqlite
-      aiosqlite
-      # proxy support
-      pysocks
-    ]
-    ++ lib.optionals withE2BE [
-      # e2be
-      python-olm
-      pycryptodome
-      unpaddedbase64
-    ];
-
-  # has no tests
   doCheck = false;
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  tags = lib.optional withGoolm "goolm";
+
   meta = {
     homepage = "https://github.com/mautrix/telegram";
     description = "Matrix-Telegram hybrid puppeting/relaybot bridge";
     license = lib.licenses.agpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
+      bartoostveen
       nyanloutre
       nickcao
     ];
