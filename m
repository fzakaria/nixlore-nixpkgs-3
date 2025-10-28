From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/authentik: init module
Date: Tue, 28 Oct 2025 16:37:06 +0000
Message-ID: <456491.patch.18b61d8e8ece@nixpkgs.nixlore.dev>
In-Reply-To: <456491@nixpkgs.nixlore.dev>
References: <456491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456491/commits/18b61d8e8ece5c51e6e8310d568f591a16819565
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/security/authentik.nix | 351 ++++++++++++++++++
 3 files changed, 354 insertions(+)
 create mode 100644 nixos/modules/services/security/authentik.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d4db3c192897..ff75cbcb9784 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -125,6 +125,8 @@
 
 - [OnlyOffice](https://www.onlyoffice.com), a free and open-source office suite. Available as [programs.onlyoffice](#opt-programs.onlyoffice.enable).
 
+- [authentik](https://goauthentik.io), an open-source Identity Provider (IdP) for modern SSO. Available as [services.authentik](#opt-services.authentik.enable).
+
 - [mail-tlsa-check-exporter](https://github.com/ietf-tools/mail-tlsa-check-exporter), validates SMTP / IMAP server certificates against a TLSA record as a Prometheus exporter. Available as [services.prometheus.exporters.mail-tlsa-check](#opt-services.prometheus.exporters.mail-tlsa-check.enable).
 
 - [snowflake-prometheus-exporter](https://github.com/grafana/snowflake-prometheus-exporter), a Prometheus exporter for Snowflake metrics. Available as [services.prometheus.exporters.snowflake](#opt-services.prometheus.exporters.snowflake.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 27a7e6fa98b7..f759a32a6477 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1588,6 +1588,7 @@
   ./services/search/typesense.nix
   ./services/security/aesmd.nix
   ./services/security/authelia.nix
+  ./services/security/authentik.nix
   ./services/security/bitwarden-directory-connector-cli.nix
   ./services/security/canaille.nix
   ./services/security/certmgr.nix
diff --git a/nixos/modules/services/security/authentik.nix b/nixos/modules/services/security/authentik.nix
new file mode 100644
index 000000000000..affcb2bb9915
--- /dev/null
+++ b/nixos/modules/services/security/authentik.nix
@@ -0,0 +1,351 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+let
+  cfg = config.services.authentik;
+
+  after = [ "network-online.target" ] ++ lib.optional cfg.database.createLocally "postgresql.service";
+
+  inherit (lib)
+    mkEnableOption
+    mkPackageOption
+    mkOption
+    types
+    mkIf
+    ;
+
+  secretsFor =
+    path: secretFiles:
+    secretFiles // (lib.attrsets.attrByPath path { secretFiles = { }; } cfg).secretFiles;
+
+  credentialsEnv =
+    path: secretFiles: lib.mapAttrs (name: file: "file:%d/${name}") (secretsFor path secretFiles);
+
+  credentials =
+    path: secretFiles: lib.mapAttrsToList (name: file: "${name}:${file}") (secretsFor path secretFiles);
+
+  commonServiceConfig = {
+    Type = "simple";
+    Restart = "always";
+    RestartSec = 3;
+    NoNewPrivileges = true;
+    PrivateTmp = true;
+    ProtectHome = true;
+    ProtectSystem = "full";
+    ProtectKernelTunables = true;
+    ProtectKernelModules = true;
+    ProtectControlGroups = true;
+    SystemCallFilter = "~@cpu-emulation @keyring @module @obsolete @raw-io @reboot @swap @sync";
+    ConfigurationDirectory = "authentik";
+  };
+
+  secret = types.nullOr (
+    types.str
+    // {
+      # We don't want users to be able to pass a path literal here but
+      # it should look like a path.
+      check = it: lib.isString it && lib.types.path.check it;
+    }
+  );
+
+  mkEnvOptions = name: global: {
+    environment = mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      example = {
+        AUTHENTIK_LISTEN__METRICS = "localhost:9300";
+      };
+      description = ''
+        Extra configuration environment variables for the authentik ${name}.${lib.optionalString global " These overwrite the global environment variables."}
+        Refer to the [documentation](https://docs.goauthentik.io/install-config/configuration) for options.
+      '';
+    };
+
+    secretFiles = mkOption {
+      type = types.attrsOf secret;
+      example = {
+        AUTHENTIK_POSTGRESQL__PASSWORD = "/run/secrets/authentik_postgress_passwd";
+      };
+      default = { };
+      description = ''
+        Attribute set containing paths to files to add to the environment of the authentik ${name}.${lib.optionalString global " These overwrite the global secret files."}
+        The files are not added to the nix store, so they can be used to pass secrets.
+        Refer to the [documentation](https://docs.goauthentik.io/install-config/configuration/) for options.
+      '';
+    };
+  };
+
+  mkOutpost =
+    name:
+    {
+      enable = mkEnableOption "the authentik ${name} outpost";
+      package = mkPackageOption pkgs "authentik.outposts.${name}" {
+        default = [
+          "authentik"
+          "outposts"
+          name
+        ];
+      };
+      environmentFile = mkOption {
+        type = secret;
+        example = "/run/secrets/authentik_${name}";
+        default = null;
+        description = ''
+          Path of a file with extra environment variables to be loaded from disk.
+          This file is not added to the nix store, so it can be used to pass secrets to authentik ${name} outpost.
+          Refer to the [documentation](https://docs.goauthentik.io/install-config/configuration/) for options.
+        '';
+      };
+    }
+    // mkEnvOptions "${name} outpost" false;
+
+  mkOutpostConfig =
+    name:
+    mkIf cfg.outposts.${name}.enable {
+      description = "authentik ${name} outpost";
+      after = [ "network-online.target" ];
+      requires = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = cfg.outposts.${name}.environment // (credentialsEnv [ "outposts" name ] { });
+      serviceConfig = commonServiceConfig // {
+        ExecStart = lib.getExe cfg.outposts.${name}.package;
+        EnvironmentFile = cfg.outposts.${name}.environmentFile;
+        LoadCredential = credentials [ "outposts" name ] { };
+        DynamicUser = true;
+      };
+    };
+in
+{
+  options.services.authentik = {
+    enable = mkEnableOption "authentik, the open-source Identity Provider that emphasizes flexibility and versatility";
+    package = mkPackageOption pkgs "authentik" {
+      default = [ "authentik" ];
+    };
+
+    user = mkOption {
+      type = types.str;
+      default = "authentik";
+      description = "The user authentik should run as";
+    };
+    group = mkOption {
+      type = types.str;
+      default = "authentik";
+      description = "The group authentik should run as.";
+    };
+
+    database = {
+      createLocally = mkEnableOption "a local PostgreSQL instance for authentik." // {
+        default = true;
+      };
+      host = mkOption {
+        type = types.str;
+        default = "/run/postgresql";
+        example = "localhost";
+        description = "Hostname or IP address of your PostgreSQL server";
+      };
+      port = mkOption {
+        type = types.port;
+        default = 5432;
+        description = "Port on which PostgreSQL is listening";
+      };
+      user = mkOption {
+        type = types.str;
+        default = "authentik";
+        description = "Username that authentik will use to authenticate with PostgreSQL";
+      };
+      name = mkOption {
+        type = types.str;
+        default = "authentik";
+        description = "The name of the database for authentik to use";
+      };
+    };
+
+    environment = mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      example = {
+        AUTHENTIK_LOG_LEVEL = "warning";
+      };
+      description = ''
+        Extra configuration environment variables. Refer to the [documentation](https://docs.goauthentik.io/install-config/configuration) for options. These variables are shared between the authentik worker and server.
+      '';
+    };
+
+    server = {
+      host = mkOption {
+        type = types.str;
+        default = "127.0.0.1"; # Authentik errors on `localhost`
+        description = "Host on which the authentik server will listen";
+      };
+      port = mkOption {
+        type = types.port;
+        default = 9000;
+        description = "Port on which the authentik server will listen";
+      };
+      metricsPort = mkOption {
+        type = types.port;
+        default = 9300;
+        description = "The port on which the authentik server exposes prometheus metrics";
+      };
+    }
+    // mkEnvOptions "server" true;
+
+    worker = {
+      host = mkOption {
+        type = types.str;
+        default = "127.0.0.1"; # Authentik errors on `localhost`
+        description = "Host on which the authentik worker will listen";
+      };
+      port = mkOption {
+        type = types.port;
+        default = 9001;
+        description = "Port on which the authentik worker will listen";
+      };
+      metricsPort = mkOption {
+        type = types.port;
+        default = 9301;
+        description = "The port on which the authentik worker exposes prometheus metrics";
+      };
+    }
+    // mkEnvOptions "worker" true;
+
+    environmentFile = mkOption {
+      type = secret;
+      example = "/run/secrets/authentik";
+      default = null;
+      description = ''
+        Path of a file with extra environment variables to be loaded from disk. They are shared between the authentik server and worker.
+        This file is not added to the nix store, so it can be used to pass secrets to authentik.
+        Refer to the [documentation](https://docs.goauthentik.io/install-config/configuration/) for options.
+        Authentik needs at least a secret key. To set a database password use AUTHENTIK_POSTGRESQL__PASSWORD:
+        ```
+        AUTHENTIK_SECRET_KEY=<secret>
+        AUTHENTIK_POSTGRESQL__PASSWORD=<pass>
+        ```
+      '';
+    };
+
+    secretFiles = mkOption {
+      type = types.attrsOf secret;
+      example = {
+        AUTHENTIK_SECRET_KEY = "/run/secrets/authentik_secret_key";
+        AUTHENTIK_POSTGRESQL__PASSWORD = "/run/secrets/authentik_postgress_passwd";
+      };
+      default = { };
+      description = ''
+        Attribute set containing paths to files to add to the environment of authentik. They are shared between the authentik server and worker.
+        The files are not added to the nix store, so they can be used to pass secrets to authentik.
+        Refer to the [documentation](https://docs.goauthentik.io/install-config/configuration/) for options.
+        Authentik needs at least a secret key. To set a database password use AUTHENTIK_POSTGRESQL__PASSWORD.
+      '';
+    };
+
+    outposts = {
+      ldap = mkOutpost "ldap";
+      radius = mkOutpost "radius";
+      proxy = mkOutpost "proxy";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+
+        assertion = cfg.database.createLocally -> cfg.database.name == cfg.database.user;
+        message = "The postgres module requires the database name and the database user name to be the same.";
+      }
+      {
+        assertion = cfg.environmentFile == null -> cfg.secretFiles ? "AUTHENTIK_SECRET_KEY";
+        message = ''
+          Authentik needs at least a secret key to run.
+          Use either the environmentFile or secretFiles.AUTHENTIK_SECRET_KEY to provide one.
+        '';
+      }
+    ];
+
+    services.authentik.environment = {
+      AUTHENTIK_POSTGRESQL__HOST = cfg.database.host;
+      AUTHENTIK_POSTGRESQL__PORT = toString cfg.database.port;
+      AUTHENTIK_POSTGRESQL__USER = cfg.database.user;
+      AUTHENTIK_POSTGRESQL__NAME = cfg.database.name;
+      AUTHENTIK_OUTPOSTS__DISCOVER = "false";
+    };
+
+    services.authentik.server.environment = {
+      AUTHENTIK_LISTEN__HTTP = "${cfg.server.host}:${toString cfg.server.port}";
+      AUTHENTIK_LISTEN__METRICS = "${cfg.server.host}:${toString cfg.server.metricsPort}";
+    };
+
+    services.authentik.worker.environment = {
+      AUTHENTIK_LISTEN__HTTP = "${cfg.worker.host}:${toString cfg.worker.port}";
+      AUTHENTIK_LISTEN__METRICS = "${cfg.worker.host}:${toString cfg.worker.metricsPort}";
+    };
+
+    systemd.services.authentik-server = {
+      description = "authentik server";
+      requires = after;
+      inherit after;
+      wantedBy = [ "multi-user.target" ];
+      environment =
+        cfg.environment // cfg.server.environment // (credentialsEnv [ "server" ] cfg.secretFiles);
+      serviceConfig = commonServiceConfig // {
+        ExecStart = "${lib.getExe cfg.package} server";
+        EnvironmentFile = cfg.environmentFile;
+        LoadCredential = credentials [ "server" ] cfg.secretFiles;
+        User = cfg.user;
+        Group = cfg.group;
+        RuntimeDirectory = "authentik";
+      };
+    };
+
+    systemd.services.authentik-worker = {
+      description = "authentik worker";
+      requires = after;
+      inherit after;
+      wantedBy = [ "multi-user.target" ];
+      environment =
+        cfg.environment // cfg.worker.environment // (credentialsEnv [ "worker" ] cfg.secretFiles);
+      serviceConfig = commonServiceConfig // {
+        ExecStart = "${lib.getExe cfg.package} worker";
+        EnvironmentFile = cfg.environmentFile;
+        LoadCredential = credentials [ "server" ] cfg.secretFiles;
+        User = cfg.user;
+        Group = cfg.group;
+        RuntimeDirectory = "authentik";
+      };
+    };
+
+    systemd.services.authentik-ldap-outpost = mkOutpostConfig "ldap";
+    systemd.services.authentik-proxy-outpost = mkOutpostConfig "proxy";
+    systemd.services.authentik-radius-outpost = mkOutpostConfig "radius";
+
+    services.postgresql = mkIf cfg.database.createLocally {
+      enable = true;
+      ensureDatabases = [ cfg.database.name ];
+      ensureUsers = [
+        {
+          name = cfg.database.user;
+          ensureDBOwnership = true;
+          ensureClauses.login = true;
+        }
+      ];
+    };
+
+    users.users = mkIf (cfg.user == "authentik") {
+      authentik = {
+        name = "authentik";
+        group = cfg.group;
+        isSystemUser = true;
+      };
+    };
+    users.groups = mkIf (cfg.group == "authentik") { authentik = { }; };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    jvanbruegge
+  ];
+}
