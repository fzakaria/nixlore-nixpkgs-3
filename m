From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esel: init at 0-unstable-2026-12-29
Date: Thu, 31 Dec 2026 12:09:58 +0000
Message-ID: <609801.patch.8ee360d59959@nixpkgs.nixlore.dev>
In-Reply-To: <609801@nixpkgs.nixlore.dev>
References: <609801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609801/commits/8ee360d59959b1d9e8eac4caa88cd6182631736c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the esel bike-sharing backend package, a NixOS module, and a NixOS
test. The source is referenced from the local checkout because the
upstream repository is currently private.
---
 nixos/modules/module-list.nix            |   1 +
 nixos/modules/services/web-apps/esel.nix | 349 +++++++++++++++++++++++
 nixos/tests/all-tests.nix                |   1 +
 nixos/tests/web-apps/esel.nix            | 117 ++++++++
 pkgs/by-name/es/esel/package.nix         | 141 +++++++++
 5 files changed, 609 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/esel.nix
 create mode 100644 nixos/tests/web-apps/esel.nix
 create mode 100644 pkgs/by-name/es/esel/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c36cb3d74a38..c768b8eb4b73 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1744,6 +1744,7 @@
   ./services/web-apps/elk.nix
   ./services/web-apps/engelsystem.nix
   ./services/web-apps/ente.nix
+  ./services/web-apps/esel.nix
   ./services/web-apps/fediwall.nix
   ./services/web-apps/feishin.nix
   ./services/web-apps/fider.nix
diff --git a/nixos/modules/services/web-apps/esel.nix b/nixos/modules/services/web-apps/esel.nix
new file mode 100644
index 000000000000..51f409d9ac20
--- /dev/null
+++ b/nixos/modules/services/web-apps/esel.nix
@@ -0,0 +1,349 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.esel;
+  defaultUser = "esel";
+  defaultGroup = "esel";
+
+  env = {
+    NODE_ENV = "production";
+    HOST = cfg.host;
+    PORT = toString cfg.port;
+    BASE_URL = cfg.baseUrl;
+    KEYCLOAK_URL = cfg.keycloakUrl;
+  }
+  // lib.optionalAttrs (cfg.database.url != null) {
+    DATABASE_URL = cfg.database.url;
+  }
+  // cfg.environment;
+
+  environmentValues = lib.mapAttrs (
+    _: value:
+    if lib.isBool value then
+      lib.boolToString value
+    else if lib.isList value then
+      lib.concatStringsSep " " (map toString value)
+    else
+      toString value
+  ) env;
+in
+{
+  meta.maintainers = with lib.maintainers; [ onny ];
+
+  options.services.esel = {
+    enable = lib.mkEnableOption "esel bike-sharing platform";
+
+    package = lib.mkPackageOption pkgs "esel" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = defaultUser;
+      description = "User account under which esel runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = defaultGroup;
+      description = "Group under which esel runs.";
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/esel";
+      description = "Directory for runtime state such as sessions.";
+    };
+
+    host = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      description = "Address the esel server listens on.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 3000;
+      description = "TCP port the esel server listens on.";
+    };
+
+    baseUrl = lib.mkOption {
+      type = lib.types.str;
+      default = "http://localhost:${toString cfg.port}/";
+      defaultText = lib.literalExpression ''"http://localhost:''${config.services.esel.port}/"'';
+      description = "Public base URL of the esel instance, including a trailing slash.";
+    };
+
+    keycloakUrl = lib.mkOption {
+      type = lib.types.str;
+      example = "https://auth.example.com";
+      description = "URL of the Keycloak server used for authentication.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the configured port in the firewall.";
+    };
+
+    environment = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.oneOf [
+          lib.types.str
+          lib.types.int
+          lib.types.float
+          lib.types.bool
+          lib.types.path
+          lib.types.package
+        ]
+      );
+      default = { };
+      example = lib.literalExpression ''
+        {
+          SESSION_SECRET = "change-me";
+          KEYCLOAK_CLIENT_SECRET = "change-me";
+          KEYCLOAK_SERVICE_CLIENT_SECRET = "change-me";
+          ESEL_WEBHOOK_SECRET = "change-me";
+          ESEL_TELEGRAM_WEBHOOK_SECRET = "change-me";
+        }
+      '';
+      description = ''
+        Extra environment variables for the esel server and migration service.
+        At minimum `SESSION_SECRET`, `KEYCLOAK_CLIENT_SECRET`,
+        `KEYCLOAK_SERVICE_CLIENT_SECRET`, `ESEL_WEBHOOK_SECRET` and
+        `ESEL_TELEGRAM_WEBHOOK_SECRET` must be provided, either here or via
+        {option}`services.esel.environmentFiles`.
+      '';
+    };
+
+    environmentFiles = lib.mkOption {
+      type = lib.types.listOf lib.types.path;
+      default = [ ];
+      example = [ "/run/secrets/esel.env" ];
+      description = "Files to load additional environment variables from.";
+    };
+
+    database = {
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to enable and configure a local PostgreSQL server with the
+          required extensions. TimescaleDB is unfree; set
+          `nixpkgs.config.allowUnfree = true` when using this option.
+        '';
+      };
+
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "esel";
+        description = "Name of the PostgreSQL database.";
+      };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = cfg.user;
+        defaultText = lib.literalExpression "config.services.esel.user";
+        description = ''
+          PostgreSQL role used by esel. When creating the database locally this
+          must match the system user running the service (peer authentication).
+          The role is created as a superuser because migrations install
+          extensions and configure TimescaleDB policies.
+        '';
+      };
+
+      url = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default =
+          if cfg.database.createLocally then
+            "postgresql://${cfg.database.user}@localhost/${cfg.database.name}?host=/run/postgresql"
+          else
+            null;
+        defaultText = lib.literalExpression ''
+          "postgresql://''${config.services.esel.database.user}@localhost/''${config.services.esel.database.name}?host=/run/postgresql"
+        '';
+        description = ''
+          PostgreSQL connection URL. Required when
+          {option}`services.esel.database.createLocally` is false.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.database.createLocally || cfg.database.url != null;
+        message = "services.esel.database.url must be set when services.esel.database.createLocally is false.";
+      }
+      {
+        assertion = !cfg.database.createLocally || cfg.database.user == cfg.user;
+        message = "services.esel.database.user must match services.esel.user when using a local database.";
+      }
+      {
+        assertion = lib.hasSuffix "/" cfg.baseUrl;
+        message = "services.esel.baseUrl must end with a trailing slash.";
+      }
+    ];
+
+    users.users = lib.optionalAttrs (cfg.user == defaultUser) {
+      "${defaultUser}" = {
+        isSystemUser = true;
+        group = cfg.group;
+        description = "esel service user";
+      };
+    };
+
+    users.groups = lib.optionalAttrs (cfg.group == defaultGroup) {
+      "${defaultGroup}" = { };
+    };
+
+    systemd.tmpfiles.settings."10-esel" = {
+      "${cfg.dataDir}"."d" = {
+        mode = "0700";
+        inherit (cfg) user group;
+      };
+
+      # The server resolves its static assets relative to its working directory,
+      # which has to be writable for the file-backed session storage.
+      "${cfg.dataDir}/build"."L+" = {
+        argument = "${cfg.package}/lib/esel/build";
+      };
+
+      "${cfg.dataDir}/public"."L+" = {
+        argument = "${cfg.package}/lib/esel/public";
+      };
+    };
+
+    systemd.services.esel-migrate = {
+      description = "esel database migrations";
+      after = lib.optional cfg.database.createLocally "postgresql.target";
+      wants = lib.optional cfg.database.createLocally "postgresql.target";
+      requires = lib.optional cfg.database.createLocally "postgresql.target";
+      environment = environmentValues;
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        User = cfg.user;
+        Group = cfg.group;
+        EnvironmentFile = cfg.environmentFiles;
+        ExecStart = lib.getExe' cfg.package "esel-migrate";
+
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "0077";
+      };
+    };
+
+    systemd.services.esel = {
+      description = "esel bike-sharing platform";
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network-online.target"
+        "esel-migrate.service"
+      ]
+      ++ lib.optional cfg.database.createLocally "postgresql.target";
+      wants = [ "network-online.target" ] ++ lib.optional cfg.database.createLocally "postgresql.target";
+      requires = [
+        "esel-migrate.service"
+      ]
+      ++ lib.optional cfg.database.createLocally "postgresql.target";
+      environment = environmentValues;
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = cfg.dataDir;
+        ExecStart = lib.getExe cfg.package;
+        EnvironmentFile = cfg.environmentFiles;
+        Restart = "on-failure";
+        ReadWritePaths = [ cfg.dataDir ];
+
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "0077";
+      };
+    };
+
+    services.postgresql = lib.mkIf cfg.database.createLocally {
+      enable = true;
+      extensions =
+        ps: with ps; [
+          postgis
+          timescaledb
+        ];
+      settings.shared_preload_libraries = lib.mkDefault "timescaledb";
+      ensureDatabases = [ cfg.database.name ];
+      ensureUsers = [
+        {
+          name = cfg.database.user;
+          ensureClauses.superuser = true;
+        }
+      ];
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3604c732256e..457a55fa3a33 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -633,6 +633,7 @@ in
   ergo = runTest ./ergo.nix;
   ergochat = runTest ./ergochat.nix;
   ersatztv = runTest ./ersatztv.nix;
+  esel = runTest ./web-apps/esel.nix;
   espanso = import ./espanso.nix {
     inherit lib runTest;
   };
diff --git a/nixos/tests/web-apps/esel.nix b/nixos/tests/web-apps/esel.nix
new file mode 100644
index 000000000000..e48fb3a214d6
--- /dev/null
+++ b/nixos/tests/web-apps/esel.nix
@@ -0,0 +1,117 @@
+{ ... }:
+{
+  name = "esel";
+
+  node.pkgsReadOnly = false;
+
+  nodes.machine =
+    { pkgs, ... }:
+    let
+      issuer = "http://127.0.0.1:8080/realms/eselac";
+
+      # The application performs OIDC discovery against Keycloak at startup.
+      fakeKeycloak = pkgs.writeText "fake-keycloak.py" ''
+        import json
+        from http.server import BaseHTTPRequestHandler, HTTPServer
+
+        metadata = {
+            "issuer": "${issuer}",
+            "authorization_endpoint": "${issuer}/protocol/openid-connect/auth",
+            "token_endpoint": "${issuer}/protocol/openid-connect/token",
+            "jwks_uri": "${issuer}/protocol/openid-connect/certs",
+            "userinfo_endpoint": "${issuer}/protocol/openid-connect/userinfo",
+            "end_session_endpoint": "${issuer}/protocol/openid-connect/logout",
+            "response_types_supported": ["code"],
+            "subject_types_supported": ["public"],
+            "id_token_signing_alg_values_supported": ["RS256"],
+        }
+
+        class Handler(BaseHTTPRequestHandler):
+            def do_GET(self):
+                if self.path == "/realms/eselac/.well-known/openid-configuration":
+                    body = json.dumps(metadata).encode()
+                    self.send_response(200)
+                    self.send_header("Content-Type", "application/json")
+                    self.send_header("Content-Length", str(len(body)))
+                    self.end_headers()
+                    self.wfile.write(body)
+                else:
+                    self.send_response(404)
+                    self.end_headers()
+
+        HTTPServer(("127.0.0.1", 8080), Handler).serve_forever()
+      '';
+    in
+    {
+      nixpkgs.config.allowUnfree = true;
+      virtualisation.memorySize = 2048;
+
+      systemd.services.fake-keycloak = {
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          ExecStart = "${pkgs.python3}/bin/python3 ${fakeKeycloak}";
+          Restart = "on-failure";
+        };
+      };
+
+      services.esel = {
+        enable = true;
+        keycloakUrl = "http://127.0.0.1:8080";
+        environment = {
+          SESSION_SECRET = "test-session-secret";
+          KEYCLOAK_CLIENT_SECRET = "test-client-secret";
+          KEYCLOAK_SERVICE_CLIENT_SECRET = "test-service-client-secret";
+          ESEL_WEBHOOK_SECRET = "test-webhook-secret";
+          ESEL_TELEGRAM_WEBHOOK_SECRET = "test-telegram-webhook-secret";
+        };
+      };
+
+      systemd.services.esel.after = [ "fake-keycloak.service" ];
+      systemd.services.esel.wants = [ "fake-keycloak.service" ];
+      systemd.services.esel.serviceConfig.ExecStartPre = pkgs.writeShellScript "wait-for-keycloak" ''
+        for _ in $(seq 1 100); do
+          ${pkgs.curl}/bin/curl --fail --silent "${issuer}/.well-known/openid-configuration" >/dev/null && exit 0
+          sleep 0.1
+        done
+        exit 1
+      '';
+    };
+
+  testScript = ''
+    import json
+
+    machine.wait_for_unit("postgresql.target")
+    machine.wait_for_unit("esel-migrate.service")
+    machine.wait_for_unit("esel.service")
+    machine.wait_for_open_port(3000)
+
+    with subtest("database extensions and migrations"):
+        extensions = machine.succeed(
+            "sudo -u postgres psql -d esel -tAc \"SELECT extname FROM pg_extension\""
+        )
+        for ext in ("postgis", "timescaledb", "pg_trgm", "btree_gist"):
+            assert ext in extensions, f"Missing extension {ext}: {extensions}"
+
+        migrations = int(machine.succeed(
+            "sudo -u postgres psql -d esel -tAc \"SELECT count(*) FROM drizzle.__drizzle_migrations\""
+        ).strip())
+        assert migrations > 0, "Expected applied migrations"
+
+        hypertables = machine.succeed(
+            "sudo -u postgres psql -d esel -tAc \"SELECT hypertable_name FROM timescaledb_information.hypertables\""
+        )
+        assert "location" in hypertables, f"Expected location hypertable: {hypertables}"
+
+    with subtest("health endpoint"):
+        machine.wait_until_succeeds(
+            "curl --fail --silent http://127.0.0.1:3000/health | grep -qx OK"
+        )
+
+    with subtest("GBFS feed"):
+        gbfs = json.loads(machine.succeed(
+            "curl --fail --silent http://127.0.0.1:3000/gbfs/gbfs.json"
+        ))
+        assert gbfs["version"] == "3.2-RC", gbfs
+        assert gbfs["data"]["feeds"], gbfs
+  '';
+}
diff --git a/pkgs/by-name/es/esel/package.nix b/pkgs/by-name/es/esel/package.nix
new file mode 100644
index 000000000000..95ff5cf3f856
--- /dev/null
+++ b/pkgs/by-name/es/esel/package.nix
@@ -0,0 +1,141 @@
+{
+  lib,
+  stdenv,
+  fetchPnpmDeps,
+  fetchurl,
+  nodejs_26,
+  nodejs-slim_26,
+  node-gyp,
+  pkg-config,
+  python3,
+  pnpm_11,
+  pnpmConfigHook,
+  makeWrapper,
+  vips,
+  nixosTests,
+}:
+
+let
+  nodejs = nodejs_26;
+  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_26; };
+
+  # The upstream repository is currently private, so the source is taken from
+  # the local checkout instead of fetchFromGitHub.
+  srcRoot = /home/onny/projects/esel-next;
+
+  # sharp's build script requires node-addon-api, which is not declared as a
+  # dependency by sharp itself.
+  node-addon-api = fetchurl {
+    url = "https://registry.npmjs.org/node-addon-api/-/node-addon-api-7.1.1.tgz";
+    hash = "sha256-sQRV0VqXfAzRehyw62eeA9k5+O+NQwLrM+H3jazHH4I=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "esel";
+  version = "0-unstable-2026-12-29";
+
+  src = lib.fileset.toSource {
+    root = srcRoot;
+    fileset = lib.fileset.unions [
+      (srcRoot + "/package.json")
+      (srcRoot + "/pnpm-lock.yaml")
+      (srcRoot + "/pnpm-workspace.yaml")
+      (srcRoot + "/packages/backend")
+      (srcRoot + "/packages/db")
+    ];
+  };
+
+  pnpmWorkspaces = [ "esel-backend..." ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    inherit pnpm;
+    fetcherVersion = 5;
+    hash = "sha256-iIenKFPbCPbrpBctydkCykZJsVM/UUGReMmR/qdSMYQ=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    node-gyp
+    pkg-config
+    python3
+    pnpm
+    pnpmConfigHook
+    makeWrapper
+  ];
+
+  buildInputs = [ vips ];
+
+  env = {
+    NODE_ENV = "production";
+    SHARP_FORCE_GLOBAL_LIBVIPS = "1";
+    npm_config_nodedir = nodejs;
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Build sharp against the system libvips instead of using its prebuilt
+    # binaries.
+    rm -rf node_modules/.pnpm/@img+sharp-*
+    sharpDir=$(readlink -f packages/backend/node_modules/sharp)
+    mkdir -p "$TMPDIR/node-addon-api"
+    tar xf ${node-addon-api} -C "$TMPDIR/node-addon-api" --strip-components=1
+    ln -sfn "$TMPDIR/node-addon-api" "$(dirname "$sharpDir")/node-addon-api"
+    export NODE_PATH="${node-gyp}/lib/node_modules''${NODE_PATH:+:$NODE_PATH}"
+    (cd "$sharpDir" && node install/build.js)
+
+    pnpm --filter=esel-backend build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/esel $out/bin
+    pnpm --filter=esel-backend deploy --prod --offline $out/lib/esel
+
+    # pnpm deploy installs the prebuilt sharp binaries from the store; replace
+    # them with the sharp addon compiled against the system libvips.
+    sharpDir=$(readlink -f packages/backend/node_modules/sharp)
+    deployedSharp=$(readlink -f "$out/lib/esel/node_modules/sharp")
+    mkdir -p "$deployedSharp/src/build/Release"
+    cp "$sharpDir/src/build/Release/"*.node "$deployedSharp/src/build/Release/"
+    rm -rf "$out/lib/esel/node_modules/.pnpm"/@img+sharp-*
+    find "$out/lib/esel/node_modules" -path '*/@img/sharp-*' -delete
+
+    cp -r packages/backend/build $out/lib/esel/build
+    cp packages/db/migrate.js $out/lib/esel/
+    cp -r packages/db/drizzle $out/lib/esel/
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/esel \
+      --set NODE_ENV production \
+      --set SHARP_FORCE_GLOBAL_LIBVIPS 1 \
+      --add-flags "$out/lib/esel/node_modules/@remix-run/serve/dist/cli.js" \
+      --add-flags "$out/lib/esel/build/server/index.js"
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/esel-migrate \
+      --add-flags "$out/lib/esel/migrate.js"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests.nixos = nixosTests.esel;
+  };
+
+  meta = {
+    description = "Bike-rental platform for esel.ac";
+    homepage = "https://esel.ac";
+    license = lib.licenses.mit;
+    mainProgram = "esel";
+    maintainers = with lib.maintainers; [ onny ];
+    platforms = lib.platforms.linux;
+  };
+})
