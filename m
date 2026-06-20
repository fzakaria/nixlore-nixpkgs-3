From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/oxibooru: init at 0.9.0
Date: Sat, 20 Jun 2026 23:04:41 +0000
Message-ID: <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
In-Reply-To: <533760@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760/commits/4fc86aa7eb23ee4499dfbbd1036be17bab0d6dbc
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  12 +
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/oxibooru.md   |  68 +++
 nixos/modules/services/web-apps/oxibooru.nix  | 471 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/oxibooru.nix                      |  44 ++
 pkgs/servers/web-apps/oxibooru/default.nix    |   3 +-
 pkgs/servers/web-apps/oxibooru/server.nix     |   3 +
 9 files changed, 604 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/web-apps/oxibooru.md
 create mode 100644 nixos/modules/services/web-apps/oxibooru.nix
 create mode 100644 nixos/tests/oxibooru.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index de92e9508fc2..a6e48afce63b 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1004,6 +1004,18 @@
   "module-services-szurubooru-extra-config": [
     "index.html#module-services-szurubooru-extra-config"
   ],
+  "module-services-oxibooru": [
+    "index.html#module-services-oxibooru"
+  ],
+  "module-services-oxibooru-basic-usage": [
+    "index.html#module-services-oxibooru-basic-usage"
+  ],
+  "module-services-oxibooru-reverse-proxy-configuration": [
+    "index.html#module-services-oxibooru-reverse-proxy-configuration"
+  ],
+  "module-services-oxibooru-extra-config": [
+    "index.html#module-services-oxibooru-extra-config"
+  ],
   "module-services-suwayomi-server": [
     "index.html#module-services-suwayomi-server"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2a3ad5109485..5356628af22a 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -18,6 +18,8 @@
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
 
+- [Oxibooru](https://github.com/liamw1/oxibooru), an image board engine based on Szurubooru, with a compatible API. Available as [services.oxibooru](#opt-services.oxibooru.enable).
+
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 34952319ab8b..5fbbb7f8a398 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1851,6 +1851,7 @@
   ./services/web-apps/openvscode-server.nix
   ./services/web-apps/openwebrx.nix
   ./services/web-apps/outline.nix
+  ./services/web-apps/oxibooru.nix
   ./services/web-apps/pairdrop.nix
   ./services/web-apps/papra.nix
   ./services/web-apps/part-db.nix
diff --git a/nixos/modules/services/web-apps/oxibooru.md b/nixos/modules/services/web-apps/oxibooru.md
new file mode 100644
index 000000000000..555460fd0421
--- /dev/null
+++ b/nixos/modules/services/web-apps/oxibooru.md
@@ -0,0 +1,68 @@
+# Oxibooru {#module-services-oxibooru}
+
+An image board engine based on Szurubooru.
+
+## Configuration {#module-services-oxibooru-basic-usage}
+
+By default the module will execute Oxibooru server only, the web client only contains static files that can be reached via a reverse proxy.
+
+Here is a basic configuration:
+
+```nix
+{
+  services.oxibooru = {
+    enable = true;
+
+    server = {
+      port = 8080;
+
+      settings = {
+        domain = "https://oxibooru.domain.tld";
+        secretFile = /path/to/secret/file;
+      };
+    };
+
+    database = {
+      passwordFile = /path/to/secret/file;
+    };
+  };
+}
+```
+
+## Reverse proxy configuration {#module-services-oxibooru-reverse-proxy-configuration}
+
+The preferred method to run this service is behind a reverse proxy not to expose an open port.
+You can use for this the options in {option}`services.oxibooru.virtualHost`. For example, to use nginx:
+
+```nix
+{
+  services.oxibooru = {
+    enable = true;
+
+    virtualHost = {
+      domain = "oxibooru.domain.tld";
+      nginx.enable = true;
+    };
+
+    server = {
+      port = 8080;
+      # ...
+    };
+  };
+
+  services.nginx.virtualHosts."oxibooru.domain.tld" = {
+    locations = {
+      "/api/".proxyPass = "http://localhost:8080/";
+      "/data/".root = config.services.oxibooru.dataDir;
+      "/" = {
+        root = config.services.oxibooru.client.package;
+        tryFiles = "$uri /index.htm";
+      };
+    };
+  };
+}
+```
+
+## Extra configuration {#module-services-oxibooru-extra-config}
+
+You can find all of the options in the default config file available [here](https://github.com/liamw1/oxibooru/blob/master/server/config.toml.dist).
diff --git a/nixos/modules/services/web-apps/oxibooru.nix b/nixos/modules/services/web-apps/oxibooru.nix
new file mode 100644
index 000000000000..3d8df56e430e
--- /dev/null
+++ b/nixos/modules/services/web-apps/oxibooru.nix
@@ -0,0 +1,471 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.oxibooru;
+  inherit (lib)
+    mkOption
+    mkEnableOption
+    mkIf
+    mkPackageOption
+    types
+    ;
+
+  format = pkgs.formats.toml { };
+in
+
+{
+  options = {
+    services.oxibooru = {
+      enable = mkEnableOption "Oxibooru, an image board engine based on Szurubooru";
+
+      user = mkOption {
+        type = types.str;
+        default = "oxibooru";
+        description = ''
+          User account under which Oxibooru runs.
+        '';
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "oxibooru";
+        description = ''
+          Group under which Oxibooru runs.
+        '';
+      };
+
+      dataDir = mkOption {
+        type = types.path;
+        default = "/var/lib/oxibooru";
+        example = "/var/lib/booru";
+        description = ''
+          The path to the data directory in which Oxibooru will store its data.
+        '';
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        example = true;
+        description = ''
+          Whether to open the firewall for the port in {option}`services.oxibooru.server.port`.
+        '';
+      };
+
+      server = {
+        package = mkPackageOption pkgs [
+          "oxibooru"
+          "server"
+        ] { };
+
+        port = mkOption {
+          type = types.port;
+          default = 8080;
+          example = 9000;
+          description = ''
+            Port to expose HTTP service.
+          '';
+        };
+
+        baseUrl = lib.mkOption {
+          type = types.str;
+          default = "/";
+          example = "/booru";
+          description = "URL base to run oxibooru under";
+        };
+
+        settings = mkOption {
+          type = types.submodule {
+            freeformType = format.type;
+            options = {
+              domain = mkOption {
+                type = types.str;
+                example = "http://example.com";
+                description = "Full URL to the homepage of this Oxibooru site (with no trailing slash).";
+              };
+
+              # NOTE: this is not a real upstream option
+              secretFile = mkOption {
+                type = types.path;
+                example = "/run/secrets/oxibooru-server-secret";
+                description = ''
+                  File containing a secret used to salt the users' password hashes and generate filenames for static content.
+                '';
+              };
+
+              webhooks = mkOption {
+                type = types.listOf types.str;
+                default = [ ];
+                example = [ "https://example.org/callback/oxibooru" ];
+                description = "Webhooks to call when events occur.";
+              };
+
+              delete_source_files = mkOption {
+                type = types.enum [
+                  "yes"
+                  "no"
+                ];
+                default = "no";
+                example = "yes";
+                description = "Whether to delete thumbnails and source files on post delete.";
+              };
+
+              append_tag_implications_on_post_edit = mkOption {
+                type = types.bool;
+                default = false;
+                example = true;
+                description = "Adds tag implications to post tags on edit.";
+              };
+
+              post_similarity_threshold = mkOption {
+                type = types.float;
+                default = 0.55;
+                example = 0.8;
+                description = "Threshold used for reverse search (must be a number between 0 and 1).";
+              };
+
+              smtp = {
+                host = mkOption {
+                  type = types.nullOr types.str;
+                  default = null;
+                  example = "localhost";
+                  description = "Host of the SMTP server used to send reset password.";
+                };
+
+                port = mkOption {
+                  type = types.nullOr types.port;
+                  default = null;
+                  example = 25;
+                  description = "Port of the SMTP server.";
+                };
+
+                username = mkOption {
+                  type = types.nullOr types.str;
+                  default = null;
+                  example = "bot";
+                  description = "User to connect to the SMTP server.";
+                };
+
+                # NOTE: this is not a real upstream option
+                passwordFile = mkOption {
+                  type = types.nullOr types.path;
+                  default = null;
+                  example = "/run/secrets/oxibooru-smtp-pass";
+                  description = "File containing the password associated to the given user for the SMTP server.";
+                };
+
+                from = mkOption {
+                  type = types.nullOr types.str;
+                  default = null;
+                  example = "App <noreply@example.org>";
+                  description = "Content of the From header.";
+                };
+              };
+
+              data_url = mkOption {
+                type = types.str;
+                default = "data";
+                example = "content";
+                description = "Data endpoint that will be appended to the base URL.";
+              };
+
+              data_dir = mkOption {
+                type = types.path;
+                default = "${cfg.dataDir}/data";
+                defaultText = lib.literalExpression ''"''${services.oxibooru.dataDir}/data"'';
+                example = "/srv/oxibooru/data";
+                description = "Path to the static files.";
+              };
+
+              log_filter = mkOption {
+                type = types.str;
+                default = "oxibooru_server=info,tower_http=debug,axum=trace";
+                example = "oxibooru_server=trace,tower_http=info,axum=debug";
+                description = "Directive for controlling log verbosity for different parts of the server.";
+              };
+
+              auto_explain = mkOption {
+                type = types.bool;
+                default = false;
+                example = true;
+                description = "Whether to show SQL in server logs.";
+              };
+
+              public_info = {
+                name = mkOption {
+                  type = types.str;
+                  default = "oxibooru";
+                  example = "booru";
+                  description = "Name shown in the website title and on the front page.";
+                };
+
+                default_user_rank = mkOption {
+                  type = types.str;
+                  default = "regular";
+                  example = "anonymous";
+                  description = "Default rank given for new users.";
+                };
+              };
+            };
+          };
+          description = ''
+            Configuration to write to {file}`config.toml`.
+            See <https://github.com/liamw1/oxibooru/blob/master/server/config.toml.dist> for more information.
+          '';
+        };
+      };
+
+      client = {
+        package = mkPackageOption pkgs [
+          "oxibooru"
+          "client"
+        ] { };
+      };
+
+      database = {
+        host = mkOption {
+          type = types.str;
+          default = "localhost";
+          example = "192.168.1.2";
+          description = "Host on which the PostgreSQL database runs.";
+        };
+
+        port = mkOption {
+          type = types.port;
+          default = 5432;
+          description = "The port under which PostgreSQL listens to.";
+        };
+
+        name = mkOption {
+          type = types.str;
+          default = cfg.database.user;
+          defaultText = lib.literalExpression "oxibooru.database.name";
+          example = "oxi";
+          description = "Name of the PostgreSQL database.";
+        };
+
+        user = mkOption {
+          type = types.str;
+          default = "oxibooru";
+          example = "oxi";
+          description = "PostgreSQL user.";
+        };
+
+        passwordFile = mkOption {
+          type = types.path;
+          example = "/run/secrets/oxibooru-db-password";
+          description = "A file containing the password for the PostgreSQL user.";
+        };
+
+        createLocally = mkOption {
+          type = types.bool;
+          default = cfg.database.host == "localhost";
+          defaultText = lib.literalExpression "services.oxibooru.database.host == \"localhost\"";
+          description = ''
+            Configure local PostgreSQL database server for oxibooru.
+          '';
+        };
+      };
+
+      extraEnv = lib.mkOption {
+        type = types.attrs;
+        default = { };
+        example = {
+          BUILD_INFO = "latest";
+        };
+        description = ''
+          Extra environment variables to be passed to the Oxibooru service.
+          Refer to <https://github.com/liamw1/oxibooru/blob/master/example.env> for details on supported variables.
+        '';
+      };
+
+      virtualHost = {
+        nginx.enable = mkEnableOption "a virtualhost to serve oxibooru through nginx";
+
+        domain = mkOption {
+          type = types.str;
+          description = ''
+            Domain to use for the virtual host.
+
+            This can be used to change nginx options like
+            ```nix
+            services.nginx.virtualHosts."$\{config.services.oxibooru.virtualHost.domain}".listen = [ ... ]
+            ```
+            or
+            ```nix
+            services.nginx.virtualHosts."example.com".listen = [ ... ]
+            ```
+          '';
+        };
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.server.port ];
+
+    users.groups = mkIf (cfg.group == "oxibooru") {
+      oxibooru = { };
+    };
+
+    users.users = mkIf (cfg.user == "oxibooru") {
+      oxibooru = {
+        group = cfg.group;
+        description = "Oxibooru daemon user";
+        isSystemUser = true;
+      };
+    };
+
+    systemd.services = {
+      oxibooru =
+        let
+          envFile = pkgs.writeText ".env" ''
+            POSTGRES_HOST=${cfg.database.host}
+            POSTGRES_USER=${cfg.database.user}
+            POSTGRES_PASSWORD=$OXIBOORU_DATABASE_PASSWORD
+            POSTGRES_DB=${cfg.database.name}
+            POSTGRES_PORT=${toString cfg.database.port}
+
+            SERVER_PORT=${toString cfg.server.port}
+            BASE_URL=${cfg.server.baseUrl}
+
+            MOUNT_DATA=${cfg.server.settings.data_dir}
+            MOUNT_SQL=${cfg.dataDir}/sql
+          '';
+          configFile = format.generate "config.toml" (
+            lib.pipe cfg.server.settings [
+              (
+                settings:
+                lib.recursiveUpdate settings {
+                  secretFile = null;
+                  password_secret = "$OXIBOORU_SECRET";
+                  content_secret = "$OXIBOORU_SECRET";
+
+                  smtp =
+                    if settings.smtp.host == null then
+                      null
+                    else
+                      {
+                        password = if settings.smtp.passwordFile != null then "$OXIBOORU_SMTP_PASS" else null;
+                        passwordFile = null;
+                      };
+                }
+              )
+              (lib.filterAttrsRecursive (_: x: x != null))
+            ]
+          );
+        in
+        {
+          description = "Server of Oxibooru, an image board engine based on Szurubooru";
+
+          wantedBy = [
+            "multi-user.target"
+            "oxibooru-client.service"
+          ];
+          before = [ "oxibooru-client.service" ];
+          after = [
+            "network.target"
+            "network-online.target"
+          ];
+          wants = [
+            "network-online.target"
+            "oxibooru-init-db.service"
+          ];
+
+          script = ''
+            export OXIBOORU_SECRET="$(<$CREDENTIALS_DIRECTORY/secret)"
+            export OXIBOORU_DATABASE_PASSWORD="$(<$CREDENTIALS_DIRECTORY/database)"
+            ${lib.optionalString (cfg.server.settings.smtp.passwordFile != null) ''
+              export OXIBOORU_SMTP_PASS=$(<$CREDENTIALS_DIRECTORY/smtp)
+            ''}
+            install -m0640 ${cfg.server.package.src}/config.toml.dist ${cfg.dataDir}/config.toml.dist
+            touch ${cfg.dataDir}/config.toml
+            chmod 0640 ${cfg.dataDir}/config.toml
+            ${lib.getExe pkgs.envsubst} -i ${configFile} -o ${cfg.dataDir}/config.toml
+            ${lib.getExe pkgs.envsubst} -i ${envFile} -o ${cfg.dataDir}/.env
+            exec ${lib.getExe cfg.server.package} --config-path=${cfg.dataDir}/config.toml --env-path=${cfg.dataDir}/.env --ffmpeg-path=${lib.getExe pkgs.ffmpeg-headless}
+          '';
+
+          serviceConfig = {
+            LoadCredential = [
+              "secret:${cfg.server.settings.secretFile}"
+              "database:${cfg.database.passwordFile}"
+            ]
+            ++ lib.optionals (cfg.server.settings.smtp.passwordFile != null) [
+              "smtp:${cfg.server.settings.smtp.passwordFile}"
+            ];
+
+            User = cfg.user;
+            Group = cfg.group;
+
+            Type = "simple";
+            Restart = "on-failure";
+
+            StateDirectory = mkIf (cfg.dataDir == "/var/lib/oxibooru") "oxibooru";
+            WorkingDirectory = cfg.dataDir;
+          };
+        };
+
+      oxibooru-init-db = mkIf cfg.database.createLocally {
+        description = "Initialization database for oxibooru";
+
+        after = [
+          "network.target"
+          "postgresql.target"
+        ];
+        requires = [
+          "postgresql.target"
+        ];
+
+        script =
+          let
+            psqlSetupCommands = pkgs.writeText "oxibooru-init.sql" ''
+              SELECT 'CREATE USER "${cfg.database.user}" WITH PASSWORD '''$OXIBOORU_DATABASE_PASSWORD''' ' WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname = '${cfg.database.user}')\gexec
+              SELECT 'CREATE DATABASE "${cfg.database.name}" OWNER "${cfg.database.user}"' WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = '${cfg.database.name}')\gexec
+            '';
+          in
+          ''
+            export OXIBOORU_DATABASE_PASSWORD="$(<$CREDENTIALS_DIRECTORY/database)"
+            ${lib.getExe pkgs.envsubst} -i ${psqlSetupCommands} -o /run/postgresql/oxibooru-init-db.sql
+            ${config.services.postgresql.package}/bin/psql -f /run/postgresql/oxibooru-init-db.sql &> /dev/null
+            rm /run/postgresql/oxibooru-init-db.sql
+          '';
+
+        serviceConfig = {
+          Type = "oneshot";
+          User = "postgres";
+          Group = "postgres";
+
+          LoadCredential = [
+            "database:${cfg.database.passwordFile}"
+          ];
+
+          UMask = "0037";
+        };
+      };
+    };
+
+    services.nginx = mkIf cfg.virtualHost.nginx.enable {
+      enable = true;
+      virtualHosts."${cfg.virtualHost.domain}" = {
+        locations."/" = {
+          root = cfg.client.package;
+          tryFiles = "$uri /index.htm";
+        };
+        locations."/api/".proxyPass = "http://localhost:${toString cfg.server.port}/";
+        locations."/data/".root = cfg.dataDir;
+      };
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ ratcornu ];
+    doc = ./oxibooru.md;
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 945eb45b44ae..f7e80095eb9f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1439,6 +1439,7 @@ in
   outline = runTest ./outline.nix;
   overlayfs = runTest ./overlayfs.nix;
   owncast = runTest ./owncast.nix;
+  oxibooru = runTest ./oxibooru.nix;
   oxidized = handleTest ./oxidized.nix { };
   oxwm = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./oxwm.nix;
   pacemaker = runTest ./pacemaker.nix;
diff --git a/nixos/tests/oxibooru.nix b/nixos/tests/oxibooru.nix
new file mode 100644
index 000000000000..f389a3e91d7a
--- /dev/null
+++ b/nixos/tests/oxibooru.nix
@@ -0,0 +1,44 @@
+{ lib, pkgs, ... }:
+{
+  name = "oxibooru";
+  meta.maintainers = with lib.maintainers; [ ratcornu ];
+
+  nodes.machine =
+    let
+      dbpass = "changeme";
+    in
+
+    { config, ... }:
+    {
+      services.postgresql.enable = true;
+
+      services.oxibooru = {
+        enable = true;
+
+        dataDir = "/var/lib/oxibooru";
+
+        server = {
+          port = 7777;
+          settings = {
+            domain = "http://127.0.0.1";
+            secretFile = pkgs.writeText "secret" "secret";
+          };
+        };
+
+        database = {
+          host = "localhost";
+          port = 5432;
+          name = "oxibooru";
+          user = "oxibooru";
+          passwordFile = pkgs.writeText "pass" "${dbpass}";
+          createLocally = true;
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("oxibooru.service")
+    machine.wait_for_open_port(7777)
+    machine.succeed('curl -H "Content-Type: application/json" -H "Accept: application/json" --fail http://127.0.0.1:7777/info')
+  '';
+}
diff --git a/pkgs/servers/web-apps/oxibooru/default.nix b/pkgs/servers/web-apps/oxibooru/default.nix
index 6ac5634cc37b..962739ef08fe 100644
--- a/pkgs/servers/web-apps/oxibooru/default.nix
+++ b/pkgs/servers/web-apps/oxibooru/default.nix
@@ -14,7 +14,8 @@ let
   };
 in
 
-lib.recurseIntoAttrs {
+lib.recurseIntoAttrs rec {
   client = callPackage ./client.nix { inherit src version; };
   server = callPackage ./server.nix { inherit src version; };
+  inherit (server) tests;
 }
diff --git a/pkgs/servers/web-apps/oxibooru/server.nix b/pkgs/servers/web-apps/oxibooru/server.nix
index e924cc68af20..d5925ed84e2c 100644
--- a/pkgs/servers/web-apps/oxibooru/server.nix
+++ b/pkgs/servers/web-apps/oxibooru/server.nix
@@ -9,6 +9,7 @@
   tomlq,
   postgresql,
   postgresqlTestHook,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -63,6 +64,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=api::tag_category::test::set_default"
   ];
 
+  passthru.tests.oxibooru = nixosTests.oxibooru;
+
   meta = {
     description = "Server of Oxibooru, an image board engine based on Szurubooru";
     homepage = "https://github.com/liamw1/oxibooru";
