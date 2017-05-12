From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/27] taiga service: init at 3.1.0
Date: Fri, 12 May 2017 19:03:13 +0000
Message-ID: <25744.patch.9cf73d1820c5@nixpkgs.nixlore.dev>
In-Reply-To: <25744@nixpkgs.nixlore.dev>
References: <25744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25744/commits/9cf73d1820c57faefa61aabb99ea2dea0315e428
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                |   2 +
 nixos/modules/module-list.nix             |   1 +
 nixos/modules/services/web-apps/taiga.nix | 462 ++++++++++++++++++++++
 3 files changed, 465 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/taiga.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index d217b3452fb5..4d4af3ca2604 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -294,6 +294,7 @@
       jackett = 276;
       aria2 = 277;
       clickhouse = 278;
+      taiga = 279;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -557,6 +558,7 @@
       jackett = 276;
       aria2 = 277;
       clickhouse = 278;
+      taiga = 279;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 04f6e6c60e8b..f9fd369e837d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -565,6 +565,7 @@
   ./services/web-apps/mattermost.nix
   ./services/web-apps/nixbot.nix
   ./services/web-apps/pump.io.nix
+  ./services/web-apps/taiga.nix
   ./services/web-apps/tt-rss.nix
   ./services/web-apps/selfoss.nix
   ./services/web-apps/quassel-webserver.nix
diff --git a/nixos/modules/services/web-apps/taiga.nix b/nixos/modules/services/web-apps/taiga.nix
new file mode 100644
index 000000000000..41ec3a1b2c99
--- /dev/null
+++ b/nixos/modules/services/web-apps/taiga.nix
@@ -0,0 +1,462 @@
+# TODO ADD enableCircus-option (process- and socket-monitoring using mozilla circus)
+# TODO ADD expose email-configuration
+# TODO ADD expose integrations (gitlab wooh)
+# TODO FIX local postgres
+# TODO FIX sample-data
+#
+# TODO IDEA nixify python-dict-as-config-files (like builtins.fromJSON/toJSON)
+# TODO IDEA support alternative WSGI packages (eg uWSGI)
+# TODO IDEA support alternative webserver
+
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.taiga;
+
+  taiga-back = pkgs.pythonPackages.taiga-back;
+  taiga-front = pkgs.taiga-front-dist;
+  taiga-events = pkgs.nodePackages.TaigaIO-Events-undefined;
+
+  useLocalDatabase = (cfg.database.host == "127.0.0.1"); 
+  amqpUrl = "amqp://${cfg.amqp.user}:${cfg.amqp.password}@localhost:5672/${cfg.amqp.vhost}";
+
+  httpScheme = ''${if cfg.urls.enableSSL then "https" else "http"}'';
+  wsScheme = ''${if cfg.urls.enableSSL then "wss" else "ws"}'';
+
+  taigaBackConfigFile = pkgs.writeText "taiga-back-config-raw.py" ''
+    from .common import *
+
+    DATABASES = {
+      'default': {
+        'ENGINE':   'django.db.backends.postgresql',
+        'NAME':     '${cfg.database.name}',
+        'USER':     '${cfg.database.user}',
+        'PASSWORD': '${cfg.database.password}',
+        'HOST':     '${cfg.database.host}',
+        'PORT':     '${toString cfg.database.port}',
+      }
+    }
+    MEDIA_ROOT = "${cfg.statePath}/media"
+    STATIC_ROOT = "${cfg.statePath}/static"
+
+    MEDIA_URL = "${httpScheme}://${cfg.urls.media}/"
+    STATIC_URL = "${httpScheme}://${cfg.urls.static}/"
+
+    SITES["front"]["scheme"] = "${httpScheme}"
+    SITES["front"]["domain"] = "${cfg.urls.front}"
+
+    PUBLIC_REGISTER_ENABLED = ${if cfg.enablePublicRegistration then "True" else "False"}
+
+    SECRET_KEY = "${cfg.djangoSecret}"
+    DEBUG = ${if cfg.enableDebug then "True" else "False"}
+
+    ${optionalString cfg.enableWebsockets ''
+      EVENTS_PUSH_BACKEND = "taiga.events.backends.rabbitmq.EventsPushBackend"
+      EVENTS_PUSH_BACKEND_OPTIONS = {"url": "${amqpUrl}"}
+    ''}
+  '';
+
+  taigaBackConfigPkg = pkgs.stdenv.mkDerivation rec {
+    name = "taiga-back-config-package";
+    buildCommand = ''
+      mkdir -p $out/settings
+      ln -s ${taiga-back}/lib/python3.5/site-packages/settings/*.py $out/settings/
+      ln -s ${taigaBackConfigFile} $out/settings/local.py
+    '';
+  };
+
+  defaultFrontConfig = builtins.fromJSON (readFile "${taiga-front}/dist/conf.example.json");
+
+  taigaFrontConfig = foldl recursiveUpdate defaultFrontConfig [
+    { api =                   "${httpScheme}://${cfg.urls.api}";
+      eventsUrl =             "${wsScheme}://${cfg.urls.events}";
+      debug =                 cfg.enableDebug;
+      publicRegisterEnabled = cfg.enablePublicRegistration;
+      feedbackEnabled =       cfg.enableFeedback;
+    }
+    cfg.extraFrontConfig
+  ];
+
+  taigaFrontConfigFile = pkgs.writeText "taiga-front-config-raw.json" (builtins.toJSON taigaFrontConfig);
+
+  defaultEventsConfig = builtins.fromJSON (readFile "${taiga-events}/lib/node_modules/TaigaIO-Events/config.example.json");
+
+  taigaEventsConfig = foldl recursiveUpdate defaultEventsConfig [ {
+    url = amqpUrl;
+    secret = cfg.djangoSecret;
+    webSocketServer = { port = 8888; };
+  } ];
+
+  taigaEventsConfigFile = pkgs.writeText "taiga-events-config-raw.json" (builtins.toJSON taigaEventsConfig);
+
+in
+
+{
+  options = {
+    services.taiga = {
+      enable = mkEnableOption "Taiga project management platform";
+
+      enableDebug = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable debugging.";
+      };
+
+      enablePublicRegistration = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable public registration.";
+      };
+
+      enableFeedback = mkOption {
+        type = types.bool;
+        default = false;
+        description = ""; # TODO check what this does
+      };
+
+      enableDjangoAdmin = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable django admin interface.";
+      };
+
+      enableWebsockets = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable Websockets-Support.";
+      };
+
+      enableWsgi = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable WSGI-Support.";
+      };
+
+      wsgiWorkers = mkOption {
+        type = types.int;
+        default = 3;
+        description = "Number of WSGI workers.";
+      };
+
+      statePath = mkOption {
+        type = types.str;
+        default = "/var/lib/taiga";
+        description = "Taiga working directory.";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "taigauser";
+        description = "User which runs the Taiga service.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "taigagroup";
+        description = "Group which runs the Taiga service.";
+      };
+
+      database = {
+        host = mkOption {
+          type = types.str;
+          default = "127.0.0.1";
+          description = "Taiga database hostname.";
+        };
+        port = mkOption {
+          type = types.int;
+          default = 5432;
+          description = "Taiga database port.";
+        };
+        name = mkOption {
+          type = types.str;
+          default = "taigadb";
+          description = "Taiga database name.";
+        };
+        user = mkOption {
+          type = types.str;
+          default = "taigauser";
+          description = "Taiga database username.";
+        };
+        password = mkOption {
+          type = types.str;
+        # FIXME this shouldn't have a default-value
+          default = "taigapgsecret";
+          description = "Taiga database user password.";
+        };
+      };
+
+      # FIXME this whole url-set doesn't feel sane
+      urls = {
+        enableSSL = mkOption {
+          type = types.bool;
+          default = true;
+          description = "";
+        };
+        front = mkOption {
+          type = types.string;
+          default = "example.com";
+          description = "Frontend URL";
+        };
+        api = mkOption {
+          type = types.string;
+          default = "example.com/api/v1/";
+          description = "API URL";
+        };
+        events = mkOption {
+          type = types.str;
+          default = "example.com/events";
+          description = "Events URL";
+        };
+        static = mkOption {
+          type = types.str;
+          default = "example.com/static";
+          description = "Static-Content URL";
+        };
+        media = mkOption {
+          type = types.str;
+          default = "example.com/media";
+          description = "Media URL";
+        };
+      };
+
+      extraFrontConfig = mkOption {
+        type = types.attrs;
+        default = { };
+        description = ''
+          Addtional configuration options as Nix attribute set in conf.json schema.
+        '';
+      };
+
+      djangoSecret = mkOption {
+        type = types.str;
+        # FIXME this shouldn't have a default-value
+        default = "theveryultratopsecretkey";
+        description = "Secret key for Django.";
+      };
+
+      amqp = {
+        user = mkOption {
+          type = types.str;
+          default = "taiga";
+          description = "AMQP user (used for Websockets-support).";
+        };
+        password = mkOption {
+          type = types.str;
+          # FIXME this shouldn't have a default-value
+          default = "PASSWORD";
+          description = "AMQP password.";
+        };
+        vhost = mkOption {
+          type = types.str;
+          default = "taiga";
+          description = "AMQP vhost.";
+        };
+      };
+    };
+  };
+
+  config = mkMerge [
+    (mkIf cfg.enable {
+      users.extraUsers.${cfg.user} =  {
+        name = cfg.user;
+        group = cfg.group;
+        uid = config.ids.uids.taiga;
+        home = cfg.statePath;
+      };
+
+      users.extraGroups.${cfg.group} = {
+        name = cfg.group;
+        gid = config.ids.gids.taiga;
+      };
+
+      services.postgresql = mkIf useLocalDatabase {
+      	enable = true;
+
+      	identMap = ''
+          taiga-users ${cfg.user} ${cfg.database.user}
+          taiga-users root ${cfg.database.user}
+        '';
+
+        authentication = ''
+          local ${cfg.database.user} all ident map=taiga-users
+          local all all trust
+        '';
+      };
+
+      system.activationScripts.taiga = ''
+        mkdir -p ${cfg.statePath}
+      '';
+
+      systemd.services.taiga = {
+        description = "Taiga Platform Server (Backend)";
+
+        wantedBy = [ "multi-user.target" ];
+        requires = [ "network-online.target" ] ++ optional useLocalDatabase "postgresql.service";
+        after = [ "network-online.target" ] ++ optional useLocalDatabase "postgresql.service";
+        before = [ "nginx.service" ];
+
+        environment = let
+            python = pkgs.python3;
+            penv = python.buildEnv.override {
+              extraLibs = [
+                taiga-back
+                pkgs.python3Packages.gunicorn
+                pkgs.python3Packages.gevent
+              ];
+            };
+          in {
+            PYTHONPATH = "${taigaBackConfigPkg}:${penv}/${python.sitePackages}/";
+          };
+
+        serviceConfig = {
+          User = cfg.user;
+          Group = cfg.group;
+          WorkingDirectory = cfg.statePath;
+          ExecStart = if cfg.enableWsgi then ''
+            ${pkgs.python3Packages.gunicorn}/bin/gunicorn taiga.wsgi \
+              -u ${cfg.user} \
+              -g ${cfg.group} \
+              -k gevent \
+              --name gunicorn-taiga \
+              --log-level ${if cfg.enableDebug then "debug" else "info"} \
+              --workers ${toString cfg.wsgiWorkers} \
+              --pid ${cfg.statePath}/gunicorn-taiga.pid \
+              --bind 127.0.0.1:8000
+          '' else ''
+              ${taiga-back}/bin/manage.py runserver --nostatic "127.0.0.1:8000"
+          '';
+          Restart = "always";
+          PermissionsStartOnly = true;
+          PrivateDevices = true;
+          PrivateTmp = true;
+          TimeoutSec = 300;
+        };
+
+        preStart = ''
+          set -x
+          cd ${taiga-back}/lib/python3.5/site-packages/taiga
+          # BACK
+          if ! [ -e ${cfg.statePath}/.back-initialized ]; then
+            ${taiga-back}/bin/manage.py compilemessages
+            ${taiga-back}/bin/manage.py collectstatic --noinput
+            touch ${cfg.statePath}/.back-initialized
+          fi
+          ${optionalString useLocalDatabase ''
+          # LOCAL DATABASE
+            if ! [ -e ${cfg.statePath}/.db-created ]; then
+              ${config.services.postgresql.package}/bin/createuser ${cfg.database.user}
+              ${config.services.postgresql.package}/bin/createdb ${cfg.database.name} -O ${cfg.database.user}
+              touch ${cfg.statePath}/.db-created
+            fi
+          ''}
+          # SEED DATABASE
+          if ! [ -e ${cfg.statePath}/.db-seeded ]; then
+            ${taiga-back}/bin/manage.py migrate --noinput
+            ${taiga-back}/bin/manage.py loaddata initial_user
+            ${taiga-back}/bin/manage.py loaddata initial_project_templates
+#            if ! [ -e ${cfg.statePath}/.db-sampledata ]; then
+#              ${taiga-back}/bin/manage.py sample_data
+#              touch ${cfg.statePath}/.db-sampledata
+#            fi
+            touch ${cfg.statePath}/.db-seeded
+          fi
+          chown ${cfg.user}:${cfg.group} -R ${cfg.statePath}
+          chmod u+rw,g+r,o-rwx -R ${cfg.statePath} 
+        '';
+      };
+
+      services.rabbitmq.enable = mkIf cfg.enableWebsockets true;
+
+      systemd.services.taiga-events = mkIf cfg.enableWebsockets {
+        description = "Taiga Platform Server (Events)";
+
+        wantedBy = [ "multi-user.target" ];
+        requires = [ "network-online.target" "rabbitmq.service" ];
+        after = [ "network-online.target" "rabbitmq.service" ];
+
+        environment.NODE_PATH = "${taiga-events}/lib/node_modules/TaigaIO-Events/";
+        serviceConfig = {
+          User = cfg.user;
+          Group = cfg.group;
+          WorkingDirectory = cfg.statePath;
+          ExecStart = ''
+            ${pkgs.nodePackages.coffee-script}/lib/node_modules/coffee-script/bin/coffee \
+            ${taiga-events}/lib/node_modules/TaigaIO-Events/index.coffee \
+            ${taigaEventsConfigFile}
+          '';
+
+          Restart = "always";
+          PermissionsStartOnly = true;
+          PrivateDevices = true;
+          PrivateTmp = true;
+          TimeoutSec = 180;
+        };
+
+        preStart = ''
+          set -x
+          if ! [ -e ${cfg.statePath}/.rabbitmq-init ]; then
+            ${pkgs.sudo}/bin/sudo -u rabbitmq ${pkgs.rabbitmq_server}/bin/rabbitmqctl \
+              add_user ${cfg.amqp.user} ${cfg.amqp.password}
+            ${pkgs.sudo}/bin/sudo -u rabbitmq ${pkgs.rabbitmq_server}/bin/rabbitmqctl \
+              add_vhost ${cfg.amqp.vhost}
+            ${pkgs.sudo}/bin/sudo -u rabbitmq ${pkgs.rabbitmq_server}/bin/rabbitmqctl \
+              set_permissions -p ${cfg.amqp.vhost} ${cfg.amqp.user} ".*" ".*" ".*"
+            touch ${cfg.statePath}/.rabbitmq-init
+          fi
+        '';
+      };
+
+      services.nginx = {
+        enable = true;
+        user = cfg.user;
+        group = cfg.group;
+      
+        clientMaxBodySize = "50m";
+
+        recommendedProxySettings = true;
+
+        virtualHosts."_" = {
+          extraConfig = ''
+            large_client_header_buffers 4 32k;
+            charset utf-8;
+          '';
+          locations = {
+            "/" = {
+              root = "${taiga-front}/dist";
+              tryFiles = "$uri $uri/ /index.html";
+            };
+            "/conf.json" = {
+              alias = "${taigaFrontConfigFile}";
+            };
+            "/static" = {
+              alias = "${cfg.statePath}/static";
+            };
+            "/media" = {
+              alias = "${cfg.statePath}/media";
+            };
+            "/api" = {
+              proxyPass = "http://127.0.0.1:8000/api";
+            };
+            "/admin" = mkIf cfg.enableDjangoAdmin {
+              proxyPass = "http://127.0.0.1:8000$request_uri";
+            };
+            "/events" = mkIf cfg.enableWebsockets {
+              proxyPass = "http://127.0.0.1:8888/events";
+              extraConfig = ''
+                proxy_http_version 1.1;
+                proxy_set_header Upgrade $http_upgrade;
+                proxy_set_header Connection "upgrade";
+              '';
+            };
+          };
+        };
+      };
+    })
+
+  ];
+}
+
+
