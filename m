From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cleanuparr: init
Date: Thu, 26 Nov 2026 11:57:54 +0000
Message-ID: <593588.patch.80aa1a5c514d@nixpkgs.nixlore.dev>
In-Reply-To: <593588@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588/commits/80aa1a5c514d15bb0243cff401a54ba5b198b990
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  18 ++
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/cleanuparr.md     |  89 ++++++
 nixos/modules/services/misc/cleanuparr.nix    | 294 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/cleanuparr.nix                    |  85 +++++
 pkgs/by-name/cl/cleanuparr/package.nix        |   2 +
 8 files changed, 492 insertions(+)
 create mode 100644 nixos/modules/services/misc/cleanuparr.md
 create mode 100644 nixos/modules/services/misc/cleanuparr.nix
 create mode 100644 nixos/tests/cleanuparr.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index de92e9508fc2..43e05b346e53 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1,4 +1,22 @@
 {
+  "module-services-cleanuparr": [
+    "index.html#module-services-cleanuparr"
+  ],
+  "module-services-cleanuparr-basic-usage": [
+    "index.html#module-services-cleanuparr-basic-usage"
+  ],
+  "module-services-cleanuparr-environment": [
+    "index.html#module-services-cleanuparr-environment"
+  ],
+  "module-services-cleanuparr-network": [
+    "index.html#module-services-cleanuparr-network"
+  ],
+  "module-services-cleanuparr-postgresql": [
+    "index.html#module-services-cleanuparr-postgresql"
+  ],
+  "module-services-cleanuparr-storage": [
+    "index.html#module-services-cleanuparr-storage"
+  ],
   "module-services-jellystat": [
     "index.html#module-services-jellystat"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2a3ad5109485..96a962245dd0 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -14,6 +14,8 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- [Cleanuparr](https://github.com/Cleanuparr/Cleanuparr), a download queue cleaner for the *arr ecosystem. Available as [services.cleanuparr](#opt-services.cleanuparr.enable).
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 34952319ab8b..378a8fb68e24 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -895,6 +895,7 @@
   ./services/misc/castsponsorskip.nix
   ./services/misc/cfdyndns.nix
   ./services/misc/cgminer.nix
+  ./services/misc/cleanuparr.nix
   ./services/misc/clipcat.nix
   ./services/misc/clipmenu.nix
   ./services/misc/cliproxyapi.nix
diff --git a/nixos/modules/services/misc/cleanuparr.md b/nixos/modules/services/misc/cleanuparr.md
new file mode 100644
index 000000000000..c22172982f32
--- /dev/null
+++ b/nixos/modules/services/misc/cleanuparr.md
@@ -0,0 +1,89 @@
+# Cleanuparr {#module-services-cleanuparr}
+
+[Cleanuparr](https://github.com/Cleanuparr/Cleanuparr) is a download queue cleaner for the *arr ecosystem.
+
+## Basic usage {#module-services-cleanuparr-basic-usage}
+
+```nix
+{
+  services.cleanuparr = {
+    enable = true;
+    openFirewall = true;
+  };
+}
+```
+
+This configuration runs Cleanuparr with a SQLite database and serves the web UI on port `11011` on all interfaces. {option}`services.cleanuparr.openFirewall` opens that port in the firewall; it defaults to `false`.
+
+## Storage and service account {#module-services-cleanuparr-storage}
+
+Cleanuparr stores its configuration, SQLite database and ASP.NET Data Protection keyring in {option}`services.cleanuparr.dataDir`, passed to the service as `CLEANUPARR_CONFIG_PATH`. The module creates the directory with mode `0750` and leaves the mode of an existing directory unchanged.
+
+Logs go to `/var/log/cleanuparr`, which systemd creates and owns through `LogsDirectory`.
+
+The module creates a system user and group named `cleanuparr`. A custom {option}`services.cleanuparr.user` or {option}`services.cleanuparr.group` must already exist. Use a shared group to give other *arr services access to files that Cleanuparr manages.
+
+## Environment variables {#module-services-cleanuparr-environment}
+
+```nix
+{
+  services.cleanuparr.settings = {
+    BIND_ADDRESS = "127.0.0.1";
+    TZ = "Australia/Melbourne";
+    DOTNET_GCConserveMemory = 5;
+  };
+}
+```
+
+Each attribute of {option}`services.cleanuparr.settings` becomes an environment variable of the same name, matching the variables in the upstream documentation. Attributes set to `null` are omitted. The module declares and validates common variables, such as `PORT`, `BIND_ADDRESS`, `BASE_PATH` and the database variables, and passes any other attribute through unchecked.
+
+The module sets `CLEANUPARR_CONFIG_PATH`, `CLEANUPARR_LOGS_PATH` and `POSTGRES_PASS` itself and rejects them in `settings`.
+
+`settings` values end up in the world-readable Nix store. Put secrets in a file and point {option}`services.cleanuparr.environmentFile` at it. systemd reads that file at runtime, and Nix does not validate its contents.
+
+## Network and reverse proxy {#module-services-cleanuparr-network}
+
+```nix
+{
+  services.cleanuparr.settings = {
+    BIND_ADDRESS = "127.0.0.1";
+    BASE_PATH = "/cleanuparr";
+  };
+}
+```
+
+`PORT` sets the TCP port of the web UI and API. `BIND_ADDRESS` accepts a literal IP address, or `0.0.0.0` or `*` for all interfaces.
+
+`BASE_PATH` serves Cleanuparr under a URL prefix behind a reverse proxy. The path starts with `/`, does not end with `/`, and contains only letters, numbers, hyphens and underscores in each segment. Evaluation fails for paths with dots or repeated slashes.
+
+## PostgreSQL {#module-services-cleanuparr-postgresql}
+
+```nix
+{
+  services.cleanuparr.settings.DATABASE_PROVIDER = "postgres";
+}
+```
+
+With `DATABASE_PROVIDER = "postgres"`, the module provisions a local PostgreSQL database and role named after `POSTGRES_DB` and `POSTGRES_USER`, and enables `services.postgresql` with `mkDefault`. Cleanuparr connects over the Unix socket in `/run/postgresql` with peer authentication, which needs no password and no extra `pg_hba.conf` entry. Peer authentication requires `POSTGRES_USER` to equal {option}`services.cleanuparr.user`.
+
+To connect to an external PostgreSQL instance, turn off local provisioning and give a host and password file:
+
+```nix
+{
+  services.cleanuparr = {
+    enable = true;
+    database = {
+      createLocally = false;
+      passwordFile = "/run/secrets/cleanuparr-postgres";
+    };
+    settings = {
+      DATABASE_PROVIDER = "postgres";
+      POSTGRES_HOST = "db.example.com";
+    };
+  };
+}
+```
+
+`POSTGRES_PORT` defaults to Npgsql's default of `5432`. systemd loads {option}`services.cleanuparr.database.passwordFile` with `LoadCredential`, and the start script exports its contents as `POSTGRES_PASS`, so the password stays out of the Nix store and the unit file.
+
+`POSTGRES_EXTRA_PARAMS` appends Npgsql connection-string parameters, such as `SSL Mode=Require`, without validation.
diff --git a/nixos/modules/services/misc/cleanuparr.nix b/nixos/modules/services/misc/cleanuparr.nix
new file mode 100644
index 000000000000..154b6e565f10
--- /dev/null
+++ b/nixos/modules/services/misc/cleanuparr.nix
@@ -0,0 +1,294 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.cleanuparr;
+  isPg = cfg.settings.DATABASE_PROVIDER == "postgres";
+  pgLocal = isPg && cfg.database.createLocally;
+
+  # Mirrors Cleanuparr.Shared.Helpers.BasePathValidator: must start with '/', contain no dots or double slashes, no trailing slash, and only letters/numbers/hyphens/underscores per path segment.
+  basePathValid = p: builtins.match "/[a-zA-Z0-9_-]+(/[a-zA-Z0-9_-]+)*" p != null;
+
+  # Variables derived from other module options; setting them through
+  # `settings` would conflict with the module.
+  managedVariables = [
+    "CLEANUPARR_CONFIG_PATH"
+    "CLEANUPARR_LOGS_PATH"
+    "POSTGRES_PASS"
+  ];
+in
+{
+  options.services.cleanuparr = {
+    enable = lib.mkEnableOption "Cleanuparr, an advanced download queue cleaner for the *arr ecosystem";
+
+    package = lib.mkPackageOption pkgs "cleanuparr" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the firewall for the configured port.";
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/cleanuparr";
+      description = "Directory for Cleanuparr's persistent state.";
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "cleanuparr";
+      description = "User account under which Cleanuparr runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "cleanuparr";
+      description = "Group under which Cleanuparr runs.";
+    };
+
+    database = {
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to provision a local PostgreSQL database and role when
+          {option}`services.cleanuparr.settings.DATABASE_PROVIDER` is `postgres`.
+        '';
+      };
+
+      passwordFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        example = "/run/secrets/cleanuparr-postgres";
+        description = ''
+          File containing the password for an external PostgreSQL instance.
+          The service receives its contents as `POSTGRES_PASS`.
+        '';
+      };
+    };
+
+    settings = lib.mkOption {
+      default = { };
+      example = lib.literalExpression ''
+        {
+          BIND_ADDRESS = "127.0.0.1";
+          BASE_PATH = "/cleanuparr";
+          TZ = "Australia/Melbourne";
+        }
+      '';
+      description = ''
+        Environment variables passed to Cleanuparr. Variables set to `null`
+        are omitted. See the [Cleanuparr repository](https://github.com/Cleanuparr/Cleanuparr)
+        for the supported variables.
+
+        NixOS stores these values in the world-readable Nix store. Put secrets
+        in {option}`services.cleanuparr.environmentFile` instead.
+      '';
+      type = lib.types.submodule {
+        freeformType =
+          with lib.types;
+          attrsOf (
+            nullOr (oneOf [
+              str
+              int
+            ])
+          );
+
+        options = {
+          PORT = lib.mkOption {
+            type = lib.types.port;
+            default = 11011;
+            description = "TCP port used by Cleanuparr's web UI and API.";
+          };
+
+          BIND_ADDRESS = lib.mkOption {
+            type = lib.types.str;
+            default = "0.0.0.0";
+            example = "127.0.0.1";
+            description = "IP address or wildcard address on which Cleanuparr listens.";
+          };
+
+          BASE_PATH = lib.mkOption {
+            type = lib.types.nullOr (lib.types.addCheck lib.types.str basePathValid);
+            default = null;
+            example = "/cleanuparr";
+            description = "URL path prefix under which Cleanuparr is served.";
+          };
+
+          DATABASE_PROVIDER = lib.mkOption {
+            type = lib.types.enum [
+              "sqlite"
+              "postgres"
+            ];
+            default = "sqlite";
+            description = "Database backend used by Cleanuparr.";
+          };
+
+          POSTGRES_HOST = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+            default = if pgLocal then "/run/postgresql" else null;
+            defaultText = lib.literalExpression ''
+              if settings.DATABASE_PROVIDER == "postgres" && database.createLocally
+              then "/run/postgresql"
+              else null
+            '';
+            example = "db.example.com";
+            description = ''
+              PostgreSQL host. A value starting with `/` is a Unix socket directory.
+            '';
+          };
+
+          POSTGRES_PORT = lib.mkOption {
+            type = lib.types.nullOr lib.types.port;
+            default = null;
+            example = 5432;
+            description = "PostgreSQL port. `null` uses Npgsql's default of `5432`.";
+          };
+
+          POSTGRES_USER = lib.mkOption {
+            type = lib.types.str;
+            default = "cleanuparr";
+            description = "PostgreSQL username.";
+          };
+
+          POSTGRES_DB = lib.mkOption {
+            type = lib.types.str;
+            default = "cleanuparr";
+            description = "PostgreSQL database name.";
+          };
+
+          POSTGRES_EXTRA_PARAMS = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+            default = null;
+            example = "SSL Mode=Require;Trust Server Certificate=true";
+            description = "Additional Npgsql connection-string parameters.";
+          };
+        };
+      };
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = "Environment file for secrets and other runtime variables.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = isPg && !cfg.database.createLocally -> cfg.settings.POSTGRES_HOST != null;
+        message = "services.cleanuparr.settings.POSTGRES_HOST must be set when DATABASE_PROVIDER is \"postgres\" and database.createLocally is false.";
+      }
+      {
+        assertion = isPg && !cfg.database.createLocally -> cfg.database.passwordFile != null;
+        message = "services.cleanuparr.database.passwordFile must be set when DATABASE_PROVIDER is \"postgres\" and database.createLocally is false.";
+      }
+      {
+        assertion = pgLocal -> cfg.database.passwordFile == null;
+        message = "services.cleanuparr.database.passwordFile must be unset when database.createLocally is true: peer authentication needs no password.";
+      }
+      {
+        assertion = pgLocal -> cfg.settings.POSTGRES_USER == cfg.user;
+        message = "services.cleanuparr.settings.POSTGRES_USER must match services.cleanuparr.user when database.createLocally is true, since peer authentication matches on the OS username.";
+      }
+    ]
+    ++ map (name: {
+      assertion = !(cfg.settings ? ${name});
+      message = "services.cleanuparr.settings.${name} is managed by the module and must not be set.";
+    }) managedVariables;
+
+    users.users = lib.mkIf (cfg.user == "cleanuparr") {
+      cleanuparr = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = cfg.dataDir;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "cleanuparr") {
+      cleanuparr = { };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.PORT ];
+
+    # Local PostgreSQL reached over the Unix socket via peer auth; NixOS's
+    # default `local all all peer` rule covers this without a pg_hba entry.
+    services.postgresql = lib.mkIf pgLocal {
+      enable = lib.mkDefault true;
+      ensureDatabases = [ cfg.settings.POSTGRES_DB ];
+      ensureUsers = [
+        {
+          name = cfg.settings.POSTGRES_USER;
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    # The `:` prefix applies the mode only on creation, leaving the
+    # permissions of an existing data directory untouched.
+    systemd.tmpfiles.rules = [
+      "d ${cfg.dataDir} :0750 ${cfg.user} ${cfg.group} - -"
+    ];
+
+    systemd.services.cleanuparr = {
+      description = "Cleanuparr";
+      after = [ "network.target" ] ++ lib.optional pgLocal "postgresql.service";
+      wantedBy = [ "multi-user.target" ];
+
+      environment =
+        lib.mapAttrs (_: toString) (lib.filterAttrs (_: v: v != null) cfg.settings)
+        // {
+          CLEANUPARR_CONFIG_PATH = cfg.dataDir;
+          CLEANUPARR_LOGS_PATH = "/var/log/cleanuparr";
+        }
+        // lib.optionalAttrs pgLocal {
+          # Cleanuparr's connection-string builder requires a non-empty
+          # value but never validates it. Peer auth ignores the password,
+          # so this placeholder is not a secret.
+          POSTGRES_PASS = "unused-peer-auth";
+        };
+
+      # Cleanuparr only reads POSTGRES_PASS from the environment, so the
+      # LoadCredential'd file has to be exported at start.
+      script =
+        lib.optionalString (cfg.database.passwordFile != null) ''
+          export POSTGRES_PASS="$(< "$CREDENTIALS_DIRECTORY/postgres-pass")"
+        ''
+        + ''
+          exec ${lib.getExe cfg.package}
+        '';
+
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = cfg.dataDir;
+        LogsDirectory = "cleanuparr";
+        LogsDirectoryMode = "0750";
+        Restart = "on-failure";
+
+        # Hardening
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ReadWritePaths = [ cfg.dataDir ];
+      }
+      // lib.optionalAttrs (cfg.environmentFile != null) {
+        EnvironmentFile = cfg.environmentFile;
+      }
+      // lib.optionalAttrs (cfg.database.passwordFile != null) {
+        LoadCredential = [ "postgres-pass:${cfg.database.passwordFile}" ];
+      };
+    };
+  };
+
+  meta = {
+    doc = ./cleanuparr.md;
+    maintainers = with lib.maintainers; [ mistyttm ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 945eb45b44ae..eec0311a4e7b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -434,6 +434,7 @@ in
   cjdns = runTest ./cjdns.nix;
   clamav = runTest ./clamav.nix;
   clatd = runTest ./clatd.nix;
+  cleanuparr = runTest ./cleanuparr.nix;
   clickhouse = import ./clickhouse {
     inherit runTest;
     package = pkgs.clickhouse;
diff --git a/nixos/tests/cleanuparr.nix b/nixos/tests/cleanuparr.nix
new file mode 100644
index 000000000000..c81a35779d37
--- /dev/null
+++ b/nixos/tests/cleanuparr.nix
@@ -0,0 +1,85 @@
+{ lib, ... }:
+let
+  port = 11011;
+  basePath = "/cleanuparr";
+in
+{
+  name = "cleanuparr";
+  meta.maintainers = with lib.maintainers; [ mistyttm ];
+
+  nodes = {
+    # Default configuration: SQLite backend, reachable from other machines.
+    sqlite = {
+      services.cleanuparr = {
+        enable = true;
+        openFirewall = true;
+      };
+    };
+
+    # Locally provisioned PostgreSQL over a Unix socket (peer auth).
+    postgres = {
+      services.cleanuparr = {
+        enable = true;
+        settings.DATABASE_PROVIDER = "postgres";
+      };
+    };
+
+    # Custom base path, bind address and non-default data directory.
+    custom = {
+      services.cleanuparr = {
+        enable = true;
+        dataDir = "/var/lib/cleanuparr-custom";
+        settings = {
+          BIND_ADDRESS = "127.0.0.1";
+          BASE_PATH = basePath;
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    with subtest("SQLite: service starts and responds"):
+        sqlite.wait_for_unit("cleanuparr.service")
+        sqlite.wait_for_open_port(${toString port})
+        sqlite.wait_until_succeeds("curl --fail --silent http://localhost:${toString port}/health")
+        sqlite.succeed("curl --fail --silent http://localhost:${toString port}/ | grep -i cleanuparr")
+
+    with subtest("SQLite: runs as the dedicated user with correct state dir"):
+        assert sqlite.succeed("systemctl show cleanuparr.service -p User --value").strip() == "cleanuparr"
+        assert sqlite.succeed("stat -c %U:%G:%a /var/lib/cleanuparr").strip() == "cleanuparr:cleanuparr:750"
+        # migrations ran and the database was written to the data dir
+        sqlite.wait_until_succeeds("find /var/lib/cleanuparr -name '*.db' | grep .")
+
+    with subtest("SQLite: openFirewall exposes the port to other machines"):
+        postgres.wait_until_succeeds("curl --fail --silent http://sqlite:${toString port}/health")
+
+    with subtest("PostgreSQL: local database is provisioned and used"):
+        postgres.wait_for_unit("postgresql.service")
+        postgres.wait_for_unit("cleanuparr.service")
+        postgres.wait_for_open_port(${toString port})
+        postgres.wait_until_succeeds("curl --fail --silent http://localhost:${toString port}/health")
+        # migrations created tables in the provisioned database
+        postgres.wait_until_succeeds(
+            "test \"$(sudo -u cleanuparr psql -d cleanuparr -tAc "
+            "\"select count(*) from information_schema.tables "
+            "where table_schema not in ('pg_catalog','information_schema')\")\" -gt 0"
+        )
+        # not exposed externally without openFirewall
+        sqlite.fail("curl --fail --silent --max-time 5 http://postgres:${toString port}/health")
+
+    with subtest("Custom: base path, bind address and directories"):
+        custom.wait_for_unit("cleanuparr.service")
+        custom.wait_for_open_port(${toString port}, "127.0.0.1")
+        custom.wait_until_succeeds("curl --fail --silent http://127.0.0.1:${toString port}${basePath}/health")
+        assert custom.succeed("stat -c %U:%G:%a /var/lib/cleanuparr-custom").strip() == "cleanuparr:cleanuparr:750"
+        assert custom.succeed("stat -c %U:%G:%a /var/log/cleanuparr").strip() == "cleanuparr:cleanuparr:750"
+        custom.wait_until_succeeds("find /var/log/cleanuparr -type f | grep .")
+
+    with subtest("Existing data directory keeps its permissions"):
+        custom.succeed("chmod 0770 /var/lib/cleanuparr-custom")
+        custom.succeed("systemd-tmpfiles --create")
+        assert custom.succeed("stat -c %a /var/lib/cleanuparr-custom").strip() == "770"
+  '';
+}
diff --git a/pkgs/by-name/cl/cleanuparr/package.nix b/pkgs/by-name/cl/cleanuparr/package.nix
index 1b911e93f415..b04e7cfc6b8d 100644
--- a/pkgs/by-name/cl/cleanuparr/package.nix
+++ b/pkgs/by-name/cl/cleanuparr/package.nix
@@ -10,6 +10,7 @@
   dart-sass,
   makeWrapper,
   gcc,
+  nixosTests,
 }:
 buildDotnetModule (finalAttrs: {
   pname = "cleanuparr";
@@ -71,6 +72,7 @@ buildDotnetModule (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) cleanuparr; };
   };
 
   meta = {
