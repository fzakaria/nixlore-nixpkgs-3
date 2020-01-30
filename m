From: =?utf-8?q?Milan_P=C3=A4ssler?= <me@pbb.lc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/29] nixos/mastodon: init
Date: Thu, 30 Jan 2020 05:17:21 +0000
Message-ID: <78810.patch.5cbe9dd5a358@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/5cbe9dd5a3585974e3c9bda9e0c19d0ec91257ca
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/mastodon: add webserver test
nixos/mastodon: add package tests
Tests and fixes contributed by @happy-river, thanks!
---
 nixos/modules/module-list.nix                |   1 +
 nixos/modules/services/web-apps/mastodon.nix | 475 +++++++++++++++++++
 nixos/tests/all-tests.nix                    |   2 +
 nixos/tests/mastodon/package-tests.nix       |  75 +++
 nixos/tests/mastodon/webserver.nix           |  38 ++
 5 files changed, 591 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/mastodon.nix
 create mode 100644 nixos/tests/mastodon/package-tests.nix
 create mode 100644 nixos/tests/mastodon/webserver.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0d7d86690d61..b76bdc2ea2c5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -859,6 +859,7 @@
   ./services/web-apps/jirafeau.nix
   ./services/web-apps/jitsi-meet.nix
   ./services/web-apps/limesurvey.nix
+  ./services/web-apps/mastodon.nix
   ./services/web-apps/mattermost.nix
   ./services/web-apps/mediawiki.nix
   ./services/web-apps/miniflux.nix
diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
new file mode 100644
index 000000000000..50271bb554a0
--- /dev/null
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -0,0 +1,475 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.mastodon;
+  # We only want to create a database if we're actually going to connect to it.
+  databaseActuallyCreateLocally = cfg.database.createLocally && cfg.database.host == "/run/postgresql";
+
+  env = {
+    RAILS_ENV = "production";
+    NODE_ENV = "production";
+
+    DB_USER = cfg.database.user;
+    SMTP_LOGIN  = cfg.smtp.user;
+
+    REDIS_HOST = cfg.redis.host;
+    REDIS_PORT = toString(cfg.redis.port);
+    DB_HOST = cfg.database.host;
+    DB_PORT = toString(cfg.database.port);
+    DB_NAME = cfg.database.name;
+    LOCAL_DOMAIN = cfg.localDomain;
+    SMTP_SERVER = cfg.smtp.host;
+    SMTP_PORT = toString(cfg.smtp.port);
+    SMTP_FROM_ADDRESS = cfg.smtp.fromAddress;
+    PAPERCLIP_ROOT_PATH = "/var/lib/mastodon/public-system";
+    PAPERCLIP_ROOT_URL = "/system";
+    ES_ENABLED = if (cfg.elasticsearch.host != null) then "true" else "false";
+    ES_HOST = cfg.elasticsearch.host;
+    ES_PORT = toString(cfg.elasticsearch.port);
+  } // cfg.extraConfig;
+
+in {
+
+  options = {
+    services.mastodon = {
+      enable = lib.mkEnableOption "Mastodon federated social network";
+
+      configureNginx = lib.mkOption {
+        description = ''
+          Configure nginx as reverse proxy for mastodon
+          Note that this makes some assumptions on your setup, and sets settings that will
+          affect other virtualHosts running on your nginx instance, if any. 
+          Alternatively you can configure a reverse-proxy of your choice to serve these paths:
+
+          / -> $(nix-instantiate --eval '&lt;nixpkgs&gt;' -A mastodon.outPath)/public
+          / -> 127.0.0.1:{{ webPort }} (if there was no file in the directory above)
+          /system/ -> /var/lib/mastodon/public-system/
+          /api/v1/streaming/ -> 127.0.0.1:{{ streamingPort }}
+
+          Make sure that websockets are forwarded properly. You might want to set up caching
+          of some requests, take a look at mastodon's provided nginx configuration at
+          https://github.com/tootsuite/mastodon/blob/master/dist/nginx.conf
+        '';
+        type = lib.types.bool;
+        default = false;
+      };
+
+      user = lib.mkOption {
+        description = ''
+          User under which mastodon runs
+          If it is set to "mastodon", a user will be created.
+        '';
+        type = lib.types.str;
+        default = "mastodon";
+      };
+
+      group = lib.mkOption {
+        description = ''
+          Group under which mastodon runs
+          If it is set to "mastodon", a group will be created.
+        '';
+        type = lib.types.str;
+        default = "mastodon";
+      };
+
+      streamingPort = lib.mkOption {
+        description = "TCP port used by the mastodon-streaming service";
+        type = lib.types.port;
+        default = 55000;
+      };
+
+      webPort = lib.mkOption {
+        description = "TCP port used by the mastodon-web service";
+        type = lib.types.port;
+        default = 55001;
+      };
+
+      sidekiqPort = lib.mkOption {
+        description = "TCP port used by the mastodon-sidekiq service";
+        type = lib.types.port;
+        default = 55002;
+      };
+
+      vapidPublicKeyFile = lib.mkOption {
+        description = ''
+          Path to file containing the public key used for Web Push Voluntary Application Server Identification
+          A keypair can be generated by running
+          cd ${pkgs.mastodon}; bin/rake webpush:generate_keys
+        '';
+        default = "/var/lib/mastodon/secrets/vapid-public-key";
+        type = lib.types.str;
+      };
+
+      localDomain = lib.mkOption {
+        description = "The domain serving your Mastodon instance";
+        default = "social.example.org";
+        type = lib.types.str;
+      };
+
+      secretKeyBaseFile = lib.mkOption {
+        description = ''
+          Path to file containing the secret key base
+
+          Can be generated by running
+          cd $(nix-instantiate --eval '&lt;nixpkgs&gt;' -A mastodon.outPath); bin/rake secret
+        '';
+        default = "/var/lib/mastodon/secrets/secret-key-base";
+        type = lib.types.str;
+      };
+
+      otpSecretFile = lib.mkOption {
+        description = ''
+          Path to file containing the OTP secret
+
+          Can be generated by running
+          cd $(nix-instantiate --eval '&lt;nixpkgs&gt;' -A mastodon.outPath); bin/rake secret
+        '';
+        default = "/var/lib/mastodon/secrets/otp-secret";
+        type = lib.types.str;
+      };
+
+      vapidPrivateKeyFile = lib.mkOption {
+        description = ''
+          Path to file containing the private key used for Web Push Voluntary Application Server Identification
+          A keypair can be generated by running
+          cd ${pkgs.mastodon}; bin/rake webpush:generate_keys
+        '';
+        default = "/var/lib/mastodon/secrets/vapid-private-key";
+        type = lib.types.str;
+      };
+
+      redis = {
+        createLocally = lib.mkOption {
+          description = "Configure local Redis server for Mastodon";
+          type = lib.types.bool;
+          default = true;
+        };
+
+        host = lib.mkOption {
+          description = "Redis host";
+          type = lib.types.str;
+          default = "127.0.0.1";
+        };
+
+        port = lib.mkOption {
+          description = "Redis port";
+          type = lib.types.port;
+          default = 6379;
+        };
+      };
+
+      database = {
+        createLocally = lib.mkOption {
+          description = "Configure local PostgreSQL database server for Mastodon";
+          type = lib.types.bool;
+          default = true;
+        };
+
+        host = lib.mkOption {
+          type = lib.types.str;
+          default = "/run/postgresql";
+          example = "192.168.23.42";
+          description = "Database host address or unix socket.";
+        };
+
+        port = lib.mkOption {
+          type = lib.types.int;
+          default = 5432;
+          description = "Database host port.";
+        };
+
+        name = lib.mkOption {
+          type = lib.types.str;
+          default = "mastodon";
+          description = "Database name.";
+        };
+
+        user = lib.mkOption {
+          type = lib.types.str;
+          default = "mastodon";
+          description = "Database user.";
+        };
+
+        passwordFile = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = "/var/lib/mastodon/secrets/db-password";
+          example = "/run/keys/mastodon-db-password";
+          description = ''
+            A file containing the password corresponding to
+            <option>database.user</option>.
+          '';
+        };
+      };
+
+      smtp = {
+        createLocally = lib.mkOption {
+          description = "Configure local Postfix SMTP server for Mastodon";
+          type = lib.types.bool;
+          default = true;
+        };
+
+        host = lib.mkOption {
+          description = "SMTP host used when sending Emails to users";
+          type = lib.types.str;
+          default = "127.0.0.1";
+        };
+
+        port = lib.mkOption {
+          description = "SMTP port used when sending Emails to users";
+          type = lib.types.port;
+          default = 25;
+        };
+
+        fromAddress = lib.mkOption {
+          description = ''"From" address used when sending Emails to users'';
+          type = lib.types.str;
+        };
+
+        user = lib.mkOption {
+          description = "SMTP login name";
+          type = lib.types.str;
+        };
+
+        passwordFile = lib.mkOption {
+          description = ''
+            Path to file containing the SMTP password
+          '';
+          default = "/var/lib/mastodon/secrets/smtp-password";
+          example = "/run/keys/mastodon-smtp-password";
+          type = lib.types.str;
+        };
+      };
+
+      elasticsearch = {
+        host = lib.mkOption {
+          description = ''
+            Elasticsearch host
+            If it is not null, Elasticsearch full text search will be enabled
+          '';
+          type = lib.types.nullOr lib.types.str;
+          default = null;
+        };
+
+        port = lib.mkOption {
+          description = "Elasticsearch port";
+          type = lib.types.port;
+          default = 9200;
+        };
+      };
+
+      extraConfig = lib.mkOption {
+        type = lib.types.attrs;
+        default = {};
+        description = ''
+          Extra environment variables to pass to all mastodon services
+        '';
+      };
+
+      automaticMigrations = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Do automatic migrations
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = databaseActuallyCreateLocally -> (cfg.user == cfg.database.user);
+        message = ''For local automatic database provisioning (services.mastodon.database.createLocally == true) with peer authentication (services.mastodon.database.host == "/run/postgresql") to work services.mastodon.user and services.mastodon.database.user must be identical.'';
+      }
+    ];
+
+    systemd.services.mastodon-init-dirs = {
+      script = ''
+        umask 077
+
+        if ! test -f ${cfg.secretKeyBaseFile}; then
+          mkdir -p $(dirname ${cfg.secretKeyBaseFile})
+          bin/rake secret > ${cfg.secretKeyBaseFile}
+        fi
+        if ! test -f ${cfg.otpSecretFile}; then
+          mkdir -p $(dirname ${cfg.otpSecretFile})
+          bin/rake secret > ${cfg.otpSecretFile}
+        fi
+        if ! test -f ${cfg.vapidPrivateKeyFile}; then
+          mkdir -p $(dirname ${cfg.vapidPrivateKeyFile}) $(dirname ${cfg.vapidPublicKeyFile})
+          keypair=$(bin/rake webpush:generate_keys)
+          echo $keypair | grep --only-matching "Private -> [^ ]\+" | sed 's/^Private -> //' > ${cfg.vapidPrivateKeyFile}
+          echo $keypair | grep --only-matching "Public -> [^ ]\+" | sed 's/^Public -> //' > ${cfg.vapidPublicKeyFile}
+        fi
+
+        cat > /var/lib/mastodon/.secrets_env <<EOF
+        SECRET_KEY_BASE=$(cat ${cfg.secretKeyBaseFile})
+        OTP_SECRET=$(cat ${cfg.otpSecretFile})
+        VAPID_PRIVATE_KEY=$(cat ${cfg.vapidPrivateKeyFile})
+        VAPID_PUBLIC_KEY=$(cat ${cfg.vapidPublicKeyFile})
+        DB_PASS=$(cat ${cfg.database.passwordFile})
+        SMTP_PASSWORD=$(cat ${cfg.smtp.passwordFile})
+        EOF
+      '';
+      serviceConfig = {
+        Type = "oneshot";
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = pkgs.mastodon;
+        LogsDirectory = "mastodon";
+        StateDirectory = "mastodon";
+      };
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+    };
+
+    systemd.services.mastodon-init-db = lib.mkIf cfg.automaticMigrations {
+      script = ''
+        if [ `psql mastodon -c \
+                "select count(*) from pg_class c \
+                join pg_namespace s on s.oid = c.relnamespace \
+                where s.nspname not in ('pg_catalog', 'pg_toast', 'information_schema') \
+                and s.nspname not like 'pg_temp%';" | sed -n 3p` -eq 0 ]; then
+          SAFETY_ASSURED=1 rake db:schema:load
+        else
+          rake db:migrate
+        fi
+      '';
+      path = [ pkgs.mastodon pkgs.postgresql ];
+      environment = env;
+      serviceConfig = {
+        Type = "oneshot";
+        User = cfg.user;
+        Group = cfg.group;
+        EnvironmentFile = "/var/lib/mastodon/.secrets_env";
+        PrivateTmp = true;
+        LogsDirectory = "mastodon";
+        StateDirectory = "mastodon";
+        WorkingDirectory = pkgs.mastodon;
+      };
+      after = [ "mastodon-init-dirs.service" "network.target" ] ++ (if databaseActuallyCreateLocally then [ "postgresql.service" ] else []);
+      wantedBy = [ "multi-user.target" ];
+    };
+
+    systemd.services.mastodon-streaming = {
+      after = [ "network.target" ]
+        ++ (if databaseActuallyCreateLocally then [ "postgresql.service" ] else [])
+        ++ (if cfg.automaticMigrations then [ "mastodon-init-db.service" ] else [ "mastodon-init-dirs.service" ]);
+      description = "Mastodon streaming";
+      wantedBy = [ "multi-user.target" ];
+      environment = env // {
+        PORT = toString(cfg.streamingPort);
+      };
+      serviceConfig = {
+        ExecStart = "${pkgs.nodejs-slim}/bin/node streaming";
+        Restart = "always";
+        RestartSec = 20;
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = pkgs.mastodon;
+        EnvironmentFile = "/var/lib/mastodon/.secrets_env";
+        PrivateTmp = true;
+        LogsDirectory = "mastodon";
+        StateDirectory = "mastodon";
+      };
+    };
+
+    systemd.services.mastodon-web = {
+      after = [ "network.target" ]
+        ++ (if databaseActuallyCreateLocally then [ "postgresql.service" ] else [])
+        ++ (if cfg.automaticMigrations then [ "mastodon-init-db.service" ] else [ "mastodon-init-dirs.service" ]);
+      description = "Mastodon web";
+      wantedBy = [ "multi-user.target" ];
+      environment = env // {
+        PORT = toString(cfg.webPort);
+      };
+      serviceConfig = {
+        ExecStart = "${pkgs.mastodon}/bin/puma -C config/puma.rb";
+        Restart = "always";
+        RestartSec = 20;
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = pkgs.mastodon;
+        EnvironmentFile = "/var/lib/mastodon/.secrets_env";
+        PrivateTmp = true;
+        LogsDirectory = "mastodon";
+        StateDirectory = "mastodon";
+      };
+      path = with pkgs; [ file imagemagick ffmpeg ];
+    };
+
+    systemd.services.mastodon-sidekiq = {
+      after = [ "network.target" ]
+        ++ (if databaseActuallyCreateLocally then [ "postgresql.service" ] else [])
+        ++ (if cfg.automaticMigrations then [ "mastodon-init-db.service" ] else [ "mastodon-init-dirs.service" ]);
+      description = "Mastodon sidekiq";
+      wantedBy = [ "multi-user.target" ];
+      environment = env // {
+        PORT = toString(cfg.sidekiqPort);
+      };
+      serviceConfig = {
+        ExecStart = "${pkgs.mastodon}/bin/sidekiq -c 25 -r ${pkgs.mastodon}";
+        Restart = "always";
+        RestartSec = 20;
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = pkgs.mastodon;
+        EnvironmentFile = "/var/lib/mastodon/.secrets_env";
+        PrivateTmp = true;
+        LogsDirectory = "mastodon";
+        StateDirectory = "mastodon";
+      };
+    };
+
+    services.nginx = lib.mkIf cfg.configureNginx {
+      enable = true;
+      recommendedProxySettings = true; # required for redirections to work
+      virtualHosts."${cfg.localDomain}" = {
+        root = "${pkgs.mastodon}/public/";
+        forceSSL = true; # mastodon only supports https
+        enableACME = true;
+
+        locations."/system/".alias = "/var/lib/mastodon/public-system/";
+
+        locations."/" = {
+          tryFiles = "$uri @proxy";
+        };
+
+        locations."@proxy" = {
+          proxyPass = "http://127.0.0.1:${toString(cfg.webPort)}";
+          proxyWebsockets = true;
+        };
+
+        locations."/api/v1/streaming/" = {
+          proxyPass = "http://127.0.0.1:${toString(cfg.streamingPort)}/";
+          proxyWebsockets = true;
+        };
+      };
+    };
+
+    services.postfix = lib.mkIf (cfg.smtp.createLocally && cfg.smtp.host == "127.0.0.1") {
+      enable = true;
+    };
+    services.redis = lib.mkIf (cfg.redis.createLocally && cfg.redis.host == "127.0.0.1") {
+      enable = true;
+    };
+    services.postgresql = lib.mkIf databaseActuallyCreateLocally {
+      enable = true;
+      ensureUsers = [
+        {
+          name = cfg.database.user;
+          ensurePermissions."DATABASE ${cfg.database.name}" = "ALL PRIVILEGES";
+        }
+      ];
+      ensureDatabases = [ cfg.database.name ];
+    };
+
+    users.users.mastodon = lib.mkIf (cfg.user == "mastodon") {
+      isSystemUser = true;
+      inherit (cfg) group;
+    };
+
+    users.groups.mastodon = lib.mkIf (cfg.group == "mastodon") { };
+  };
+
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d7e5d70328ce..10476edbab50 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -194,6 +194,8 @@ in
   mailcatcher = handleTest ./mailcatcher.nix {};
   mariadb-galera-mariabackup = handleTest ./mysql/mariadb-galera-mariabackup.nix {};
   mariadb-galera-rsync = handleTest ./mysql/mariadb-galera-rsync.nix {};
+  mastodon.webserver = handleTest ./mastodon/webserver.nix {};
+  mastodon.package-tests = handleTest ./mastodon/package-tests.nix {};
   mathics = handleTest ./mathics.nix {};
   matomo = handleTest ./matomo.nix {};
   matrix-synapse = handleTest ./matrix-synapse.nix {};
diff --git a/nixos/tests/mastodon/package-tests.nix b/nixos/tests/mastodon/package-tests.nix
new file mode 100644
index 000000000000..fd60942d8eb5
--- /dev/null
+++ b/nixos/tests/mastodon/package-tests.nix
@@ -0,0 +1,75 @@
+# Run the mastodon package tests.  They can't be run as part of the
+# package build because they require PostgreSQL and Redis.
+import ../make-test-python.nix ({ pkgs, ...} :
+{
+  name = "mastodon-package-tests";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [];
+  };
+
+  nodes = let
+  in rec {
+    machine =
+      { ... }:
+      {
+        virtualisation.memorySize = 2048;
+        virtualisation.diskSize = 1024;
+
+        services.redis.enable = true;
+        services.postgresql = {
+          enable = true;
+          ensureUsers = [
+            {
+              name = "tester";
+              ensurePermissions = {
+                "DATABASE mastodon_test" = "ALL PRIVILEGES";
+              };
+            }
+          ];
+          ensureDatabases = [
+            "mastodon_test"
+          ];
+        };
+
+        users.extraUsers.tester = {
+          isNormalUser = true;
+          home = "/home/tester";
+        };
+        environment.variables = {
+          RAILS_ENV = "test";
+          DISABLE_SIMPLECOV = "true";
+          # Variables below must match the contents of mastodon's .env.test.
+          NODE_ENV = "test";
+          LOCAL_DOMAIN = "cb6e6126.ngrok.io";
+          LOCAL_HTTPS = "true";
+        };
+        environment.systemPackages = with pkgs; [
+          mastodon nodejs-slim yarn ffmpeg imagemagick file
+        ];
+      };
+    };
+
+  testScript = ''
+    def su(cmd):
+        return f"su - tester -c '{cmd}'"
+
+
+    start_all()
+    machine.succeed(
+        su(
+            "cp -r ${pkgs.mastodon} mastodon;"
+            "chmod -R u+w mastodon;"
+            "rm mastodon/{log,tmp}; mkdir mastodon/{log,tmp};"
+            "rm -r mastodon/node_modules mastodon/public/{assets,packs};"
+            "cp -rH ${pkgs.mastodon}/node_modules mastodon/node_modules;"
+            "chmod -R u+w mastodon/node_modules"
+        )
+    )
+
+    machine.succeed(su("cd mastodon; rails assets:precompile"))
+    machine.succeed(su("cd mastodon; rails db:environment:set"))
+    machine.succeed(su("cd mastodon; rails db:schema:load"))
+    machine.log(machine.succeed(su("cd mastodon; rspec --no-color")))  # Ruby tests.
+    machine.log(machine.succeed(su("cd mastodon; yarn run jest")))  # Javascript tests.
+  '';
+})
diff --git a/nixos/tests/mastodon/webserver.nix b/nixos/tests/mastodon/webserver.nix
new file mode 100644
index 000000000000..1f9888fd57cf
--- /dev/null
+++ b/nixos/tests/mastodon/webserver.nix
@@ -0,0 +1,38 @@
+import ../make-test-python.nix ({ pkgs, ...} : let
+
+  basicConfig = { ... }: {
+    services.mastodon = {
+      enable = true;
+      configureNginx = false;
+    };
+  };
+
+in {
+  name = "mastodon-webserver";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [];
+  };
+
+  nodes = let
+  in rec {
+    alice =
+      { ... }:
+      {
+        imports = [ basicConfig ];
+        virtualisation.memorySize = 2048;
+        services.mastodon = {
+          smtp.user = "alice";
+          smtp.fromAddress = "admin@alice.example.org";
+          localDomain = "alice.example.org";
+        };
+      };
+    };
+
+  testScript =
+    ''
+      start_all()
+      alice.wait_for_unit("multi-user.target")
+      alice.wait_for_open_port(55001)
+      alice.succeed("curl http://localhost:55001/")
+    '';
+})
