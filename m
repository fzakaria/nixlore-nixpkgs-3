From: =?utf-8?q?=E9=AA=91=E5=A3=AB=E5=A7=AC?= <2067834160@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openlist: init
Date: Sun, 19 Jul 2026 13:33:26 +0000
Message-ID: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
In-Reply-To: <543514@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514/commits/a6dd91c22e21954830a7ca104d5347532722293b
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  27 ++
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/openlist.md   | 142 +++++++
 nixos/modules/services/web-apps/openlist.nix  | 346 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/openlist.nix                      | 156 ++++++++
 pkgs/by-name/op/openlist/package.nix          |   8 +-
 8 files changed, 682 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/web-apps/openlist.md
 create mode 100644 nixos/modules/services/web-apps/openlist.nix
 create mode 100644 nixos/tests/openlist.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index de92e9508fc2..094ff64a7406 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -490,6 +490,33 @@
   "module-services-opencloud-basic-usage": [
     "index.html#module-services-opencloud-basic-usage"
   ],
+  "module-services-openlist": [
+    "index.html#module-services-openlist"
+  ],
+  "module-services-openlist-configuration": [
+    "index.html#module-services-openlist-configuration"
+  ],
+  "module-services-openlist-database": [
+    "index.html#module-services-openlist-database"
+  ],
+  "module-services-openlist-extra-flags": [
+    "index.html#module-services-openlist-extra-flags"
+  ],
+  "module-services-openlist-extra-packages": [
+    "index.html#module-services-openlist-extra-packages"
+  ],
+  "module-services-openlist-mutable-config": [
+    "index.html#module-services-openlist-mutable-config"
+  ],
+  "module-services-openlist-quickstart": [
+    "index.html#module-services-openlist-quickstart"
+  ],
+  "module-services-openlist-secrets": [
+    "index.html#module-services-openlist-secrets"
+  ],
+  "module-services-openlist-tls": [
+    "index.html#module-services-openlist-tls"
+  ],
   "module-services-networking-pihole-ftl-configuration-inherit-dnsmasq": [
     "index.html#module-services-networking-pihole-ftl-configuration-inherit-dnsmasq"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f32619527df7..d2d27ac2268c 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -10,6 +10,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [OpenList](https://github.com/OpenListTeam/OpenList), a file list program that supports multiple storage providers, forked from Alist. Available as [services.openlist](#opt-services.openlist.enable).
+
 - [playit.gg](https://playit.gg), a tunnel service that exposes local game servers on the internet without port forwarding. Available as [services.playit](#opt-services.playit.enable).
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 149e80a60f7a..5cfecea8d9bd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1847,6 +1847,7 @@
   ./services/web-apps/onlyoffice.nix
   ./services/web-apps/open-web-calendar.nix
   ./services/web-apps/opencloud.nix
+  ./services/web-apps/openlist.nix
   ./services/web-apps/openvscode-server.nix
   ./services/web-apps/openwebrx.nix
   ./services/web-apps/outline.nix
diff --git a/nixos/modules/services/web-apps/openlist.md b/nixos/modules/services/web-apps/openlist.md
new file mode 100644
index 000000000000..bffbed9c69f4
--- /dev/null
+++ b/nixos/modules/services/web-apps/openlist.md
@@ -0,0 +1,142 @@
+# OpenList {#module-services-openlist}
+
+[OpenList](https://github.com/OpenListTeam/OpenList) is a file list program
+that supports multiple storage providers, forked from Alist.
+
+## Quickstart {#module-services-openlist-quickstart}
+
+Start a minimal local instance on `http://[::1]:5244`:
+
+```nix
+{
+  services.openlist = {
+    enable = true;
+  };
+}
+```
+
+On first start, open `http://[::1]:5244` in a browser and complete the web
+setup wizard to create the initial administrator account.
+
+## Configuration {#module-services-openlist-configuration}
+
+Configure OpenList through {option}`services.openlist.settings`. The module
+writes these settings to `config.json` in the state directory. See the
+[upstream configuration documentation](https://doc.oplist.org/configuration/configuration)
+for all available options. The module removes null values and passes undeclared
+options through.
+
+The state directory defaults to `/var/lib/openlist`. Set
+{option}`services.openlist.stateDir` to an absolute path outside the Nix store
+to use a different directory. The module creates a custom state directory with
+mode `0700`.
+
+Listen on all interfaces with a fixed JWT secret:
+
+```nix
+{
+  services.openlist = {
+    enable = true;
+    settings = {
+      scheme.address = "0.0.0.0";
+      jwt_secret._secret = "/run/secrets/openlist-jwt";
+    };
+  };
+}
+```
+
+### Secrets {#module-services-openlist-secrets}
+
+Set options containing secret data to an attribute set with the `_secret`
+attribute. The attribute points to a file that contains the value. The module
+loads the file through systemd credentials at service start and replaces the
+option with its content, so the secret never enters the Nix store. Own the file
+as `root` with mode `0400`:
+
+```nix
+{
+  services.openlist.settings.database.password._secret = "/run/secrets/openlist-db-password";
+}
+```
+
+### Persistent settings {#module-services-openlist-mutable-config}
+
+By default, {option}`services.openlist.mutableConfig` is `true`, so OpenList
+keeps settings changed through the web interface. On each start, the module
+merges the declarative configuration into the existing `config.json`, with
+declarative values taking precedence. The module always writes the defaults it
+declares, such as the listen address, ports, database file, and temporary
+directory. Options that the module does not declare and you do not set remain
+unchanged. Set `mutableConfig` to `false` to manage the configuration entirely
+declaratively.
+
+### Database {#module-services-openlist-database}
+
+OpenList uses SQLite by default. Use MySQL or PostgreSQL instead:
+
+```nix
+{
+  services.openlist.settings.database = {
+    type = "postgres";
+    host = "/run/postgresql";
+    port = 5432;
+    user = "openlist";
+    password._secret = "/run/secrets/openlist-db-password";
+    name = "openlist";
+  };
+}
+```
+
+Set a custom DSN with {option}`services.openlist.settings.database.dsn`,
+which overrides the other connection options. Read the DSN from a secret file
+with:
+
+```nix
+{
+  services.openlist.settings.database.dsn._secret = "/run/secrets/openlist-dsn";
+}
+```
+
+### TLS {#module-services-openlist-tls}
+
+Enable HTTPS by providing a certificate and key. The module passes both files
+to the service through systemd credentials. The certificate may be a Nix store
+path because it is public; the private key must remain outside the Nix store:
+
+```nix
+{
+  services.openlist.settings.scheme = {
+    https_port = 443;
+    cert_file = "/var/lib/acme/example.org/fullchain.pem";
+    key_file = "/var/lib/acme/example.org/key.pem";
+  };
+}
+```
+
+### Extra packages {#module-services-openlist-extra-packages}
+
+Add packages to the service's `PATH` with
+{option}`services.openlist.extraPackages`. To enable video thumbnail
+generation, add `pkgs.ffmpeg-headless`:
+
+```nix
+{
+  services.openlist.extraPackages = with pkgs; [
+    ffmpeg-headless
+  ];
+}
+```
+
+### Extra flags {#module-services-openlist-extra-flags}
+
+Pass extra command-line flags to the server with
+{option}`services.openlist.extraFlags`:
+
+```nix
+{
+  services.openlist.extraFlags = [
+    "--dev"
+    "--no-prefix"
+  ];
+}
+```
diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
new file mode 100644
index 000000000000..97ecae9a288a
--- /dev/null
+++ b/nixos/modules/services/web-apps/openlist.nix
@@ -0,0 +1,346 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  cfg = config.services.openlist;
+  settingsFormat = pkgs.formats.json { };
+
+  certFile = cfg.settings.scheme.cert_file or null;
+  keyFile = cfg.settings.scheme.key_file or null;
+
+  secretType = lib.types.submodule {
+    options = {
+      _secret = lib.mkOption {
+        type = lib.types.externalPath;
+        description = "Path to a file containing the secret value.";
+      };
+
+      quote = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether the secret file contains a JSON string (`true`, the default)
+          or a JSON value to be parsed (`false`).
+        '';
+      };
+    };
+  };
+
+  secretsReplacement = utils.genJqSecretsReplacement {
+    loadCredential = true;
+  } cfg.settings "/run/openlist/new";
+in
+{
+  options = {
+    services.openlist = {
+      enable = lib.mkEnableOption "OpenList, a file list program";
+
+      stateDir = lib.mkOption {
+        type = lib.types.externalPath;
+        default = "/var/lib/openlist";
+        description = ''
+          OpenList stores data and config file in this directory. Corresponds to
+          the `--data` CLI argument. The path must be absolute and outside the
+          Nix store.
+        '';
+      };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "openlist";
+        description = "OpenList user name. The default `openlist` user is created if it does not exist.";
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "openlist";
+        description = "OpenList group name. The default `openlist` group is created if it does not exist.";
+      };
+
+      mutableConfig = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = "Allow OpenList to persist settings in the config file.";
+      };
+
+      extraFlags = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+        example = [
+          "--dev"
+          "--no-prefix"
+        ];
+        description = "Extra flags passed to the `OpenList server` command. Use this to pass CLI arguments such as `--debug`, `--dev`, `--no-prefix`, or `--force-bin-dir`.";
+      };
+
+      package = lib.mkPackageOption pkgs "openlist" { };
+
+      extraPackages = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
+        default = [ ];
+        example = lib.literalExpression "[ pkgs.ffmpeg-headless ]";
+        description = "Additional packages to add to the service's `PATH` environment variable. For video thumbnail support, add `pkgs.ffmpeg-headless`.";
+      };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          freeformType = settingsFormat.type;
+          options = {
+            force = lib.mkOption {
+              type = lib.types.bool;
+              default = true;
+              description = ''
+                OpenList reads configuration from environment variables unless
+                this is true. The module defaults to true so that the generated
+                configuration file is authoritative.
+              '';
+            };
+
+            jwt_secret = lib.mkOption {
+              type = lib.types.nullOr secretType;
+              default = null;
+              example = {
+                _secret = "/run/secrets/openlist-jwt";
+              };
+              description = ''
+                The secret used to sign the JWT token. Use a random string.
+                Set this to an attribute set containing `_secret` to read the
+                value from a file.
+
+                This setting is optional. However, if `mutableConfig` is set to false and
+                this option is not configured, OpenList will generate a different
+                `jwt_secret` each time it restarts. This may affect the functionality
+                of the `sign` feature as well as session persistence.
+              '';
+            };
+
+            temp_dir = lib.mkOption {
+              type = lib.types.str;
+              default = "/tmp";
+              description = ''
+                Directory for temporary files. The default `/tmp` is private to
+                the service because the module enables `PrivateTmp`. If you
+                change it, make sure the service can write to the directory.
+              '';
+            };
+
+            database = {
+              password = lib.mkOption {
+                type = lib.types.nullOr secretType;
+                default = null;
+                example = {
+                  _secret = "/run/secrets/openlist-db-password";
+                };
+                description = "Database password. Only used when `database.type` is `mysql` or `postgres`. Set to an attribute set containing `_secret` to reference a secret file.";
+              };
+
+              db_file = lib.mkOption {
+                type = lib.types.str;
+                default = "${cfg.stateDir}/data.db";
+                defaultText = lib.literalExpression ''"''${config.services.openlist.stateDir}/data.db"'';
+                description = "Database location. Only used when `database.type` is `sqlite3`.";
+              };
+
+              dsn = lib.mkOption {
+                type = lib.types.nullOr (lib.types.either lib.types.str secretType);
+                default = null;
+                example = {
+                  _secret = "/run/secrets/openlist-db-dsn";
+                };
+                description = ''
+                  Custom DSN connection string. If set, overrides all other database
+                  connection options (`host`, `port`, `user`, `password`, `name`,
+                  `ssl_mode`). Useful for advanced connection parameters not exposed
+                  as individual options. Set this to an attribute set containing
+                  `_secret` to read the DSN from a file.
+
+                  Example (MySQL):
+                    `root:password@unix(/run/mysqld/mysqld.sock)/testdb?charset=utf8mb4&parseTime=True&loc=Local`
+
+                  Example (PostgreSQL):
+                    `user=username password=password host=/run/postgresql dbname=dbname port=5432 sslmode=disable`
+
+                  For more details, see <https://gorm.io/docs/connecting_to_the_database.html>.
+                '';
+              };
+            };
+
+            scheme = {
+              address = lib.mkOption {
+                type = lib.types.str;
+                default = "[::1]";
+                description = "The http/https address to listen on.";
+              };
+              http_port = lib.mkOption {
+                type = lib.types.nullOr lib.types.port;
+                default = 5244;
+                apply = v: if v != null then v else -1;
+                description = "The http port to listen on, default `5244`, set it to `null` to disable http.";
+              };
+              https_port = lib.mkOption {
+                type = lib.types.nullOr lib.types.port;
+                default = null;
+                apply = v: if v != null then v else -1;
+                description = "The https port to listen on, default `null`, set it to non `null` to enable https.";
+              };
+              cert_file = lib.mkOption {
+                type = lib.types.nullOr lib.types.path;
+                default = null;
+                example = "/var/lib/acme/example.org/fullchain.pem";
+                description = "Path to the TLS certificate file, loaded into the service via systemd `LoadCredential`.";
+              };
+              key_file = lib.mkOption {
+                type = lib.types.nullOr lib.types.externalPath;
+                default = null;
+                example = "/var/lib/acme/example.org/key.pem";
+                description = "Path to the TLS private key file, loaded into the service via systemd `LoadCredential`.";
+              };
+            };
+          };
+        };
+        default = { };
+        apply = lib.filterAttrsRecursive (_: v: v != null);
+        description = ''
+          The OpenList configuration, see <https://doc.oplist.org/configuration/configuration>
+          for possible options.
+
+          Options containing secret data can be set to an attribute set with
+          `_secret` pointing to a file that contains the value. Set
+          `quote = false` when the file contains a JSON value instead of a JSON
+          string.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users = {
+      users.openlist = lib.mkIf (cfg.user == "openlist") {
+        description = "OpenList user";
+        isSystemUser = true;
+        group = cfg.group;
+      };
+      groups.openlist = lib.mkIf (cfg.group == "openlist") { };
+    };
+
+    systemd.tmpfiles.settings."10-openlist" = lib.mkIf (cfg.stateDir != "/var/lib/openlist") {
+      "${cfg.stateDir}" = {
+        d = {
+          mode = "0700";
+          user = cfg.user;
+          group = cfg.group;
+        };
+      };
+    };
+
+    systemd.services.openlist = {
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      preStart = ''
+        ${secretsReplacement.script}
+      ''
+      + lib.optionalString cfg.mutableConfig ''
+        if [ -e "${cfg.stateDir}/config.json" ]; then
+          cp "${cfg.stateDir}/config.json" /run/openlist/old
+          ${lib.getExe pkgs.jq} -s '.[0] * .[1]' /run/openlist/old /run/openlist/new > /run/openlist/result
+          mv /run/openlist/result /run/openlist/new
+          rm -f /run/openlist/old
+        fi
+      ''
+      + lib.optionalString (certFile != null) ''
+        ${lib.getExe pkgs.jq} --arg cert "''${CREDENTIALS_DIRECTORY}/tls-cert" \
+          '.scheme.cert_file = $cert' /run/openlist/new > /run/openlist/tls-cert.json
+        mv /run/openlist/tls-cert.json /run/openlist/new
+      ''
+      + lib.optionalString (keyFile != null) ''
+        ${lib.getExe pkgs.jq} --arg key "''${CREDENTIALS_DIRECTORY}/tls-key" \
+          '.scheme.key_file = $key' /run/openlist/new > /run/openlist/tls-key.json
+        mv /run/openlist/tls-key.json /run/openlist/new
+      ''
+      + ''
+        mv /run/openlist/new "${cfg.stateDir}/config.json"
+      '';
+
+      serviceConfig =
+        let
+          isDefaultStateDir = cfg.stateDir == "/var/lib/openlist";
+          needPerm =
+            (cfg.settings.scheme.http_port > 0 && cfg.settings.scheme.http_port < 1024)
+            || (cfg.settings.scheme.https_port > 0 && cfg.settings.scheme.https_port < 1024);
+        in
+        {
+          User = cfg.user;
+          Group = cfg.group;
+          Type = "simple";
+
+          ExecStart = utils.escapeSystemdExecArgs (
+            [
+              (lib.getExe cfg.package)
+              "server"
+              "--log-std"
+              "--data"
+              cfg.stateDir
+            ]
+            ++ cfg.extraFlags
+          );
+
+          Restart = "on-failure";
+          RestartSec = "10s";
+
+          StateDirectory = lib.optional isDefaultStateDir "openlist";
+          StateDirectoryMode = lib.mkIf isDefaultStateDir "0700";
+          RuntimeDirectory = [ "openlist" ];
+          RuntimeDirectoryMode = "0700";
+          WorkingDirectory = cfg.stateDir;
+
+          LoadCredential =
+            lib.optional (certFile != null) "tls-cert:${certFile}"
+            ++ lib.optional (keyFile != null) "tls-key:${keyFile}"
+            ++ secretsReplacement.credentials;
+
+          ProtectSystem = "strict";
+          ProtectHome = true;
+          PrivateTmp = true;
+          PrivateUsers = !needPerm;
+          NoNewPrivileges = true;
+          ReadWritePaths = lib.mkIf (!isDefaultStateDir) [ cfg.stateDir ];
+          RestrictSUIDSGID = true;
+          RemoveIPC = true;
+          PrivateDevices = true;
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectHostname = true;
+          ProtectProc = "invisible";
+          LockPersonality = true;
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          SystemCallArchitectures = "native";
+          MemoryDenyWriteExecute = true;
+          UMask = "0077";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+            "~@resources"
+          ];
+          AmbientCapabilities = lib.optional needPerm "CAP_NET_BIND_SERVICE";
+          CapabilityBoundingSet = if needPerm then [ "CAP_NET_BIND_SERVICE" ] else [ "" ];
+        };
+
+      path = cfg.extraPackages;
+    };
+  };
+
+  meta = {
+    doc = ./openlist.md;
+    maintainers = with lib.maintainers; [ knightfemale ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 20e00e396f2c..d0160233a232 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1407,6 +1407,7 @@ in
     _module.args.name = "opencloud-production";
   };
   openldap = runTest ./openldap.nix;
+  openlist = runTest ./openlist.nix;
   openresty = import ./openresty.nix { inherit lib runTest; };
   openresty-lua = runTest ./openresty-lua.nix;
   opensearch = discoverTests (import ./opensearch.nix);
diff --git a/nixos/tests/openlist.nix b/nixos/tests/openlist.nix
new file mode 100644
index 000000000000..b1b7d094c137
--- /dev/null
+++ b/nixos/tests/openlist.nix
@@ -0,0 +1,156 @@
+{
+  lib,
+  ...
+}:
+
+let
+  certs = import ./common/acme/server/snakeoil-certs.nix;
+  domain = certs.domain;
+  tlsCert = certs.${domain}.cert;
+  tlsKey = certs.${domain}.key;
+in
+{
+  name = "openlist";
+
+  meta.maintainers = with lib.maintainers; [ knightfemale ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      security.pki.certificateFiles = [ certs.ca.cert ];
+      environment.systemPackages = with pkgs; [
+        curl
+        openlist
+        sudo
+      ];
+      networking.hosts = {
+        "::1" = [ domain ];
+      };
+      systemd.tmpfiles.rules = [
+        "d /run/openlist-test-tls 0700 root root -"
+        "C /run/openlist-test-tls/cert.pem 0644 root root - ${tlsCert}"
+        "C /run/openlist-test-tls/key.pem 0600 root root - ${tlsKey}"
+        "d /run/openlist-test-secrets 0700 root root -"
+        "f+ /run/openlist-test-secrets/jwt 0400 root root - test-jwt-secret"
+      ];
+      services.openlist = {
+        enable = true;
+        mutableConfig = true;
+        settings = {
+          jwt_secret._secret = "/run/openlist-test-secrets/jwt";
+          scheme = {
+            # Test CAP_NET_BIND_SERVICE
+            https_port = 443;
+            http_port = 5244;
+            cert_file = "/run/openlist-test-tls/cert.pem";
+            key_file = "/run/openlist-test-tls/key.pem";
+          };
+        };
+      };
+    };
+
+  testScript = ''
+    import json
+
+    machine.wait_for_unit("openlist.service")
+    machine.wait_for_open_port(5244)
+    machine.wait_for_open_port(443)
+
+    with subtest("Initial setup wizard"):
+        result = json.loads(machine.succeed(
+            "curl --fail --max-time 10 https://${domain}/api/public/init_status"
+        ))
+        assert result["data"]["initialized"] is False
+
+        machine.succeed("""
+          curl --fail --max-time 10 -X POST --json \
+            '{"username": "admin", "password": "initial-password"}' \
+            https://${domain}/api/public/init/setup
+        """)
+
+        result = json.loads(machine.succeed(
+            "curl --fail --max-time 10 https://${domain}/api/public/init_status"
+        ))
+        assert result["data"]["initialized"] is True
+
+    with subtest("Set admin password"):
+        machine.succeed("sudo -u openlist OpenList admin set changed-password --data /var/lib/openlist")
+
+    # Test mutableConfig: runtime values are preserved where the
+    # declarative configuration does not override them.
+    with subtest("mutableConfig"):
+        machine.succeed("systemctl stop openlist")
+        machine.succeed("""
+            echo '{"site_url": "https://runtime.example", "custom_runtime_key": "preserved"}' > /var/lib/openlist/config.json
+        """)
+        machine.succeed("systemctl start openlist")
+        machine.wait_for_unit("openlist.service")
+        result = json.loads(machine.succeed("cat /var/lib/openlist/config.json"))
+        # Removed boilerplate option and undeclared runtime key survive the merge
+        assert result['site_url'] == "https://runtime.example"
+        assert result['custom_runtime_key'] == "preserved"
+        # Declarative values take precedence
+        assert result['scheme']['https_port'] == 443
+        # Secrets are loaded from systemd credentials
+        assert result['jwt_secret'] == "test-jwt-secret"
+        machine.wait_for_open_port(5244)
+        machine.wait_for_open_port(443)
+
+    with subtest("Ping"):
+        assert "pong" in machine.succeed("curl --fail --max-time 10 http://${domain}:5244/ping")
+        assert "pong" in machine.succeed("curl --fail --max-time 10 https://${domain}/ping")
+
+    with subtest("Get token"):
+        result = json.loads(machine.succeed("""
+            curl --fail --max-time 10 -X POST --json '{ "username": "admin", "password": "changed-password"}' \
+            https://${domain}/api/auth/login
+        """))
+        token = result['data']['token']
+
+    with subtest("Add local storage"):
+        machine.succeed("sudo -u openlist mkdir -p /var/lib/openlist/storage1")
+        result = machine.succeed("""
+          curl --fail --max-time 10 -X POST --header 'Authorization: %s' \
+              --json '{
+                "mount_path": "/storage1",
+                "order": 0,
+                "remark": "",
+                "cache_expiration": 30,
+                "web_proxy": false,
+                "webdav_policy": "native_proxy",
+                "down_proxy_url": "",
+                "extract_folder": "front",
+                "enable_sign": false,
+                "driver": "Local",
+                "order_by": "name",
+                "order_direction": "asc",
+                "addition": "{\\"root_folder_path\\":\\"/var/lib/openlist/storage1\\",\\"thumbnail\\":false,\\"thumb_cache_folder\\":\\"\\",\\"show_hidden\\":true,\\"mkdir_perm\\":\\"777\\"}"
+              }' 'https://${domain}/api/admin/storage/create'
+        """ % token)
+
+    with subtest("Upload and Download"):
+        machine.succeed(f"""
+          echo HelloWorld > /tmp/hello
+          curl --fail --max-time 10 -X PUT --form 'file=@/tmp/hello' \
+            --header 'Authorization: {token}' \
+            --header 'File-Path: %2Fstorage1%2Fhello' \
+            --header 'As-Task: false' \
+            'https://${domain}/api/fs/form'
+        """)
+        result = json.loads(machine.succeed("""
+          curl --fail --max-time 10 -X POST --header 'Authorization: %s' \
+            --json '{
+                "path": "/storage1/hello",
+                "password": "",
+                "page": 1,
+                "per_page": 0,
+                "refresh": false
+              }' 'https://${domain}/api/fs/get'
+        """ % token))
+        sign = result['data']['sign']
+        assert "HelloWorld" in machine.succeed("curl --fail --max-time 10 'https://${domain}/d/storage1/hello?sign=%s'" % sign)
+
+        # Verify local file
+        assert "HelloWorld" in machine.succeed("cat /var/lib/openlist/storage1/hello")
+  '';
+}
diff --git a/pkgs/by-name/op/openlist/package.nix b/pkgs/by-name/op/openlist/package.nix
index 0f1d555f0889..566da7a8399a 100644
--- a/pkgs/by-name/op/openlist/package.nix
+++ b/pkgs/by-name/op/openlist/package.nix
@@ -7,6 +7,7 @@
   iana-etc,
   installShellFiles,
   libredirect,
+  nixosTests,
   versionCheckHook,
 }:
 
@@ -96,7 +97,12 @@ buildGoModule (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
 
-  passthru.updateScript = lib.getExe (callPackage ./update.nix { });
+  passthru = {
+    tests = {
+      inherit (nixosTests) openlist;
+    };
+    updateScript = lib.getExe (callPackage ./update.nix { });
+  };
 
   meta = {
     description = "AList Fork to Anti Trust Crisis";
