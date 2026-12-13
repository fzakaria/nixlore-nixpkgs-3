From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/jellystat: update for Jellystat v2
Date: Sun, 13 Dec 2026 08:04:38 +0000
Message-ID: <601738.patch.175134cf9150@nixpkgs.nixlore.dev>
In-Reply-To: <601738@nixpkgs.nixlore.dev>
References: <601738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601738/commits/175134cf915003d0ecf0138ceae70c13f0db1cc2
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename the options to v2's variables (JWT_KEY, DB_*), add port and listenAddress, use a new jellystat_v2 database on systems with a stateVersion before 27.05, and refuse to start on a database that holds Jellystat v1 data.
---
 nixos/doc/manual/redirects.json               |   6 +
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/services/misc/jellystat.md      |  68 +++++--
 nixos/modules/services/misc/jellystat.nix     | 185 ++++++++++++------
 nixos/tests/jellystat.nix                     |  55 ++++--
 5 files changed, 220 insertions(+), 96 deletions(-)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 2cd852b0934a..542a309d6485 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -8,6 +8,9 @@
   "module-services-jellystat-external-database": [
     "index.html#module-services-jellystat-external-database"
   ],
+  "module-services-jellystat-migrating": [
+    "index.html#module-services-jellystat-migrating"
+  ],
   "module-services-jellystat-paths": [
     "index.html#module-services-jellystat-paths"
   ],
@@ -20,6 +23,9 @@
   "module-services-jellystat-troubleshooting": [
     "index.html#module-services-jellystat-troubleshooting"
   ],
+  "module-services-jellystat-updates": [
+    "index.html#module-services-jellystat-updates"
+  ],
   "module-services-mesh-llm": [
     "index.html#module-services-mesh-llm"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 827c6945e3ca..9ec6eaf7f8a8 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -41,6 +41,8 @@
 
 - `services.wiki-js.package` has been added and must be explicity set if `system.stateVersion` is older than 27.05, otherwise it defaults to `wiki-js_3`
 
+- `jellystat` was updated to 2.0.1, a rewrite of Jellystat that moved to [JellyStat/Jellystat](https://github.com/JellyStat/Jellystat). It needs a new database and keeps only the watch history from v1, which you carry over by restoring a v1 backup. [services.jellystat](#opt-services.jellystat.enable) changed with it: `secretFiles.JWT_SECRET` is now `secretFiles.JWT_KEY` and must be at least 32 characters, the `POSTGRES_*` settings are now `DB_*`, and `JS_PORT` and `JS_LISTEN_IP` are now [](#opt-services.jellystat.port) and [](#opt-services.jellystat.listenAddress). On systems with a `system.stateVersion` older than 27.05 the local database is now `jellystat_v2`, and the service refuses to start on a database that still holds Jellystat v1 data. Take a backup in v1 before upgrading, and see the [migration guide](#module-services-jellystat-migrating).
+
 - `bootvine` was updated to 0.5.0. It now draws with the colours of the terminal it runs on: the keys under `colors` in [](#opt-services.bootvine.settings) take terminal palette indices such as `11`, and `console-palette` was removed. Set the colours themselves with [](#opt-console.colors) or [](#opt-services.kmscon.config). The settings are now written to {file}`/etc/bootvine.toml`, and the units come from the package. `nix run nixpkgs#bootvine -- defaults --format nix` prints every key with its default.
 
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
diff --git a/nixos/modules/services/misc/jellystat.md b/nixos/modules/services/misc/jellystat.md
index 818deeed11cf..7cef1d2a5fb5 100644
--- a/nixos/modules/services/misc/jellystat.md
+++ b/nixos/modules/services/misc/jellystat.md
@@ -1,6 +1,6 @@
 # Jellystat {#module-services-jellystat}
 
-[Jellystat](https://github.com/CyferShepard/Jellystat) is a free and open source statistics and analytics application for Jellyfin servers.
+[Jellystat](https://github.com/JellyStat/Jellystat) is a free and open source statistics app for Jellyfin and Emby servers.
 
 ## Quickstart {#module-services-jellystat-quickstart}
 
@@ -9,36 +9,42 @@
   services.jellystat = {
     enable = true;
     openFirewall = true;
-    secretFiles.JWT_SECRET = "/run/secrets/jellystat-jwt";
+    secretFiles.JWT_KEY = "/run/secrets/jellystat-jwt";
   };
 }
 ```
 
-This configuration creates a local PostgreSQL database named `jellystat`. Jellystat connects to it over the Unix socket in {file}`/run/postgresql` with peer authentication, so no database password is needed.
+The JWT key must be at least 32 characters long. Generate one with `openssl rand -base64 48`.
 
-Open `http://<host>:3000` and create the first user, which becomes the administrator.
+This configuration creates a local PostgreSQL database. Jellystat connects to it over the Unix socket in {file}`/run/postgresql` with peer authentication, so no database password is needed.
+The database is named `jellystat` on systems with a {option}`system.stateVersion` of 27.05 or later, and `jellystat_v2` on older systems, so that it never reuses a Jellystat v1 database.
+
+Open `http://<host>:3000` and follow the setup wizard to create the first user and connect a Jellyfin or Emby server.
 
 ## Configuration {#module-services-jellystat-configuration}
 
-{option}`services.jellystat.settings` maps directly onto the [environment variables](https://github.com/CyferShepard/Jellystat#environmental-variables) documented upstream.
-The module defines the common variables with types and defaults. Any other variable can be added as a string, integer or boolean:
+{option}`services.jellystat.settings` maps directly onto the [environment variables](https://github.com/JellyStat/Jellystat#environment-variables) documented upstream.
+The module defines the database variables with types and defaults. Any other variable can be added as a string, integer or boolean:
 
 ```nix
 {
   services.jellystat.settings = {
     TZ = "Australia/Brisbane";
-    JS_BASE_URL = "/jellystat";
+    REJECT_SELF_SIGNED_CERTIFICATES = false;
   };
 }
 ```
 
+Set the listening address and port with {option}`services.jellystat.listenAddress` and {option}`services.jellystat.port`.
+Jellystat must be served from the root of a domain: it cannot be put below a path such as `/jellystat`.
+
 ## Secrets {#module-services-jellystat-secrets}
 
 {option}`services.jellystat.secretFiles` maps environment variable names to files.
 The module passes each file to the service with systemd `LoadCredential=` and exports its contents at startup, so secrets never enter the Nix store.
 This works with secret-management tools such as sops-nix or agenix.
 
-{option}`services.jellystat.secretFiles.JWT_SECRET` is required. Add other secrets the same way:
+{option}`services.jellystat.secretFiles.JWT_KEY` is required. Add other secrets the same way:
 
 ```nix
 {
@@ -58,31 +64,57 @@ This works with secret-management tools such as sops-nix or agenix.
     database.createLocally = false;
 
     settings = {
-      POSTGRES_IP = "db.example.com";
-      POSTGRES_USER = "jellystat";
-      POSTGRES_SSL_ENABLED = true;
+      DB_HOST = "db.example.com";
+      DB_USERNAME = "jellystat";
+      DB_NAME = "jellystat";
     };
 
     secretFiles = {
-      JWT_SECRET = "/run/secrets/jellystat-jwt";
-      POSTGRES_PASSWORD = "/run/secrets/jellystat-db-password";
+      JWT_KEY = "/run/secrets/jellystat-jwt";
+      DB_PASSWORD = "/run/secrets/jellystat-db-password";
     };
   };
 }
 ```
 
-{option}`services.jellystat.secretFiles.POSTGRES_PASSWORD` is required when {option}`services.jellystat.database.createLocally` is disabled.
+{option}`services.jellystat.secretFiles.DB_PASSWORD` is required when {option}`services.jellystat.database.createLocally` is disabled.
 
 ## Directories {#module-services-jellystat-paths}
 
-By default, Jellystat stores its state in {file}`/var/lib/jellystat`:
-
-- {file}`/var/lib/jellystat/backups`, set as `JS_BACKUP_DIR`
-- {file}`/var/lib/jellystat/env`, set as `JS_ENV_DIR`
+By default, Jellystat stores its state in {file}`/var/lib/jellystat`, and its backups in {file}`/var/lib/jellystat/backups`.
 
 Change the location with {option}`services.jellystat.dataDir`.
 The module creates the directories automatically: through `StateDirectory=` below {file}`/var/lib`, and through systemd-tmpfiles anywhere else.
 
+## Updates {#module-services-jellystat-updates}
+
+The web interface is built from source and installed with the package.
+Jellystat's own update checks and its in-app UI updater are turned off: updates come through nixpkgs.
+
+## Migrating from Jellystat v1 {#module-services-jellystat-migrating}
+
+Jellystat v2 is a rewrite and uses a new database. Only the watch history moves over from v1: users, libraries and items are synced again from the media server, and Jellystat accounts, settings and API keys have to be set up again.
+
+1. Before upgrading, open Jellystat v1, go to **Settings → Backup**, create a backup and download it.
+2. Rename the v1 options:
+
+   | Jellystat v1                    | Jellystat v2                              |
+   | ------------------------------- | ----------------------------------------- |
+   | `secretFiles.JWT_SECRET`        | `secretFiles.JWT_KEY` (32+ characters)    |
+   | `secretFiles.POSTGRES_PASSWORD` | `secretFiles.DB_PASSWORD`                 |
+   | `settings.POSTGRES_IP`          | `settings.DB_HOST`                        |
+   | `settings.POSTGRES_PORT`        | `settings.DB_PORT`                        |
+   | `settings.POSTGRES_USER`        | `settings.DB_USERNAME`                    |
+   | `settings.POSTGRES_DB`          | `settings.DB_NAME`                        |
+   | `settings.JS_PORT`              | {option}`services.jellystat.port`          |
+   | `settings.JS_LISTEN_IP`         | {option}`services.jellystat.listenAddress` |
+
+   `JS_BASE_URL` and `JS_ENV_DIR` have no replacement.
+3. Rebuild. On systems with a {option}`system.stateVersion` older than 27.05, v2 uses a new local database named `jellystat_v2`, and the v1 database `jellystat` is left untouched.
+4. Open Jellystat, follow the setup wizard and add the same Jellyfin or Emby server that v1 tracked.
+5. Go to **Settings → Backups**, upload the v1 backup and restore it.
+6. Once you are happy with the result, the v1 database can be dropped with `sudo -u postgres dropdb jellystat`.
+
 ## Troubleshooting {#module-services-jellystat-troubleshooting}
 
 ```ShellSession
diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
index f968929c475a..12f826a2d3f0 100644
--- a/nixos/modules/services/misc/jellystat.nix
+++ b/nixos/modules/services/misc/jellystat.nix
@@ -1,6 +1,7 @@
 {
   lib,
   config,
+  options,
   pkgs,
   ...
 }:
@@ -17,15 +18,54 @@ let
   toEnvValue = v: if lib.isBool v then lib.boolToString v else toString v;
 
   secretFiles = lib.filterAttrs (_: v: v != null) cfg.secretFiles;
+
+  # Jellystat v2 must not reuse a Jellystat v1 database, which systems from
+  # before 27.05 may still have under the name `jellystat`.
+  defaultDatabase =
+    if lib.versionOlder config.system.stateVersion "27.05" then "jellystat_v2" else "jellystat";
+
+  # Variables of Jellystat v1 that v2 no longer reads, and what replaces them.
+  v1Variables = {
+    JS_PORT = "services.jellystat.port";
+    JS_LISTEN_IP = "services.jellystat.listenAddress";
+    JS_BASE_URL = "nothing: v2 can only be served from the root of a domain";
+    JS_ENV_DIR = "nothing";
+    POSTGRES_IP = "services.jellystat.settings.DB_HOST";
+    POSTGRES_PORT = "services.jellystat.settings.DB_PORT";
+    POSTGRES_USER = "services.jellystat.settings.DB_USERNAME";
+    POSTGRES_DB = "services.jellystat.settings.DB_NAME";
+    POSTGRES_PASSWORD = "services.jellystat.secretFiles.DB_PASSWORD";
+    JWT_SECRET = "services.jellystat.secretFiles.JWT_KEY";
+  };
+  # Whether the configuration chose a database itself, rather than relying on
+  # the default, which changed with Jellystat v2.
+  databaseNameSet = lib.any (def: def ? DB_NAME) options.services.jellystat.settings.definitions;
+
+  usedV1Variables = lib.filter (name: cfg.settings ? ${name} || cfg.secretFiles ? ${name}) (
+    lib.attrNames v1Variables
+  );
 in
 {
   options.services.jellystat = {
-    enable = lib.mkEnableOption "Jellystat, a statistics app for Jellyfin";
+    enable = lib.mkEnableOption "Jellystat, a statistics app for Jellyfin and Emby";
 
     package = lib.mkPackageOption pkgs "jellystat" { };
 
     openFirewall = lib.mkEnableOption "opening the firewall for Jellystat's HTTP port";
 
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 3000;
+      description = "Port Jellystat listens on.";
+    };
+
+    listenAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "0.0.0.0";
+      example = "[::]";
+      description = "Address Jellystat listens on. Wrap IPv6 addresses in brackets.";
+    };
+
     user = lib.mkOption {
       type = lib.types.str;
       default = defaultUser;
@@ -35,24 +75,24 @@ in
       '';
     };
 
-    dataDir = lib.mkOption {
+    group = lib.mkOption {
       type = lib.types.str;
-      default = "/var/lib/jellystat";
+      default = defaultGroup;
       description = ''
-        Persistent Jellystat state directory, holding the `backups` and `env`
-        subdirectories.
-
-        Directories below {file}`/var/lib` are managed with systemd's
-        `StateDirectory=`, other locations with systemd-tmpfiles.
+        Group under which Jellystat runs. The group is only created
+        automatically when left at the default.
       '';
     };
 
-    group = lib.mkOption {
+    dataDir = lib.mkOption {
       type = lib.types.str;
-      default = defaultGroup;
+      default = "/var/lib/jellystat";
       description = ''
-        Group under which Jellystat runs. The group is only created
-        automatically when left at the default.
+        Persistent Jellystat state directory. Backups are kept in its
+        `backups` subdirectory.
+
+        Directories below {file}`/var/lib` are managed with systemd's
+        `StateDirectory=`, other locations with systemd-tmpfiles.
       '';
     };
 
@@ -77,19 +117,7 @@ in
         );
 
         options = {
-          JS_PORT = lib.mkOption {
-            type = lib.types.port;
-            default = 3000;
-            description = "Port Jellystat listens on.";
-          };
-
-          JS_LISTEN_IP = lib.mkOption {
-            type = lib.types.str;
-            default = "0.0.0.0";
-            description = "Address Jellystat listens on.";
-          };
-
-          POSTGRES_IP = lib.mkOption {
+          DB_HOST = lib.mkOption {
             type = lib.types.str;
             default = "/run/postgresql";
             description = ''
@@ -97,37 +125,41 @@ in
             '';
           };
 
-          POSTGRES_PORT = lib.mkOption {
+          DB_PORT = lib.mkOption {
             type = lib.types.port;
             default = config.services.postgresql.settings.port;
             defaultText = lib.literalExpression "config.services.postgresql.settings.port";
             description = "PostgreSQL port.";
           };
 
-          POSTGRES_USER = lib.mkOption {
+          DB_USERNAME = lib.mkOption {
             type = lib.types.str;
             default = cfg.user;
             defaultText = lib.literalExpression "config.services.jellystat.user";
             description = "PostgreSQL user.";
           };
 
-          POSTGRES_DB = lib.mkOption {
+          DB_NAME = lib.mkOption {
             type = lib.types.str;
-            default = cfg.settings.POSTGRES_USER;
-            defaultText = lib.literalExpression "config.services.jellystat.settings.POSTGRES_USER";
-            description = "PostgreSQL database name.";
+            default = defaultDatabase;
+            defaultText = lib.literalExpression ''
+              if lib.versionOlder config.system.stateVersion "27.05" then "jellystat_v2" else "jellystat"
+            '';
+            description = ''
+              PostgreSQL database name. Jellystat v2 needs a database of its
+              own: do not point it at a Jellystat v1 database.
+            '';
           };
         };
       };
       default = { };
       example = {
         TZ = "Australia/Brisbane";
-        JS_BASE_URL = "/jellystat";
-        POSTGRES_SSL_ENABLED = true;
+        REJECT_SELF_SIGNED_CERTIFICATES = false;
       };
       description = ''
         Environment variables passed to Jellystat. See the
-        [upstream documentation](https://github.com/CyferShepard/Jellystat#environmental-variables)
+        [upstream documentation](https://github.com/JellyStat/Jellystat#environment-variables)
         for the available variables. Secrets belong in
         {option}`services.jellystat.secretFiles` instead.
       '';
@@ -138,12 +170,16 @@ in
         freeformType = lib.types.attrsOf lib.types.path;
 
         options = {
-          JWT_SECRET = lib.mkOption {
+          JWT_KEY = lib.mkOption {
             type = lib.types.path;
-            description = "Path to a file containing the JWT signing secret.";
+            description = ''
+              Path to a file containing the key that signs sign-in tokens. It
+              must be at least 32 characters long, for example the output of
+              `openssl rand -base64 48`.
+            '';
           };
 
-          POSTGRES_PASSWORD = lib.mkOption {
+          DB_PASSWORD = lib.mkOption {
             type = lib.types.nullOr lib.types.path;
             default = null;
             description = ''
@@ -155,7 +191,7 @@ in
       };
       example = lib.literalExpression ''
         {
-          JWT_SECRET = "/run/secrets/jellystat-jwt";
+          JWT_KEY = "/run/secrets/jellystat-jwt";
           JS_GEOLITE_LICENSE_KEY = "/run/secrets/geolite-key";
         }
       '';
@@ -170,26 +206,37 @@ in
   config = lib.mkIf cfg.enable {
     assertions = [
       {
-        assertion =
-          cfg.database.createLocally
-          -> cfg.settings.POSTGRES_USER == cfg.user && cfg.settings.POSTGRES_DB == cfg.settings.POSTGRES_USER;
+        assertion = cfg.database.createLocally -> cfg.settings.DB_USERNAME == cfg.user;
         message = ''
-          services.jellystat.database.createLocally uses peer authentication, so
-          settings.POSTGRES_USER and settings.POSTGRES_DB must both equal services.jellystat.user.
+          services.jellystat.database.createLocally uses peer authentication, so settings.DB_USERNAME must equal services.jellystat.user.
         '';
       }
       {
-        assertion = !cfg.database.createLocally -> cfg.secretFiles.POSTGRES_PASSWORD != null;
+        assertion = !cfg.database.createLocally -> cfg.secretFiles.DB_PASSWORD != null;
         message = ''
-          services.jellystat.secretFiles.POSTGRES_PASSWORD must be set when
+          services.jellystat.secretFiles.DB_PASSWORD must be set when
           services.jellystat.database.createLocally is disabled.
         '';
       }
+      {
+        assertion = usedV1Variables == [ ];
+        message = ''
+          Jellystat v2 no longer reads these Jellystat v1 variables, set in services.jellystat.settings or services.jellystat.secretFiles:
+          ${lib.concatMapStrings (name: "\n  - ${name}: use ${v1Variables.${name}}") usedV1Variables}
+
+          See the Jellystat section of the NixOS manual for migrating from v1.
+        '';
+      }
     ];
 
+    warnings = lib.optional (lib.versionOlder config.system.stateVersion "27.05" && !databaseNameSet) ''
+      services.jellystat now runs Jellystat v2, a rewrite that needs a new database. It uses the local database `${cfg.settings.DB_NAME}`, and leaves a Jellystat v1 database `jellystat` untouched. Only the watch history carries over from v1, by restoring a v1 backup in v2: see the Jellystat section of the NixOS manual.
+
+      Set services.jellystat.settings.DB_NAME to silence this warning.
+    '';
+
     services.jellystat.settings = lib.mapAttrs (_: lib.mkDefault) {
-      JS_BACKUP_DIR = "${cfg.dataDir}/backups";
-      JS_ENV_DIR = "${cfg.dataDir}/env";
+      ASPNETCORE_URLS = "http://${cfg.listenAddress}:${toString cfg.port}";
     };
 
     users = {
@@ -208,7 +255,6 @@ in
         [
           cfg.dataDir
           "${cfg.dataDir}/backups"
-          "${cfg.dataDir}/env"
         ]
         (_: {
           d = {
@@ -218,19 +264,19 @@ in
         })
     );
 
-    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.JS_PORT ];
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
 
     services.postgresql = lib.mkIf cfg.database.createLocally {
       enable = true;
-      ensureDatabases = [ cfg.settings.POSTGRES_DB ];
-      ensureUsers = [
-        {
-          name = cfg.settings.POSTGRES_USER;
-          ensureDBOwnership = true;
-        }
-      ];
+      ensureDatabases = [ cfg.settings.DB_NAME ];
+      ensureUsers = [ { name = cfg.settings.DB_USERNAME; } ];
     };
 
+    # ensureDBOwnership only works when the database and user share a name.
+    systemd.services.postgresql-setup.postStart = lib.mkIf cfg.database.createLocally ''
+      psql -tAc ${lib.escapeShellArg ''ALTER DATABASE "${cfg.settings.DB_NAME}" OWNER TO "${cfg.settings.DB_USERNAME}"''}
+    '';
+
     systemd.services.jellystat = {
       description = "Jellystat service";
       wantedBy = [ "multi-user.target" ];
@@ -238,16 +284,33 @@ in
       requires = lib.optional cfg.database.createLocally "postgresql.target";
       wants = [ "network-online.target" ];
 
-      # Jellystat refuses to start when POSTGRES_PASSWORD is undefined, even
-      # though peer authentication does not use it.
+      # Jellystat refuses to start when DB_PASSWORD is undefined, even though
+      # peer authentication does not use it.
       environment =
-        lib.optionalAttrs (cfg.secretFiles.POSTGRES_PASSWORD == null) { POSTGRES_PASSWORD = ""; }
-        // lib.mapAttrs (_: toEnvValue) cfg.settings;
+        lib.optionalAttrs (cfg.secretFiles.DB_PASSWORD == null) { DB_PASSWORD = ""; }
+        // lib.mapAttrs (_: toEnvValue) cfg.settings
+        // {
+          JS_BACKUP_DIR = "${cfg.dataDir}/backups";
+          # ASP.NET Core keeps its data protection keys below $HOME.
+          HOME = cfg.dataDir;
+        };
 
       script = ''
         ${lib.concatMapStrings (name: ''
           export ${name}="$(< "$CREDENTIALS_DIRECTORY/${name}")"
         '') (lib.attrNames secretFiles)}
+      ''
+      + lib.optionalString cfg.database.createLocally ''
+        # Jellystat v2 would run its migrations on top of a Jellystat v1 database.
+        if [ -n "$(${lib.getExe' config.services.postgresql.package "psql"} \
+          -h ${lib.escapeShellArg cfg.settings.DB_HOST} -p ${toString cfg.settings.DB_PORT} \
+          -d ${lib.escapeShellArg cfg.settings.DB_NAME} \
+          -tAc "SELECT to_regclass('public.jf_playback_activity')")" ]; then
+          echo "Database ${cfg.settings.DB_NAME} belongs to Jellystat v1. Set services.jellystat.settings.DB_NAME to a new database; see the Jellystat section of the NixOS manual." >&2
+          exit 1
+        fi
+      ''
+      + ''
         exec ${lib.getExe cfg.package}
       '';
 
@@ -255,12 +318,10 @@ in
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
-        WorkingDirectory = "${cfg.package}/share/jellystat/backend";
         LoadCredential = lib.mapAttrsToList (name: file: "${name}:${file}") secretFiles;
         StateDirectory = lib.mkIf useStateDirectory [
           stateDir
           "${stateDir}/backups"
-          "${stateDir}/env"
         ];
         StateDirectoryMode = ":0750";
         Restart = "always";
diff --git a/nixos/tests/jellystat.nix b/nixos/tests/jellystat.nix
index c8bbb47acfcc..3f1d4112c2bc 100644
--- a/nixos/tests/jellystat.nix
+++ b/nixos/tests/jellystat.nix
@@ -1,4 +1,7 @@
 { lib, pkgs, ... }:
+let
+  uiTag = lib.last (lib.splitString "-" pkgs.jellystat.ui.version);
+in
 {
   name = "jellystat";
   meta.maintainers = with lib.maintainers; [ mistyttm ];
@@ -8,14 +11,17 @@
       common = {
         services.jellystat = {
           enable = true;
-          secretFiles.JWT_SECRET = pkgs.writeText "jellystat-jwt" "test-jwt-secret";
+          secretFiles.JWT_KEY = pkgs.writeText "jellystat-jwt" "test-jwt-key-that-is-at-least-32-characters";
         };
+        # The service is slow to start under emulation.
+        virtualisation.memorySize = 2048;
       };
     in
     {
       machine = common;
       customDataDir = lib.recursiveUpdate common {
         services.jellystat.dataDir = "/srv/jellystat";
+        system.stateVersion = "26.11";
       };
     };
 
@@ -28,43 +34,60 @@
 
     with subtest("state directories are created"):
         machine.succeed("test -d /var/lib/jellystat/backups")
-        machine.succeed("test -d /var/lib/jellystat/env")
 
     with subtest("database is reachable over the socket"):
-        config = json.loads(machine.wait_until_succeeds(
-            "curl --fail -s http://localhost:3000/auth/isConfigured"
+        info = json.loads(machine.wait_until_succeeds(
+            "curl --fail -s http://localhost:3000/System/Info"
         ))
-        assert config["state"] == 0, f"unexpected state: {config}"
+        assert info["state"] == "Unconfigured", f"unexpected state: {info}"
+        assert info["uiTag"] == "${uiTag}", f"unexpected UI tag: {info}"
+
+    with subtest("UI is served"):
+        machine.succeed("curl --fail -s http://localhost:3000/ | grep -i '<html'")
 
     with subtest("protected API rejects unauthenticated requests"):
         machine.succeed(
-            "test $(curl -s -o /dev/null -w '%{http_code}' http://localhost:3000/api/getconfig) = 401"
+            "test $(curl -s -o /dev/null -w '%{http_code}' http://localhost:3000/Api/Version) = 401"
         )
 
     with subtest("first user can be created and log in"):
         creds = json.dumps({"username": "admin", "password": "admin"})
         machine.succeed(
             f"curl --fail -s -H 'Content-Type: application/json' -d '{creds}' "
-            "http://localhost:3000/auth/createuser"
+            "http://localhost:3000/Auth/CreateUser"
         )
-        # Signing the token requires JWT_SECRET from LoadCredential.
+        # Signing the token requires JWT_KEY from LoadCredential.
         token = json.loads(machine.succeed(
             f"curl --fail -s -H 'Content-Type: application/json' -d '{creds}' "
-            "http://localhost:3000/auth/login"
+            "http://localhost:3000/Auth/Login"
         ))["token"]
         assert token, "login returned no token"
 
-    with subtest("authenticated API request succeeds"):
-        config = json.loads(machine.succeed(
+    with subtest("updates are never offered"):
+        version = json.loads(machine.succeed(
             f"curl --fail -s -H 'Authorization: Bearer {token}' "
-            "http://localhost:3000/api/getconfig"
+            "http://localhost:3000/Api/CheckForUpdates -X POST"
         ))
-        assert config["APP_USER"] == "admin", f"unexpected config: {config}"
+        assert not version["uiHasUpdate"], f"unexpected UI update: {version}"
+        assert not version["apiHasUpdate"], f"unexpected API update: {version}"
+
+    with subtest("refuses to start on a Jellystat v1 database"):
+        machine.succeed(
+            "runuser -u postgres -- psql -d jellystat -c 'CREATE TABLE jf_playback_activity ()'"
+        )
+        machine.systemctl("restart jellystat.service")
+        machine.wait_until_succeeds(
+            "journalctl -u jellystat.service | grep 'belongs to Jellystat v1'"
+        )
 
-    with subtest("custom dataDir is created"):
+    with subtest("custom dataDir and pre-27.05 database name"):
         customDataDir.wait_for_unit("jellystat.service")
         customDataDir.wait_for_open_port(3000)
-        for d in ["/srv/jellystat/backups", "/srv/jellystat/env"]:
-            customDataDir.succeed(f"test \"$(stat -c %U:%G {d})\" = jellystat:jellystat")
+        customDataDir.succeed("test \"$(stat -c %U:%G /srv/jellystat/backups)\" = jellystat:jellystat")
+        customDataDir.wait_until_succeeds("curl --fail -s http://localhost:3000/System/Info")
+        owner = customDataDir.succeed(
+            "runuser -u postgres -- psql -tAc \"SELECT pg_get_userbyid(datdba) FROM pg_database WHERE datname = 'jellystat_v2'\""
+        ).strip()
+        assert owner == "jellystat", f"unexpected owner of jellystat_v2: {owner!r}"
   '';
 }
