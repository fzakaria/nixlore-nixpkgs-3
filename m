From: "Paul Fariello" <paul@fariello.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/openathlete: init module and test
Date: Thu, 26 Nov 2026 16:06:09 +0000
Message-ID: <593704.patch.eb91d9c5c980@nixpkgs.nixlore.dev>
In-Reply-To: <593704@nixpkgs.nixlore.dev>
References: <593704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593704/commits/eb91d9c5c9802732b167becbeee385a8e9851058
X-GitHub-Login: paulfariello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/openathlete.nix | 410 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/openathlete.nix                   | 141 ++++++
 pkgs/by-name/op/openathlete/package.nix       |  15 +-
 6 files changed, 569 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/web-apps/openathlete.nix
 create mode 100644 nixos/tests/openathlete.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 57183797a509..6b068649cd25 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -24,6 +24,8 @@
 
 - [makima](https://github.com/cyber-sushi/makima), a daemon to remap keyboards, mice, controllers and tablets. Available as [services.makima](#opt-services.makima.enable).
 
+- [OpenAthlete](https://openathlete.org), a self-hostable endurance training platform for athletes and coaches. Available as [services.openathlete](#opt-services.openathlete.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9aa75d68218f..7fc6eefb3f42 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1847,6 +1847,7 @@
   ./services/web-apps/oncall.nix
   ./services/web-apps/onlyoffice.nix
   ./services/web-apps/open-web-calendar.nix
+  ./services/web-apps/openathlete.nix
   ./services/web-apps/opencloud.nix
   ./services/web-apps/openvscode-server.nix
   ./services/web-apps/openwebrx.nix
diff --git a/nixos/modules/services/web-apps/openathlete.nix b/nixos/modules/services/web-apps/openathlete.nix
new file mode 100644
index 000000000000..8247cb72dd01
--- /dev/null
+++ b/nixos/modules/services/web-apps/openathlete.nix
@@ -0,0 +1,410 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.openathlete;
+  inherit (lib) mkOption mkIf types;
+
+  environmentValue = value: if lib.isBool value then lib.boolToString value else toString value;
+
+  # The PostgreSQL role, its database and the service's DynamicUser share this name:
+  # peer authentication matches the role to the user, and ensureDBOwnership requires
+  # the database to carry the role's name
+  databaseName = "openathlete";
+
+  # nginx drops inherited add_header directives in any location that sets its own
+  securityHeaders = ''
+    add_header X-Frame-Options "SAMEORIGIN" always;
+    add_header X-Content-Type-Options "nosniff" always;
+    add_header Referrer-Policy "strict-origin-when-cross-origin" always;
+  '';
+
+  noCacheFile = {
+    tryFiles = "$uri =404";
+    extraConfig = ''
+      ${securityHeaders}
+      add_header Cache-Control no-cache;
+    '';
+  };
+
+  apiAddress = "http://127.0.0.1:${toString cfg.settings.PORT}";
+
+  localDependencies =
+    lib.optional cfg.database.createLocally "postgresql.target"
+    ++ lib.optional cfg.redis.createLocally "redis-openathlete.service";
+
+  secretPath = types.pathWith {
+    inStore = false;
+    absolute = true;
+  };
+
+  redisUrlFromCredential = ''
+    export REDIS_URL="redis://:$(< "$CREDENTIALS_DIRECTORY/redis")@127.0.0.1:${toString cfg.redis.port}"
+  '';
+in
+{
+  options.services.openathlete = {
+    enable = lib.mkEnableOption "OpenAthlete, a self-hosted endurance training platform";
+
+    package = lib.mkPackageOption pkgs "openathlete" { };
+
+    hostName = mkOption {
+      type = types.str;
+      example = "coach.example.com";
+      description = ''
+        Host name under which the web app and the API are served by nginx.
+        Only used when {option}`services.openathlete.configureNginx` is enabled.
+      '';
+    };
+
+    configureNginx = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to serve the web app and proxy the API with nginx. The API
+        is reachable under `/api` on the same origin as the app, which is the
+        layout the web app is built for.
+      '';
+    };
+
+    nginx = mkOption {
+      type = types.submodule [
+        (import ../web-servers/nginx/vhost-options.nix { inherit config lib; })
+        {
+          config = {
+            root = lib.mkDefault cfg.package.web;
+            extraConfig = securityHeaders;
+            locations = {
+              "/".tryFiles = "$uri $uri/ /index.html";
+              "= /sw.js" = noCacheFile;
+              "= /manifest.webmanifest" = noCacheFile;
+              "~* \\.html$".extraConfig = ''
+                ${securityHeaders}
+                add_header Cache-Control "no-store, no-cache, must-revalidate";
+              '';
+              "~* \\.(js|css|png|jpg|jpeg|gif|ico|svg|woff2?|ttf|eot)$".extraConfig = ''
+                ${securityHeaders}
+                add_header Cache-Control "public, max-age=31536000, immutable";
+              '';
+              # `^~` keeps the static-asset regexes above from capturing proxied paths
+              "^~ /api/" = {
+                proxyPass = "${apiAddress}/";
+                recommendedProxySettings = true;
+                extraConfig = ''
+                  proxy_http_version 1.1;
+                  client_max_body_size 25m;
+                  proxy_read_timeout 300s;
+                '';
+              };
+              "^~ /socket.io" = {
+                proxyPass = apiAddress;
+                proxyWebsockets = true;
+                recommendedProxySettings = true;
+              };
+              "^~ /.well-known/oauth-" = {
+                proxyPass = apiAddress;
+                recommendedProxySettings = true;
+                extraConfig = "proxy_http_version 1.1;";
+              };
+            };
+          };
+        }
+      ];
+      default = { };
+      example = lib.literalExpression ''
+        {
+          enableACME = true;
+          forceSSL = true;
+        }
+      '';
+      description = ''
+        Extra configuration for the nginx virtual host of OpenAthlete.
+
+        nginx drops the `add_header` directives of the virtual host in any location
+        that sets its own, and the static-file locations do. A header added to
+        `extraConfig`, such as `Strict-Transport-Security`, therefore does not reach
+        the app shell, the scripts or the service worker unless it is repeated in
+        `locations."~* \\.html$".extraConfig` and the other static locations.
+      '';
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType =
+          with types;
+          attrsOf (oneOf [
+            bool
+            int
+            str
+          ]);
+
+        options = {
+          ENV = mkOption {
+            type = types.enum [
+              "development"
+              "staging"
+              "production"
+            ];
+            default = "production";
+            description = "Deployment environment of the API.";
+          };
+
+          PORT = mkOption {
+            type = types.port;
+            default = 3000;
+            description = ''
+              Port the API listens on. The API binds every interface and has no
+              setting to restrict it: this module does not open the port, so keep
+              it closed in the firewall and let nginx be the entry point.
+            '';
+          };
+
+          APP_URL = mkOption {
+            type = types.str;
+            example = "https://coach.example.com";
+            description = ''
+              Public URL of the instance, used for links in emails, OAuth callbacks
+              and the MCP server. It must match the origin browsers use, as CORS and
+              WebSocket origins derive from it unless `CORS_ORIGINS` is set.
+            '';
+          };
+
+          DATABASE_URL = mkOption {
+            type = types.str;
+            default = "postgresql://${databaseName}@localhost:${toString config.services.postgresql.settings.port}/${databaseName}?host=/run/postgresql";
+            defaultText = lib.literalExpression ''"postgresql://openathlete@localhost:''${toString config.services.postgresql.settings.port}/openathlete?host=/run/postgresql"'';
+            description = ''
+              PostgreSQL connection URL. The database needs the `pgvector`
+              extension, which migrations create. A URL carrying a password is a
+              secret: set it from {option}`services.openathlete.environmentFiles`,
+              which overrides this option.
+            '';
+          };
+
+          REDIS_URL = mkOption {
+            type = types.str;
+            default = "redis://127.0.0.1:${toString cfg.redis.port}";
+            defaultText = lib.literalExpression ''"redis://127.0.0.1:''${toString config.services.openathlete.redis.port}"'';
+            description = ''
+              Redis connection URL. Redis holds the job queue and some durable
+              state, so it must not evict keys. A URL carrying a password is a
+              secret: set it from {option}`services.openathlete.environmentFiles`.
+              {option}`services.openathlete.redis.passwordFile` overrides this
+              option and the environment files.
+            '';
+          };
+
+          SIGNUP_MODE = mkOption {
+            type = types.enum [
+              "open"
+              "invite"
+              "closed"
+            ];
+            default = "invite";
+            description = ''
+              Who can create an account. The first account of an instance is always
+              allowed, whatever the mode.
+            '';
+          };
+
+          TRUST_PROXY = mkOption {
+            type = types.str;
+            default = "loopback";
+            description = ''
+              Express `trust proxy` setting. The default fits a reverse proxy on the
+              same host, including a chain of them; widen it if requests reach nginx
+              from another machine, otherwise every client shares one rate limit.
+              A hop count must be written as a string, for example `"2"`.
+            '';
+          };
+        };
+      };
+      default = { };
+      example = lib.literalExpression ''
+        {
+          APP_URL = "https://coach.example.com";
+          SMTP_HOST = "127.0.0.1";
+          SMTP_PORT = 25;
+          EMAIL_FROM = "noreply@example.com";
+        }
+      '';
+      description = ''
+        Configuration of the API as environment variables, see
+        <https://docs.openathlete.org/docs/getting-started/self-hosting>.
+        Secrets belong in {option}`services.openathlete.environmentFiles`
+        so that they do not reach the Nix store.
+
+        Nothing is sent to the project: analytics and telemetry stay off unless
+        `POSTHOG_PROJECT_TOKEN` is set. The one outbound call made without any
+        configuration is the weather lookup for imported activities that carry a
+        GPS track, which sends a coarse location and the date to open-meteo.com.
+        There is no setting for it; block that host if it is not wanted.
+      '';
+    };
+
+    environmentFiles = mkOption {
+      type = types.listOf secretPath;
+      default = [ ];
+      example = [ "/run/secrets/openathlete.env" ];
+      description = ''
+        Environment files read by the API, holding the secrets: `JWT_SECRET_KEY`
+        and `HASH_PEPPER` (both from `openssl rand -hex 32`), and optionally
+        provider credentials such as `GARMIN_CLIENT_ID` and `GARMIN_CLIENT_SECRET`,
+        `ANTHROPIC_API_KEY` or `SMTP_PASSWORD`. Changing `HASH_PEPPER` invalidates
+        every password. The files must not be in the Nix store.
+      '';
+    };
+
+    database.createLocally = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to create the database and its owner on the local PostgreSQL
+        server, and install `pgvector` there.
+      '';
+    };
+
+    redis = {
+      createLocally = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to run a Redis server dedicated to OpenAthlete. Sharing one
+          is discouraged: the job queue needs `noeviction`, and Redis has no
+          isolation between applications.
+        '';
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 6380;
+        description = "Port of the dedicated Redis server, on the loopback interface.";
+      };
+
+      passwordFile = mkOption {
+        type = types.nullOr secretPath;
+        default = null;
+        example = "/run/secrets/openathlete-redis-password";
+        description = ''
+          File holding the password of the dedicated Redis server. Without it,
+          every local user can read and write the job queue. The password ends up
+          in a URL, so it must not contain URL-reserved characters: use
+          `openssl rand -hex 32`.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = !(cfg.settings ? JWT_SECRET_KEY || cfg.settings ? HASH_PEPPER);
+        message = ''
+          services.openathlete.settings is written to the world-readable unit file:
+          put JWT_SECRET_KEY and HASH_PEPPER in services.openathlete.environmentFiles.
+        '';
+      }
+      {
+        assertion = cfg.redis.passwordFile != null -> cfg.redis.createLocally;
+        message = "services.openathlete.redis.passwordFile only applies to the dedicated Redis server, enable services.openathlete.redis.createLocally.";
+      }
+    ];
+
+    services.postgresql = mkIf cfg.database.createLocally {
+      enable = true;
+      extensions = ps: [ ps.pgvector ];
+      ensureDatabases = [ databaseName ];
+      ensureUsers = [
+        {
+          name = databaseName;
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    # pgvector is not a trusted extension: the migration that creates it fails for the
+    # database owner, so the superuser has to install it first
+    systemd.services.postgresql-setup = mkIf cfg.database.createLocally {
+      serviceConfig.ExecStartPost = [
+        "${lib.getExe' config.services.postgresql.finalPackage "psql"} -p ${toString config.services.postgresql.settings.port} -d ${databaseName} -c 'CREATE EXTENSION IF NOT EXISTS vector' -c 'ALTER EXTENSION vector UPDATE'"
+      ];
+    };
+
+    services.redis.servers.openathlete = mkIf cfg.redis.createLocally {
+      enable = true;
+      bind = "127.0.0.1";
+      port = cfg.redis.port;
+      appendOnly = true;
+      requirePassFile = cfg.redis.passwordFile;
+      settings.maxmemory-policy = "noeviction";
+    };
+
+    services.nginx = mkIf cfg.configureNginx {
+      enable = true;
+      virtualHosts.${cfg.hostName} = cfg.nginx;
+    };
+
+    systemd.services.openathlete = {
+      description = "OpenAthlete";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ] ++ localDependencies;
+      requires = localDependencies;
+
+      environment = lib.mapAttrs (_: environmentValue) cfg.settings;
+
+      script = ''
+        ${lib.optionalString (cfg.redis.passwordFile != null) redisUrlFromCredential}
+        exec ${lib.getExe cfg.package}
+      '';
+
+      serviceConfig = {
+        ExecStartPre = lib.getExe' cfg.package "openathlete-migrate";
+        EnvironmentFile = cfg.environmentFiles;
+        LoadCredential = lib.optional (cfg.redis.passwordFile != null) "redis:${cfg.redis.passwordFile}";
+        DynamicUser = true;
+        PrivateTmp = true;
+        Restart = "on-failure";
+        RestartSec = 5;
+        UMask = "0077";
+
+        MemoryDenyWriteExecute = false;
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "@pkey"
+        ];
+      };
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ paulfariello ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d428fc904590..ae340691a809 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1400,6 +1400,7 @@ in
   open-webui = runTest ./open-webui.nix;
   openafs = runTest ./openafs.nix;
   openarena = runTest ./openarena.nix;
+  openathlete = runTest ./openathlete.nix;
   openbao = runTest ./openbao.nix;
   openbao-agent = runTest ./openbao-agent.nix;
   opencloud = runTest {
diff --git a/nixos/tests/openathlete.nix b/nixos/tests/openathlete.nix
new file mode 100644
index 000000000000..12d89351cbb4
--- /dev/null
+++ b/nixos/tests/openathlete.nix
@@ -0,0 +1,141 @@
+{ ... }:
+let
+  credentials = email: {
+    inherit email;
+    password = "correct-horse-battery-staple-42";
+    firstName = "Test";
+    lastName = "Athlete";
+  };
+
+  redisPassword = "0123456789abcdef0123456789abcdef";
+  redisPort = 6390;
+in
+{
+  name = "openathlete";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      virtualisation.memorySize = 3072;
+
+      environment.etc = {
+        "openathlete/env".text = ''
+          JWT_SECRET_KEY=0123456789abcdef0123456789abcdef0123456789abcdef
+          HASH_PEPPER=fedcba9876543210fedcba9876543210fedcba9876543210
+        '';
+        "openathlete/redis-password".text = redisPassword;
+        "openathlete/first.json".source = pkgs.writeText "first.json" (
+          builtins.toJSON (credentials "athlete@example.com")
+        );
+        "openathlete/second.json".source = pkgs.writeText "second.json" (
+          builtins.toJSON (credentials "intruder@example.com")
+        );
+      };
+
+      services.openathlete = {
+        enable = true;
+        hostName = "localhost";
+        settings.APP_URL = "http://localhost";
+        environmentFiles = [ "/etc/openathlete/env" ];
+        redis = {
+          port = redisPort;
+          passwordFile = "/etc/openathlete/redis-password";
+        };
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      import json
+      import re
+
+      post = "curl --fail -X POST -H 'Content-Type: application/json'"
+
+      def response_headers(path):
+          return machine.succeed(f"curl --fail -s -D - -o /dev/null http://localhost{path}").lower()
+
+      machine.wait_for_unit("openathlete.service")
+
+      with subtest("the API answers through nginx"):
+          machine.wait_until_succeeds("curl --fail http://localhost/api/health | grep -F '\"status\":\"ok\"'")
+
+      with subtest("the web app is served with the API URL and hardened headers"):
+          index = machine.succeed("curl --fail http://localhost/")
+          assert 'content="/api"' in index, "API base URL missing from index.html"
+          machine.succeed("curl --fail http://localhost/some/client/route | grep -F '<div id=\"root\"'")
+          headers = machine.succeed("curl --fail -sI http://localhost/").lower()
+          assert "x-frame-options: sameorigin" in headers, headers
+          assert "no-store" in headers, headers
+
+      with subtest("the bundle is served with its types, caching and compiled translations"):
+          assets = re.findall(r'(?:src|href)="(/assets/[^"]+)"', index)
+          assert any(a.endswith(".js") for a in assets) and any(a.endswith(".css") for a in assets), assets
+          for asset in assets:
+              h = response_headers(asset)
+              assert "immutable" in h, h
+              assert "x-content-type-options: nosniff" in h and "x-frame-options: sameorigin" in h, h
+              if asset.endswith(".js"):
+                  assert re.search(r"content-type: (text|application)/javascript", h), h
+          webroot = "${nodes.machine.services.openathlete.nginx.root}"
+          for text in ["Failed to start checkout", "Fondateur", "Afrekenen starten mislukt"]:
+              chunk = machine.succeed(f"grep -rlF '{text}' {webroot}/assets | head -n 1").strip()
+              assert chunk, f"{text!r} is in no shipped asset"
+              machine.succeed(f"curl --fail -s http://localhost{chunk.removeprefix(webroot)} | grep -cF '{text}'")
+
+      with subtest("proxied paths are not captured by the static asset rules"):
+          for path in ["/api/nonexistent.png", "/api/nonexistent.js"]:
+              h = machine.succeed(f"curl -s -D - -o /dev/null http://localhost{path}").lower()
+              assert " 404" in h.splitlines()[0], h
+              assert "content-type: application/json" in h and "immutable" not in h, h
+
+      with subtest("an account can be created and its token authenticates"):
+          machine.succeed(f"{post} -d @/etc/openathlete/first.json http://localhost/api/user")
+          session = json.loads(machine.succeed(f"{post} -d @/etc/openathlete/first.json http://localhost/api/auth/login"))
+          token = session["accessToken"]
+          assert token.count(".") == 2, f"login returned no JWT: {session}"
+          me = json.loads(machine.succeed(f"curl --fail -H 'Authorization: Bearer {token}' http://localhost/api/user/me"))
+          assert me["email"] == "athlete@example.com", f"authenticated request returned {me}"
+
+      with subtest("signup is invitation-only once the first account exists"):
+          status = machine.succeed("curl -s -o /dev/null -w '%{http_code}' -X POST -H 'Content-Type: application/json' -d @/etc/openathlete/second.json http://localhost/api/user")
+          assert status == "403", f"second signup answered {status}"
+
+      with subtest("socket.io is reachable through nginx, including the websocket upgrade"):
+          machine.succeed("curl --fail -s 'http://localhost/socket.io/?EIO=4&transport=polling' | grep -F '\"sid\"'")
+          status = machine.succeed(
+              "(curl -s -o /dev/null -w '%{http_code}' --max-time 5"
+              " -H 'Connection: Upgrade' -H 'Upgrade: websocket'"
+              " -H 'Sec-WebSocket-Version: 13' -H 'Sec-WebSocket-Key: dGhlIHNhbXBsZSBub25jZQ=='"
+              " 'http://localhost/socket.io/?EIO=4&transport=websocket' || true)"
+          )
+          assert status == "101", f"websocket upgrade through nginx returned {status}"
+
+      with subtest("OAuth discovery documents come from the API, not the SPA"):
+          metadata = json.loads(machine.succeed("curl --fail http://localhost/.well-known/oauth-authorization-server"))
+          assert metadata["token_endpoint"].startswith("http://localhost"), f"unexpected metadata: {metadata}"
+
+      with subtest("the vector extension that migrations require is installed"):
+          machine.succeed("sudo -u postgres psql openathlete -tAc \"select extname from pg_extension where extname = 'vector'\" | grep -x vector")
+
+      with subtest("Redis needs a password, does not evict, and the API is connected to it"):
+          machine.succeed("redis-cli -p ${toString redisPort} ping | grep -F NOAUTH")
+          redis = "redis-cli -p ${toString redisPort} -a ${redisPassword} --no-auth-warning"
+          machine.succeed(f"{redis} config get maxmemory-policy | grep -x noeviction")
+          clients = int(machine.succeed(f"{redis} info clients | tr -d '\\r' | sed -n 's/^connected_clients://p'"))
+          assert clients > 1, f"the API holds no connection to Redis ({clients} client)"
+          machine.wait_until_succeeds(f"{redis} client list | grep -F ' db=1 '")
+          machine.wait_until_succeeds(f"{redis} client list | grep -F ' db=2 '")
+          machine.succeed("grep '^include' /run/redis-openathlete/nixos.conf | cut -d'\"' -f2 | xargs grep -F 'maxmemory-policy noeviction'")
+
+      with subtest("the service restarts, migrations are idempotent and the account survives"):
+          machine.succeed("systemctl restart openathlete.service")
+          machine.wait_for_unit("openathlete.service")
+          machine.wait_until_succeeds("curl --fail http://localhost/api/health | grep -F '\"status\":\"ok\"'")
+          machine.succeed(f"{post} -d @/etc/openathlete/first.json http://localhost/api/auth/login | grep -F accessToken")
+
+      with subtest("the service worker is always revalidated"):
+          h = response_headers("/sw.js")
+          assert "cache-control: no-cache" in h and "x-content-type-options: nosniff" in h, h
+    '';
+}
diff --git a/pkgs/by-name/op/openathlete/package.nix b/pkgs/by-name/op/openathlete/package.nix
index 42987d43baf5..c7e88cb4dc29 100644
--- a/pkgs/by-name/op/openathlete/package.nix
+++ b/pkgs/by-name/op/openathlete/package.nix
@@ -14,6 +14,8 @@
   openssl,
   prisma_6,
   prisma-engines_6,
+  runCommand,
+  nixosTests,
   nix-update-script,
 }:
 
@@ -225,7 +227,18 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = {
+      inherit (nixosTests) openathlete;
+
+      migrate-help =
+        runCommand "openathlete-migrate-help" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
+          ''
+            openathlete-migrate --help | grep -F 'prisma migrate deploy' > $out
+          '';
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Self-hostable endurance training platform for athletes and coaches";
