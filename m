From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/openfga: init
Date: Sat, 17 Oct 2026 06:12:12 +0000
Message-ID: <575139.patch.6e1d6e60c74c@nixpkgs.nixlore.dev>
In-Reply-To: <575139@nixpkgs.nixlore.dev>
References: <575139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575139/commits/6e1d6e60c74c4452eafd5016e7e31796df8febe8
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/security/openfga.nix   | 245 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/openfga.nix                       |  89 +++++++
 5 files changed, 338 insertions(+)
 create mode 100644 nixos/modules/services/security/openfga.nix
 create mode 100644 nixos/tests/openfga.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d85eb4a4746a..9e54117ddf5f 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -193,6 +193,8 @@
 
 - [ioquake3](https://ioquake3.org), an open-source port of the 3D action shooter Quake 3 Arena. Available as [programs.ioquake3](#opt-programs.ioquake3.enable).
 
+- [OpenFGA](https://openfga.dev/), an authorization server inspired by Google Zanzibar, with in-memory, SQLite, PostgreSQL, and MySQL datastores. Available as [services.openfga](#opt-services.openfga.enable).
+
 - [Greenlight](https://github.com/bigbluebutton/greenlight), an end-user web interface for the virtual classroom software BigBlueButton. Available as [services.greenlight](#opt-services.greenlight.enable).
 
 - [Jellystat](https://github.com/CyferShepard/Jellystat), a free and open-source statistics app for Jellyfin. Available as [services.jellystat](#opt-services.jellystat.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 34952319ab8b..c354726fa296 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1611,6 +1611,7 @@
   ./services/security/oauth2-proxy-nginx.nix
   ./services/security/oauth2-proxy.nix
   ./services/security/openbao.nix
+  ./services/security/openfga.nix
   ./services/security/opensnitch.nix
   ./services/security/paretosecurity.nix
   ./services/security/pass-secret-service.nix
diff --git a/nixos/modules/services/security/openfga.nix b/nixos/modules/services/security/openfga.nix
new file mode 100644
index 000000000000..de4b7dc0045d
--- /dev/null
+++ b/nixos/modules/services/security/openfga.nix
@@ -0,0 +1,245 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    getExe
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    mkPackageOption
+    optional
+    types
+    ;
+
+  cfg = config.services.openfga;
+
+  settingsFormat = pkgs.formats.yaml { };
+  configFile = settingsFormat.generate "openfga-config.yaml" (
+    lib.filterAttrsRecursive (_: v: v != null) cfg.settings
+  );
+
+  engine = cfg.settings.datastore.engine;
+  localPostgres = cfg.database.createLocally && engine == "postgres";
+  localMysql = cfg.database.createLocally && engine == "mysql";
+
+  mkAddrOption =
+    default: description:
+    mkOption {
+      type = types.str;
+      inherit default description;
+    };
+in
+{
+  meta.maintainers = pkgs.openfga.meta.maintainers;
+
+  options.services.openfga = {
+    enable = mkEnableOption "OpenFGA, an authorization server inspired by Google Zanzibar";
+
+    package = mkPackageOption pkgs "openfga" { };
+
+    settings = mkOption {
+      default = { };
+      description = ''
+        Configuration for OpenFGA, written to {file}`/etc/openfga/config.yaml`.
+        See <https://openfga.dev/docs/getting-started/setup-openfga/configuration> for the available options.
+      '';
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+
+        options = {
+          datastore = mkOption {
+            default = { };
+            description = "Datastore configuration.";
+            type = types.submodule {
+              freeformType = settingsFormat.type;
+
+              options = {
+                engine = mkOption {
+                  type = types.enum [
+                    "memory"
+                    "postgres"
+                    "mysql"
+                    "sqlite"
+                  ];
+                  default = "memory";
+                  description = "Datastore engine.";
+                };
+
+                uri = mkOption {
+                  type = types.nullOr types.str;
+                  default =
+                    if localPostgres then
+                      "postgres:///openfga?host=/run/postgresql"
+                    else if localMysql then
+                      "openfga@unix(/run/mysqld/mysqld.sock)/openfga?parseTime=true"
+                    else if engine == "sqlite" then
+                      "file:/var/lib/openfga/openfga.db"
+                    else
+                      null;
+                  defaultText = lib.literalMD ''
+                    `"file:/var/lib/openfga/openfga.db"` for `sqlite`, the local database's Unix socket when {option}`services.openfga.database.createLocally` is enabled, and `null` otherwise
+                  '';
+                  example = "postgres://openfga@db.example.com:5432/openfga";
+                  description = "Connection URI for the datastore, required for every engine other than `memory`.";
+                };
+              };
+            };
+          };
+
+          http = mkOption {
+            default = { };
+            description = "HTTP server configuration.";
+            type = types.submodule {
+              freeformType = settingsFormat.type;
+              options.addr = mkAddrOption "127.0.0.1:8080" "Address the HTTP server listens on.";
+            };
+          };
+
+          grpc = mkOption {
+            default = { };
+            description = "gRPC server configuration.";
+            type = types.submodule {
+              freeformType = settingsFormat.type;
+              options.addr = mkAddrOption "127.0.0.1:8081" "Address the gRPC server listens on.";
+            };
+          };
+
+          metrics = mkOption {
+            default = { };
+            description = "Prometheus metrics configuration.";
+            type = types.submodule {
+              freeformType = settingsFormat.type;
+              options.addr = mkAddrOption "127.0.0.1:2112" "Address the metrics server listens on.";
+            };
+          };
+        };
+      };
+    };
+
+    database.createLocally = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to create a local PostgreSQL or MySQL database and user named `openfga`, which OpenFGA connects to over a Unix socket.
+        With `mysql`, {option}`services.mysql.package` has to be MySQL, since OpenFGA's migrations fail on MariaDB.
+      '';
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/run/secrets/openfga.env";
+      description = ''
+        Environment file for passing secrets as the environment variables listed in <https://openfga.dev/docs/getting-started/setup-openfga/configuration>.
+        Variables set in it take precedence over {option}`services.openfga.settings`.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable (mkMerge [
+    {
+      assertions = [
+        {
+          assertion = engine == "memory" || cfg.settings.datastore.uri != null;
+          message = "services.openfga.settings.datastore.uri must be set when the engine is ${engine}.";
+        }
+        {
+          assertion = cfg.database.createLocally -> localPostgres || localMysql;
+          message = "services.openfga.database.createLocally only supports the postgres and mysql engines.";
+        }
+        {
+          assertion = localMysql -> lib.getName config.services.mysql.package != lib.getName pkgs.mariadb;
+          message = "services.openfga.database.createLocally needs services.mysql.package to be MySQL, since OpenFGA's migrations fail on MariaDB.";
+        }
+      ];
+
+      environment.etc."openfga/config.yaml".source = configFile;
+
+      systemd.services.openfga = {
+        description = "OpenFGA authorization server";
+        wantedBy = [ "multi-user.target" ];
+        wants = [ "network-online.target" ];
+        after = [
+          "network-online.target"
+        ]
+        ++ optional localPostgres "postgresql.target"
+        ++ optional localMysql "mysql.service";
+        requires = optional localPostgres "postgresql.target" ++ optional localMysql "mysql.service";
+        restartTriggers = [ configFile ];
+
+        serviceConfig = {
+          ExecStartPre = mkIf (engine != "memory") "${getExe cfg.package} migrate";
+          ExecStart = "${getExe cfg.package} run";
+          EnvironmentFile = optional (cfg.environmentFile != null) cfg.environmentFile;
+          Restart = "on-failure";
+
+          DynamicUser = true;
+          User = "openfga";
+          StateDirectory = "openfga";
+          UMask = "0077";
+
+          CapabilityBoundingSet = "";
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          NoNewPrivileges = true;
+          PrivateDevices = true;
+          PrivateUsers = true;
+          ProcSubset = "pid";
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+          ];
+        };
+      };
+    }
+
+    (mkIf localPostgres {
+      services.postgresql = {
+        enable = true;
+        ensureDatabases = [ "openfga" ];
+        ensureUsers = [
+          {
+            name = "openfga";
+            ensureDBOwnership = true;
+          }
+        ];
+      };
+    })
+
+    (mkIf localMysql {
+      services.mysql = {
+        enable = true;
+        ensureDatabases = [ "openfga" ];
+        ensureUsers = [
+          {
+            name = "openfga";
+            ensurePermissions."openfga.*" = "ALL PRIVILEGES";
+          }
+        ];
+      };
+    })
+  ]);
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 945eb45b44ae..43661589361c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1409,6 +1409,7 @@ in
     _module.args.opencloudPackage = pkgs.opencloud-production;
     _module.args.name = "opencloud-production";
   };
+  openfga = runTest ./openfga.nix;
   openldap = runTest ./openldap.nix;
   openresty = import ./openresty.nix { inherit lib runTest; };
   openresty-lua = runTest ./openresty-lua.nix;
diff --git a/nixos/tests/openfga.nix b/nixos/tests/openfga.nix
new file mode 100644
index 000000000000..37de49f6b6a4
--- /dev/null
+++ b/nixos/tests/openfga.nix
@@ -0,0 +1,89 @@
+{ pkgs, ... }:
+
+let
+  mkNode =
+    openfga:
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.curl ];
+      services.openfga = openfga // {
+        enable = true;
+      };
+    };
+in
+{
+  name = "openfga";
+  meta.maintainers = pkgs.openfga.meta.maintainers;
+
+  nodes = {
+    memory = mkNode { };
+
+    sqlite = mkNode {
+      settings = {
+        datastore.engine = "sqlite";
+        authn.method = "preshared";
+      };
+      environmentFile = pkgs.writeText "openfga.env" "OPENFGA_AUTHN_PRESHARED_KEYS=test-key";
+    };
+
+    postgres = mkNode {
+      settings.datastore.engine = "postgres";
+      database.createLocally = true;
+    };
+
+    mysql =
+      { pkgs, ... }:
+      {
+        imports = [
+          (mkNode {
+            settings.datastore.engine = "mysql";
+            database.createLocally = true;
+          })
+        ];
+        services.mysql.package = pkgs.mysql84;
+      };
+  };
+
+  testScript = ''
+    import json
+
+    api = "http://127.0.0.1:8080"
+    auth = {sqlite: "-H 'Authorization: Bearer test-key'"}
+
+    def curl(machine, args):
+        return machine.succeed(f"curl -sf {auth.get(machine, ''')} {args}")
+
+    def wait_ready(machine):
+        machine.wait_for_unit("openfga.service")
+        machine.wait_for_open_port(8080)
+        machine.wait_until_succeeds(f"curl -sf {auth.get(machine, ''')} {api}/healthz")
+
+    def store_names(machine):
+        return [s["name"] for s in json.loads(curl(machine, f"{api}/stores"))["stores"]]
+
+    start_all()
+
+    for machine in [memory, sqlite, postgres, mysql]:
+        with subtest(f"{machine.name} creates a store"):
+            wait_ready(machine)
+            curl(machine, f"-X POST -H 'Content-Type: application/json' -d '{{\"name\": \"test\"}}' {api}/stores")
+            assert store_names(machine) == ["test"]
+
+    for machine in [sqlite, postgres, mysql]:
+        with subtest(f"{machine.name} keeps the store across restarts"):
+            machine.systemctl("restart openfga.service")
+            wait_ready(machine)
+            assert store_names(machine) == ["test"]
+
+    with subtest("the preshared key from environmentFile is required"):
+        status = sqlite.succeed(f"curl -s -o /dev/null -w '%{{http_code}}' {api}/stores")
+        assert status == "401", status
+
+    with subtest("servers listen on the configured addresses only"):
+        for machine in [memory, sqlite, postgres, mysql]:
+            listening = sorted(
+                t for t in machine.succeed("ss -ltnH").split() if t.endswith((":8080", ":8081", ":2112"))
+            )
+            assert listening == ["127.0.0.1:2112", "127.0.0.1:8080", "127.0.0.1:8081"], listening
+  '';
+}
