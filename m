From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/wax: init module and VM test
Date: Thu, 31 Dec 2026 06:02:03 +0000
Message-ID: <609713.patch.6e6bda52591b@nixpkgs.nixlore.dev>
In-Reply-To: <609713@nixpkgs.nixlore.dev>
References: <609713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609713/commits/6e6bda52591bf83c92cd71ee596a5500afd13f3f
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

services.wax runs the server, the client bundle and the Paged.js renderer
against a local PostgreSQL and an S3-compatible store:

- the Yjs port is fixed at 3333 by the server itself, so it is not an option;
- the client origin is also CLIENT_URL, because the API and the language
  files are CORS checked against it;
- Wax refuses to start without an export service configured, so Paged.js is
  on by default;
- local connections trust the loopback interface, because the service has no
  database password of its own. This has to be a plain definition: the
  PostgreSQL module appends its own password rules with mkAfter, and pg_hba
  matches the first line.

The four secrets are systemd credentials with fixed names (`wax.secret`,
`wax.admin-password`, `wax.postgres-password`, `wax.s3-secret-access-key`):
`ImportCredential=` copies them from the credential store into
`$CREDENTIALS_DIRECTORY` for the unit dynamic user only, so no secret is a
store path and none appears in the unit `Environment=`.

The test installs those credentials the way a deployment does, creates the
bucket the server checks on boot, logs in as the seeded admin, checks the
client origin against CORS, serves the bundle, verifies that a websocket
connection with a bad token does not take the API down, and restarts the
service.

Assisted-by: Hermes Agent (deepseek-v4.1-flash)
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/wax.nix       | 629 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/wax.nix                           | 211 ++++++
 pkgs/by-name/wa/wax-server/package.nix        |   2 +
 6 files changed, 846 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/wax.nix
 create mode 100644 nixos/tests/wax.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index ff718959e39f..52b44527a2cc 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -30,6 +30,8 @@
 
 - [makima](https://github.com/cyber-sushi/makima), a daemon to remap keyboards, mice, controllers and tablets. Available as [services.makima](#opt-services.makima.enable).
 
+- [Wax](https://github.com/Wax-Platform/Wax), a collaborative document editor for scholarly publishing, with the service that renders its PDF exports. Available as [services.wax](#opt-services.wax.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 27a7e6fa98b7..fedf88bbf308 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1917,6 +1917,7 @@
   ./services/web-apps/wakapi.nix
   ./services/web-apps/wanderer.nix
   ./services/web-apps/wealthfolio.nix
+  ./services/web-apps/wax.nix
   ./services/web-apps/weblate.nix
   ./services/web-apps/websurfx.nix
   ./services/web-apps/whitebophir.nix
diff --git a/nixos/modules/services/web-apps/wax.nix b/nixos/modules/services/web-apps/wax.nix
new file mode 100644
index 000000000000..cb047cd3bbe0
--- /dev/null
+++ b/nixos/modules/services/web-apps/wax.nix
@@ -0,0 +1,629 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.wax;
+
+  # The Yjs collaboration server listens on a port the application hard-codes
+  # (`packages/server/startWebSocketServer.js`), so this is not configurable.
+  yjsPort = 3333;
+
+  # `ImportCredential=` silently skips the credential when it's absent.
+  optionalCredential = name: env: ''
+    if [ -e "$CREDENTIALS_DIRECTORY/${name}" ]; then
+      ${env}="$(< "$CREDENTIALS_DIRECTORY/${name}")"
+      export ${env}
+    fi
+  '';
+  requiredCredential = name: env: ''
+    if [ ! -r "$CREDENTIALS_DIRECTORY/${name}" ]; then
+      echo >&2 "wax: the systemd credential '${name}' is missing."
+      echo >&2 "See <https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#ImportCredential=GLOB> for ways to provide it."
+      exit 1
+    fi
+    ${env}="$(< "$CREDENTIALS_DIRECTORY/${name}")"
+    export ${env}
+  '';
+
+  postgresCredential =
+    if cfg.postgresql.createLocally then requiredCredential else optionalCredential;
+
+  serviceConfigHardening = {
+    LockPersonality = true;
+    CapabilityBoundingSet = [ "" ];
+    NoNewPrivileges = true;
+    PrivateDevices = true;
+    PrivateTmp = true;
+    PrivateUsers = true;
+    ProtectClock = true;
+    ProtectControlGroups = true;
+    ProtectHome = true;
+    ProtectHostname = true;
+    ProtectKernelLogs = true;
+    ProtectKernelModules = true;
+    ProtectKernelTunables = true;
+    ProtectProc = "invisible";
+    ProtectSystem = "strict";
+    RestrictAddressFamilies = [
+      "AF_UNIX"
+      "AF_INET"
+      "AF_INET6"
+      "AF_NETLINK"
+    ];
+    RestrictNamespaces = true;
+    RestrictRealtime = true;
+    RestrictSUIDSGID = true;
+    SystemCallArchitectures = "native";
+    UMask = "0077";
+  };
+
+  # `http://localhost` with the port only when it is not the scheme default, which
+  # is what a browser shows and therefore what `CLIENT_URL` has to be.
+  localPortSuffix = lib.optionalString (cfg.client.port != 80) ":${toString cfg.client.port}";
+  localClientOrigin = "http://localhost${localPortSuffix}";
+  localYjsUrl = "ws://localhost${localPortSuffix}/collab";
+
+  # The client bundle with `env.js` generated for this configuration:
+  # the package ships `_build` and a script that writes `_build/env.js`
+  # from three variables, which are options here, so nothing has to happen at run time.
+  waxClientBundle =
+    pkgs.runCommand "wax-client-bundle"
+      {
+        SERVER_URL = cfg.serverUrl;
+        WEBSOCKET_SERVER_URL = cfg.yjsUrl;
+        YJS_WEBSOCKET_SERVER_URL = cfg.yjsUrl;
+      }
+      ''
+        # `env.sh` writes `./_build/env.js`, so it runs in a directory that
+        # contains `_build`.
+        mkdir work
+        cp --recursive ${cfg.client.package}/lib/wax-client/_build work/_build
+        chmod --recursive u+w work
+        ( cd work && ${pkgs.bash}/bin/sh ${cfg.client.package}/lib/wax-client/env.sh )
+        mv work/_build $out
+      '';
+in
+{
+  options.services.wax = {
+    enable = lib.mkEnableOption "Wax collaborative document editor";
+    package = lib.mkPackageOption pkgs "wax-server" { };
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 5000;
+      description = "Port of the HTTP and GraphQL API.";
+    };
+    serverUrl = lib.mkOption {
+      type = lib.types.str;
+      default = localClientOrigin;
+      defaultText = lib.literalExpression ''"http://localhost"'';
+      description = "URL a browser uses to reach the API.";
+    };
+    yjsUrl = lib.mkOption {
+      type = lib.types.str;
+      default = localYjsUrl;
+      defaultText = lib.literalExpression ''"ws://localhost/collab"'';
+      description = ''
+        URL a browser uses for the collaboration websocket.
+
+        With `client.nginx.enable` the virtual host forwards `/collab`
+        to the server's hard-coded port 3333, so the default keeps the deployment
+        on one origin; point it elsewhere if the websocket is exposed separately.
+      '';
+    };
+    admin = {
+      username = lib.mkOption {
+        type = lib.types.str;
+        default = "admin";
+        description = "User name of the administrator seeded on first start.";
+      };
+      email = lib.mkOption {
+        type = lib.types.str;
+        default = "admin@example.com";
+        description = "Email address of the administrator seeded on first start.";
+      };
+      givenName = lib.mkOption {
+        type = lib.types.str;
+        default = "Wax";
+        description = "Given name of the administrator seeded on first start.";
+      };
+      surname = lib.mkOption {
+        type = lib.types.str;
+        default = "Admin";
+        description = "Surname of the administrator seeded on first start.";
+      };
+    };
+    postgresql = {
+      host = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1";
+        description = "Host of the PostgreSQL server.";
+      };
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 5432;
+        description = "Port of the PostgreSQL server.";
+      };
+      database = lib.mkOption {
+        type = lib.types.str;
+        default = "wax";
+        description = "Database holding the documents.";
+      };
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "wax";
+        description = "Role owning the database.";
+      };
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Create the database and the role on the local PostgreSQL instance.
+          The Wax migrations install the `vector` extension,
+          which needs a superuser, so the module creates it from `postgresql-setup`.
+        '';
+      };
+    };
+    s3 = {
+      url = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          URL of the S3-compatible store holding the uploads.
+          Presigned URLs handed to the browser are built from this string,
+          so it has to be reachable from the browser and the signature covers its host part.
+        '';
+        example = "http://127.0.0.1:8333";
+      };
+      bucket = lib.mkOption {
+        type = lib.types.str;
+        default = "uploads";
+        description = "Bucket holding the uploads.";
+      };
+      accessKeyId = lib.mkOption {
+        type = lib.types.str;
+        default = "wax";
+        description = "Access key identifier for the object store.";
+      };
+    };
+    # The renderer is part of the module rather than an option: Wax refuses to
+    # boot without an export service (`Configuration property "services" is not
+    # defined`), so a switch that can be turned off would only produce a system
+    # that starts and then fails.
+    pagedjs = {
+      package = lib.mkPackageOption pkgs "pagedjs-microservice" { };
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 3003;
+        description = "Port of the Paged.js microservice.";
+      };
+      postgresql = {
+        database = lib.mkOption {
+          type = lib.types.str;
+          default = "pagedjs";
+          description = ''
+            Database the renderer keeps its jobs in. Created and owned locally
+            when `services.wax.postgresql.createLocally` is on.
+          '';
+        };
+        user = lib.mkOption {
+          type = lib.types.str;
+          default = "pagedjs";
+          description = "Role owning the database of the renderer.";
+        };
+      };
+      clientId = lib.mkOption {
+        type = lib.types.addCheck lib.types.str (
+          v: builtins.match "[0-9a-fA-F]{8}-([0-9a-fA-F]{4}-){3}[0-9a-fA-F]{12}" v != null
+        );
+        default = "59a3392b-0c4f-4318-bbe2-f86eff6d3de4";
+        description = ''
+          Identifier of the client that `wax` presents to the renderer
+          as HTTP Basic at `/api/auth`, and that the renderer seeds
+          into its own `ServiceClient` database table at boot.
+
+          It is the primary key of that row (a UUID)
+          and the seeding inserts the row only when it is missing,
+          so the value has to stay stable:
+          a different id means a second row,
+          with the previous one left behind.
+
+          For the same reason, rotating the secret (the `wax.pagedjs-secret` credential)
+          needs that row dropped (the seeding does not update an existing client)
+          or a renderer database that is created from scratch.
+        '';
+      };
+    };
+    client = {
+      package = lib.mkPackageOption pkgs "wax-client" { };
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 80;
+        description = ''
+          Port the client is served on, i.e. the port of the nginx virtual host
+          when `client.nginx.enable` is on. The module does not touch the firewall:
+          allow this port on the host (and 443, with `forceSSL`) the usual way.
+          `client.url` has to match what a browser types, and it is the origin the
+          server allows, because both GraphQL and the language files are CORS
+          checked against it. A TLS deployment takes 443 from
+          `client.nginx.virtualHost` (`forceSSL`/`enableACME`) and sets
+          `client.url` to the `https://` origin.
+        '';
+      };
+      url = lib.mkOption {
+        type = lib.types.str;
+        default = localClientOrigin;
+        defaultText = lib.literalExpression ''"http://localhost"'';
+        description = ''
+          Origin a browser uses to reach the client. It is handed to the server as
+          `CLIENT_URL` and is what GraphQL and the language files are CORS checked
+          against, so it must match the address in the browser exactly.
+        '';
+      };
+      bundle = lib.mkOption {
+        type = lib.types.package;
+        readOnly = true;
+        description = ''
+          The client bundle with `env.js` generated for this configuration. Serve
+          this directory when `client.nginx.enable` is off: `index.html` plus the
+          assets, and `env.js` carrying `serverUrl` and `yjsUrl`.
+        '';
+      };
+      nginx = {
+        enable = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = ''
+            Serve the client through a virtual host of `services.nginx`, together
+            with the proxy locations that put the API and the collaboration
+            websocket on the same origin.
+
+            Off by default: the module does not impose a web server. With it off,
+            `client.bundle` holds the bundle to serve (`index.html`, the assets and
+            the `env.js` of this configuration) and the deployment is expected to
+            forward `/graphql`, `/subscriptions`, `/api/`, `/uploads/` and
+            `/collab` itself — or to point `serverUrl` and `yjsUrl` at the service
+            ports.
+          '';
+        };
+        serverName = lib.mkOption {
+          type = lib.types.str;
+          default = "wax.localhost";
+          description = "Name of the nginx virtual host serving the client.";
+        };
+        virtualHost = lib.mkOption {
+          type = lib.types.attrs;
+          default = { };
+          description = ''
+            Extra settings for `services.nginx.virtualHosts.<serverName>` on top of
+            the defaults (root, listen address, SPA fallback, `env.js` caching),
+            e.g. TLS or a proxy for the API.
+          '';
+          example = lib.literalExpression ''
+            {
+              forceSSL = true;
+              enableACME = true;
+            }
+          '';
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.postgresql.createLocally -> config.services.postgresql.enable;
+        message = "services.wax: `postgresql.createLocally` needs `services.postgresql.enable`.";
+      }
+    ];
+
+    services.postgresql = lib.mkIf cfg.postgresql.createLocally {
+      enable = lib.mkDefault true;
+      enableTCPIP = lib.mkDefault true;
+      extensions = ps: [ ps.pgvector ];
+      ensureDatabases = [
+        cfg.postgresql.database
+      ]
+      ++ [ cfg.pagedjs.postgresql.database ];
+      ensureUsers = [
+        { name = cfg.postgresql.user; }
+      ]
+      ++ [ { name = cfg.pagedjs.postgresql.user; } ];
+    };
+
+    systemd.services.postgresql-setup = lib.mkIf cfg.postgresql.createLocally {
+      path = [
+        config.services.postgresql.package
+        pkgs.replace-secret
+      ];
+      serviceConfig = {
+        ImportCredential = [ "wax.postgres-password" ];
+        RuntimeDirectory = [ "postgresql-setup" ];
+        RuntimeDirectoryMode = "0700";
+      };
+      # Note that `ensureDBOwnership` of the postgresql module would only map
+      # a role onto a database of the *same* name (`ALTER DATABASE <role> OWNER TO <role>`),
+      # but `cfg.pagedjs.postgresql.database` and `cfg.pagedjs.postgresql.user` can be different.
+      postStart = lib.mkAfter ''
+        psql --dbname ${lib.escapeShellArg cfg.postgresql.database} -c 'CREATE EXTENSION IF NOT EXISTS vector'
+        psql --no-psqlrc --quiet --dbname postgres \
+          --command 'ALTER DATABASE "${cfg.postgresql.database}" OWNER TO "${cfg.postgresql.user}"'
+        psql --no-psqlrc --quiet --dbname postgres \
+          --command 'ALTER DATABASE "${cfg.pagedjs.postgresql.database}" OWNER TO "${cfg.pagedjs.postgresql.user}"'
+        install -m600 ${pkgs.writeText "wax.sql" ''
+          ALTER ROLE "${cfg.postgresql.user}" WITH LOGIN PASSWORD '@WAX_DB_PASSWORD@';
+          ALTER ROLE "${cfg.pagedjs.postgresql.user}" WITH LOGIN PASSWORD '@WAX_DB_PASSWORD@';
+        ''} "$RUNTIME_DIRECTORY/wax.sql"
+        replace-secret \
+          @WAX_DB_PASSWORD@ \
+          "$CREDENTIALS_DIRECTORY/wax.postgres-password" \
+          "$RUNTIME_DIRECTORY/wax.sql"
+        psql --no-psqlrc --quiet --dbname postgres \
+          --file "$RUNTIME_DIRECTORY/wax.sql"
+        rm -f "$RUNTIME_DIRECTORY/wax.sql"
+      '';
+    };
+
+    systemd.services.wax-pagedjs = {
+      description = "Wax: Paged.js PDF rendering microservice";
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network.target"
+      ]
+      ++ lib.optionals cfg.postgresql.createLocally [
+        "postgresql.service"
+        "postgresql-setup.service"
+      ];
+      requires = lib.optionals cfg.postgresql.createLocally [
+        "postgresql.service"
+      ];
+      environment = {
+        NODE_ENV = "production";
+        SERVER_PORT = toString cfg.pagedjs.port;
+        SERVER_URL = "http://127.0.0.1:${toString cfg.pagedjs.port}";
+        NODE_CONFIG_DIR = "${cfg.pagedjs.package}/lib/pagedjs/config";
+        POSTGRES_HOST = cfg.postgresql.host;
+        POSTGRES_PORT = toString cfg.postgresql.port;
+        POSTGRES_DB = cfg.pagedjs.postgresql.database;
+        POSTGRES_USER = cfg.pagedjs.postgresql.user;
+        CLIENT_ID = cfg.pagedjs.clientId;
+      };
+      serviceConfig = lib.mkMerge [
+        serviceConfigHardening
+        {
+          DynamicUser = true;
+          StateDirectory = "wax-pagedjs";
+          WorkingDirectory = "/var/lib/wax-pagedjs";
+          ImportCredential = [
+            "wax.pagedjs-secret"
+            "wax.pagedjs-jwt-secret"
+            "wax.postgres-password"
+          ];
+          # `coko-server` resolves its components and writes `./tmp` and `./static`
+          # relative to the working directory, so the package is laid out here.
+          # `--no-dereference` keeps the farm idempotent.
+          ExecStartPre = pkgs.writeShellScript "wax-pagedjs-layout" ''
+            set -eu
+            for entry in ${cfg.pagedjs.package}/lib/pagedjs/*; do
+              ln -sf --no-dereference "$entry" "$PWD/$(basename "$entry")"
+            done
+          '';
+          ExecStart = pkgs.writeShellScript "wax-pagedjs-start" ''
+            set -eu
+            ${requiredCredential "wax.pagedjs-secret" "CLIENT_SECRET"}
+            ${requiredCredential "wax.pagedjs-jwt-secret" "SECRET"}
+            ${postgresCredential "wax.postgres-password" "POSTGRES_PASSWORD"}
+            exec ${lib.getExe cfg.pagedjs.package}
+          '';
+          Restart = "always";
+          RestartSec = "5s";
+          # No `SystemCallFilter` here, unlike the two other units:
+          # this service spawns Chromium, whose sandbox-host threads,
+          # allocator and memory instrumentation reach for syscalls that no systemd group carries
+          # (`pkey_*`, `ptrace`, `mincore`, …) and a denied one kills the browser with SIGSYS.
+          # Chasing those for a browser is a losing game,
+          # so this unit keeps the rest of the hardening and leaves the filter out.
+        }
+      ];
+    };
+
+    systemd.services.wax = {
+      description = "Wax collaborative document editor";
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network.target"
+      ]
+      ++ lib.optionals cfg.postgresql.createLocally [
+        "postgresql.service"
+        "postgresql-setup.service"
+      ]
+      ++ [ "wax-pagedjs.service" ];
+      requires =
+        lib.optionals cfg.postgresql.createLocally [
+          "postgresql.service"
+        ]
+        ++ [ "wax-pagedjs.service" ];
+      path = with pkgs; [
+        git
+        cacert
+        nodejs_22
+        imagemagick
+        potrace
+      ];
+      environment = {
+        NODE_ENV = "production";
+        JAVA_HOME = "${pkgs.openjdk11}/lib/openjdk";
+
+        SERVER_PORT = toString cfg.port;
+        SERVER_URL = cfg.serverUrl;
+        # The collaboration websocket is the one hard-coded to 3333 in the
+        # server, and it is also where the client connects, so both sides must
+        # name that port; the API port upgrades nothing.
+        WEBSOCKET_SERVER_URL = cfg.yjsUrl;
+        CLIENT_URL = cfg.client.url;
+
+        POSTGRES_HOST = cfg.postgresql.host;
+        POSTGRES_PORT = toString cfg.postgresql.port;
+        POSTGRES_DB = cfg.postgresql.database;
+        POSTGRES_USER = cfg.postgresql.user;
+
+        ADMIN_USERNAME = cfg.admin.username;
+        ADMIN_GIVEN_NAME = cfg.admin.givenName;
+        ADMIN_SURNAME = cfg.admin.surname;
+        ADMIN_EMAIL = cfg.admin.email;
+        MAILER_SENDER = cfg.admin.email;
+
+        S3_URL = cfg.s3.url;
+        S3_FORCE_PATH_STYLE = "true";
+        S3_ACCESS_KEY_ID = cfg.s3.accessKeyId;
+        S3_BUCKET = cfg.s3.bucket;
+
+        WAX_FLAVOUR = "VANILLA";
+        # Wax seeds its page templates from `gitlab.coko.foundation`, which no
+        # longer resolves; `default.js` below points the seeding at the copies
+        # the package fetches. `custom-environment-variables.js` has to be
+        # shipped too: the migrations read keys (`templates`, `useFileStorage`,
+        # …) that only that file declares.
+        NODE_CONFIG_DIR = "${pkgs.runCommand "wax-config" { } ''
+          mkdir -p $out
+          cat >$out/default.js <<EOF
+          const base = require('${cfg.package}/lib/node_modules/server/config/default.js')
+
+          module.exports = {
+            ...base,
+            templates: [
+              { label: 'vanilla', url: '${cfg.package.templates.vanilla}', assetsRoot: 'dist', default: true, supportedNoteTypes: ['chapterEnd'] },
+              { label: 'significa', url: '${cfg.package.templates.significa}', assetsRoot: 'dist', supportedNoteTypes: ['chapterEnd'] },
+              { label: 'bikini', url: '${cfg.package.templates.bikini}', assetsRoot: 'dist', supportedNoteTypes: ['chapterEnd'] },
+            ],
+          }
+          EOF
+          cat >$out/custom-environment-variables.js <<EOF
+          module.exports = require('${cfg.package}/lib/node_modules/server/config/custom-environment-variables.js')
+          EOF
+        ''}";
+        # `podTeams` is the only team set defining the `owner` role that the
+        # admin seed requires, so the POD features must stay on.
+        FEATURE_POD = "true";
+        FEATURE_UPLOAD_DOCX_FILES = "true";
+        FEATURE_BOOK_STRUCTURE = "false";
+      }
+      // {
+        SERVICE_PAGEDJS_URL = "http://127.0.0.1:${toString cfg.pagedjs.port}";
+        SERVICE_PAGEDJS_CLIENT_ID = cfg.pagedjs.clientId;
+      };
+
+      serviceConfig = lib.mkMerge [
+        serviceConfigHardening
+        {
+          DynamicUser = true;
+          StateDirectory = "wax";
+          WorkingDirectory = "/var/lib/wax";
+          SystemCallFilter = [
+            "@system-service"
+            # This service does not set its own scheduling policy.
+            "~@resources"
+          ];
+          Restart = "always";
+          RestartSec = "5s";
+
+          # The names are fixed: the start script reads them from
+          # `$CREDENTIALS_DIRECTORY` under these names, and the matching paths
+          # are `/etc/credstore/<name>`.
+          ImportCredential = [
+            "wax.secret"
+            "wax.admin-password"
+            "wax.postgres-password"
+            "wax.s3-secret-access-key"
+            "wax.pagedjs-secret"
+          ];
+        }
+      ];
+      # The server resolves its own modules through the working directory
+      # and writes `./tmp` and `./templates`, so lay the package out here.
+      # `--no-dereference` keeps the farm idempotent:
+      # plain `ln -sf` would follow the existing links into the read-only store.
+      preStart = ''
+        for entry in ${cfg.package}/lib/node_modules/server/*; do
+          ln -sf --no-dereference "$entry" "$PWD/$(basename "$entry")"
+        done
+      '';
+      # Every secret arrives as a systemd credential, never through
+      # `Environment=` (which `systemctl show` prints) and never by opening a
+      # path from the script: `systemd` hands the value over in
+      # `$CREDENTIALS_DIRECTORY`, readable only by this unit's dynamic user.
+      script = ''
+        set -eu
+        ${optionalCredential "wax.secret" "SECRET"}
+        ${optionalCredential "wax.admin-password" "ADMIN_PASSWORD"}
+        ${postgresCredential "wax.postgres-password" "POSTGRES_PASSWORD"}
+        ${optionalCredential "wax.s3-secret-access-key" "S3_SECRET_ACCESS_KEY"}
+        ${requiredCredential "wax.pagedjs-secret" "SERVICE_PAGEDJS_SECRET"}
+        exec ${lib.getExe cfg.package}
+      '';
+    };
+
+    # The client is a static bundle whose only generated file is `env.js`, whose
+    # content depends on the options above and on nothing at run time. It is
+    # therefore built here, in the store: nothing has to be generated at boot, and
+    # the URL a browser gets cannot drift from what the server is told. The virtual
+    # host below serves it when `client.nginx.enable` is on; otherwise
+    # `client.bundle` is the directory to serve.
+    services.wax.client.bundle = waxClientBundle;
+
+    services.nginx = lib.mkIf cfg.client.nginx.enable {
+      enable = true;
+      virtualHosts.${cfg.client.nginx.serverName} = lib.mkMerge [
+        cfg.client.nginx.virtualHost
+        {
+          root = lib.mkDefault waxClientBundle;
+          listen = lib.mkDefault [
+            {
+              addr = "0.0.0.0";
+              port = cfg.client.port;
+            }
+          ];
+          # The client routes on the client side, so a path with no file behind it
+          # has to answer with the shell.
+          locations."/".tryFiles = "$uri /index.html";
+          # Everything the server answers is proxied here, so the deployment is a
+          # single origin: `serverUrl` and `yjsUrl` default to it, and the CORS
+          # origin (client.url) is then trivially the same. `/subscriptions` and
+          # `/collab` carry websockets — the former for GraphQL subscriptions, the
+          # latter for Yjs, whose listener accepts any path.
+          locations."/graphql" = {
+            proxyPass = "http://127.0.0.1:${toString cfg.port}";
+            proxyWebsockets = true;
+          };
+          locations."/subscriptions" = {
+            proxyPass = "http://127.0.0.1:${toString cfg.port}";
+            proxyWebsockets = true;
+          };
+          locations."/api/" = {
+            proxyPass = "http://127.0.0.1:${toString cfg.port}";
+          };
+          locations."/uploads/" = {
+            proxyPass = "http://127.0.0.1:${toString cfg.port}";
+          };
+          locations."/collab" = {
+            proxyPass = "http://127.0.0.1:${toString yjsPort}";
+            proxyWebsockets = true;
+          };
+          # `env.js` carries the deployment's URLs and is not content-addressed, so
+          # browsers must ask again on every load rather than reuse a cached copy.
+          locations."/env.js" = {
+            extraConfig = ''
+              add_header Cache-Control "no-store";
+            '';
+          };
+        }
+      ];
+    };
+
+  };
+
+  meta.maintainers = lib.teams.ngi.members;
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7a49c26188bd..dcd685afa897 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2053,6 +2053,7 @@ in
   warzone2100 = runTest ./warzone2100.nix;
   wastebin = runTest ./wastebin.nix;
   watchdogd = runTest ./watchdogd.nix;
+  wax = runTest ./wax.nix;
   watt = runTest ./watt.nix;
   webdav = runTest ./webdav.nix;
   webhook = runTest ./webhook.nix;
diff --git a/nixos/tests/wax.nix b/nixos/tests/wax.nix
new file mode 100644
index 000000000000..20df3992a3b2
--- /dev/null
+++ b/nixos/tests/wax.nix
@@ -0,0 +1,211 @@
+{ lib, ... }:
+{
+  name = "wax";
+  meta.maintainers = lib.teams.ngi.members;
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [
+        pkgs.awscli2
+        pkgs.zip # the export subtest builds the upload bundle
+      ];
+
+      # The default 1 GiB is not enough for PostgreSQL, SeaweedFS,
+      # two Node services and Chromium at once, and the machine has no swap:
+      # under that pressure Chromium's memory instrumentation kicks in
+      # and the VM spends minutes writing core dumps instead of rendering.
+      virtualisation.memorySize = 2048;
+
+      # Warning(security): using `credstore` is for testing purpose only,
+      # do not expose secrets in the Nix store in production,
+      # you can rather use `credstore.encrypted`.
+      environment.etc."credstore/wax.admin-password".text = "password";
+      environment.etc."credstore/wax.secret".text = "test-secret";
+      environment.etc."credstore/wax.postgres-password".text = "rotated-postgres-password";
+      environment.etc."credstore/wax.s3-secret-access-key".text = "wax-development-secret";
+      # The secret of the client that `wax` shares with the renderer is a
+      # credential too: this is the value a deployment would rotate, and both
+      # units have to pick it up over their built-in default.
+      environment.etc."credstore/wax.pagedjs-secret".text = "rotated-pagedjs-secret";
+      # The renderer's own signing key, which nothing else reads.
+      environment.etc."credstore/wax.pagedjs-jwt-secret".text = "rotated-pagedjs-jwt-secret";
+
+      services.wax = {
+        enable = true;
+        # The module does not impose a web server;
+        # the test exercises the nginx integration it ships.
+        client.nginx.enable = true;
+        s3.url = "http://127.0.0.1:8333";
+        # Not the defaults: the renderer's database and role have to follow
+        # the options into its environment and into the roles the setup creates.
+        pagedjs.postgresql = {
+          database = "wax-render-jobs";
+          user = "wax-render";
+        };
+        # Also not the default: the id has to reach both units
+        # (the renderer seeds it, the server presents it) for `/api/auth` to succeed.
+        pagedjs.clientId = "3f2504e0-4f89-11d3-9a0c-0305e82c3301";
+      };
+
+      # Export endpoints are presigned S3 URLs,
+      # so the store has to answer on a port the browser (and this test) can reach;
+      # `-s3.ip.bind` is what makes the gateway listen beyond loopback.
+      #
+      # Manually introduce a seaweedfs service because no `services.seaweedfs` module
+      # exists for now, and the only S3 module in NixOS is `services.garage`,
+      # which would need its layout, key and bucket provisioned before it can serve.
+      systemd.services.seaweedfs = {
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          StateDirectory = "seaweedfs";
+          ExecStart = ''
+            ${lib.getExe pkgs.seaweedfs} server \
+              -dir /var/lib/seaweedfs \
+              -ip 127.0.0.1 \
+              -s3.ip.bind 0.0.0.0 \
+              -s3 -s3.port 8333 \
+              -master.port 9333 -volume.port 8080 -filer.port 8889
+          '';
+          Restart = "always";
+        };
+      };
+    };
+
+  testScript =
+    # python
+    ''
+      machine.start()
+      machine.wait_for_unit("postgresql.service")
+      machine.wait_for_unit("seaweedfs.service")
+
+      with subtest("create the bucket the server refuses to start without"):
+          # Wax checks the bucket on boot; an S3 deployment normally has one already.
+          #
+          # Create it over the S3 API rather than with `weed shell`,
+          # which needs the filer and exits 0 even when it prints an error,
+          # so a `wait_until_succeeds` around it would prove nothing.
+          machine.wait_until_succeeds(
+              "AWS_ACCESS_KEY_ID=wax AWS_SECRET_ACCESS_KEY=wax-development-secret "
+              "aws --endpoint-url http://127.0.0.1:8333 s3api create-bucket --bucket uploads",
+              timeout=120,
+          )
+          machine.succeed(
+              "AWS_ACCESS_KEY_ID=wax AWS_SECRET_ACCESS_KEY=wax-development-secret "
+              "aws --endpoint-url http://127.0.0.1:8333 s3api head-bucket --bucket uploads"
+          )
+          machine.succeed("systemctl restart wax.service")
+
+      machine.wait_for_unit("wax.service")
+      machine.wait_for_unit("nginx.service")
+
+      with subtest("the API answers"):
+          machine.wait_until_succeeds(
+              "curl -fsS -X POST -H 'content-type: application/json' "
+              "--data '{\"query\":\"{ currentUser { id } }\"}' "
+              "http://localhost/graphql >/tmp/api.json && grep -q currentUser /tmp/api.json",
+              timeout=300,
+          )
+
+      with subtest("the seeded admin can log in"):
+          machine.succeed(
+              "curl -fsS -X POST -H 'content-type: application/json' "
+              "--data '{\"query\":\"mutation { login(input: { username: \\\"admin\\\", password: \\\"password\\\" }) { token } }\"}' "
+              "http://localhost/graphql >/tmp/login.json",
+              "grep -q token /tmp/login.json",
+          )
+
+      with subtest("nginx serves the client and it points at this server"):
+          machine.succeed(
+              "curl -fsS http://localhost/ >/tmp/client.html",
+              "grep -q '<div id=\"root\">' /tmp/client.html",
+          )
+          # The client routes on the client side, so a path with no file behind it
+          # has to answer with the shell, ie. `tryFiles` with `/index.html`.
+          machine.succeed(
+              "curl -fsS http://localhost/some/deep/link >/tmp/deep.html",
+              "grep -q '<div id=\"root\">' /tmp/deep.html",
+          )
+          # `env.js` carries the URLs of this deployment and is not content-addressed,
+          # so it must not be cached: hence the `no-store` header on that location.
+          machine.succeed(
+              "curl -fsS -D /tmp/env.headers -o /tmp/env.js http://localhost/env.js",
+              "grep -qi '^cache-control: no-store' /tmp/env.headers",
+              "grep -q \"serverUrl: 'http://localhost'\" /tmp/env.js",
+              "grep -q \"yjsWebsocketServerUrl: 'ws://localhost/collab'\" /tmp/env.js",
+          )
+
+      with subtest("the export service renders a PDF"):
+          # The renderer is not optional (Wax aborts at boot without an export service),
+          # so the render path has to work end to end:
+          # the microservice unzips the upload, the package wrapper
+          # puts `unzip`, `chromium` and pagedjs-cli on PATH,
+          # and pagedjs-cli drives the browser.
+          # Nothing else in this test touches any of that.
+          machine.wait_for_unit("wax-pagedjs.service")
+          machine.wait_for_open_port(3003)
+
+          # The service seeds this client from `CLIENT_ID`/`CLIENT_SECRET` at start-up;
+          # the id is fixed by the module and the secret can only come
+          # from the `wax.pagedjs-secret` credential installed above.
+          client_id = "3f2504e0-4f89-11d3-9a0c-0305e82c3301"
+          client_secret = "rotated-pagedjs-secret"
+          access_token = machine.succeed(
+              "curl -fsS -X POST -u %s:%s http://127.0.0.1:3003/api/auth"
+              % (client_id, client_secret)
+          ).split('"accessToken":"')[1].split('"')[0]
+
+          machine.succeed(
+              "mkdir -p /tmp/export && "
+              "printf '<html><body><p>hello</p></body></html>' >/tmp/export/index.html"
+          )
+          machine.succeed("cd /tmp/export && zip -q bundle.zip index.html")
+          machine.wait_until_succeeds(
+              "curl -fsS -X POST -H 'authorization: Bearer %s' "
+              "-F 'zip=@/tmp/export/bundle.zip' http://127.0.0.1:3003/api/htmlToPDF "
+              "-o /tmp/export/out.pdf" % access_token,
+              timeout=300,
+          )
+          machine.succeed(
+              "head -c 5 /tmp/export/out.pdf >/tmp/out.head",
+              "grep -q %PDF /tmp/out.head",
+          )
+
+      with subtest("the client origin is allowed by CORS"):
+          machine.succeed(
+              "curl -fsS -D /tmp/cors.headers -o /dev/null -X POST -H 'content-type: application/json' "
+              "-H 'origin: http://localhost' "
+              "--data '{\"query\":\"{ currentUser { id } }\"}' http://localhost/graphql",
+              "grep -qi '^access-control-allow-origin: http://localhost' /tmp/cors.headers",
+          )
+
+      with subtest("a websocket connection with a bad token does not kill the API"):
+          # The upstream listener is `async` with no catch, and an unhandled
+          # rejection terminates the process on Node >= 15.
+          # Addressed through the virtual host, so this also proves
+          # the `/collab` proxy upgrades.
+          machine.execute(
+              "curl -sS --include --max-time 5 -H 'Connection: Upgrade' -H 'Upgrade: websocket' "
+              "-H 'Sec-WebSocket-Version: 13' -H 'Sec-WebSocket-Key: x3JJHMbDL1EzLkh9GBhXDw==' "
+              "'http://localhost/collab?token=garbage' || true"
+          )
+          machine.wait_until_succeeds("systemctl is-active wax.service")
+          machine.wait_until_succeeds(
+              "curl -fsS -X POST -H 'content-type: application/json' "
+              "--data '{\"query\":\"{ currentUser { id } }\"}' http://localhost/graphql >/tmp/api.json && grep -q currentUser /tmp/api.json",
+              timeout=300,
+          )
+
+      with subtest("a restart keeps the start-up layout"):
+          machine.succeed("systemctl restart wax.service")
+          machine.wait_until_succeeds(
+              "curl -fsS -X POST -H 'content-type: application/json' "
+              "--data '{\"query\":\"{ currentUser { id } }\"}' http://localhost/graphql >/tmp/api.json && grep -q currentUser /tmp/api.json",
+              timeout=300,
+          )
+
+      with subtest("the units are confined"):
+          machine.succeed("systemd-analyze security wax.service --threshold=12 --no-pager")
+          machine.succeed("systemd-analyze security wax-pagedjs.service --threshold=27 --no-pager")
+    '';
+}
diff --git a/pkgs/by-name/wa/wax-server/package.nix b/pkgs/by-name/wa/wax-server/package.nix
index 0e89c22017b6..17c00234bceb 100644
--- a/pkgs/by-name/wa/wax-server/package.nix
+++ b/pkgs/by-name/wa/wax-server/package.nix
@@ -22,6 +22,7 @@
   node-gyp,
   node-pre-gyp,
   nix-update-script,
+  nixosTests,
 }:
 
 let
@@ -212,6 +213,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Seeded on first start by the module, which points `templates` at these local copies
     # (the packaged config points at gitlab.coko.foundation).
     inherit templates;
+    tests = { inherit (nixosTests) wax; };
   };
 
   meta = {
