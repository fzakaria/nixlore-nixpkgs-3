From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/graphite: delete.
Date: Thu, 12 Mar 2020 01:24:59 +0000
Message-ID: <82371.patch.711d818c5e35@nixpkgs.nixlore.dev>
In-Reply-To: <82371@nixpkgs.nixlore.dev>
References: <82371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82371/commits/711d818c5e3571d1b05cf7824e8394c6b5a1b479
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The graphite module is unmaintained (although upstream is still
developing graphite). It pulls in a closure of insecure python
packages, and is the only one that depends on them.

One of its deps, Django 1.8, has been marked insecure for >1 year,
and nobody stepped up to fix it.

Fixes #52679.

Signed-off-by: David Anderson <dave@natulte.net>
---
 nixos/modules/module-list.nix                 |   1 -
 .../modules/services/monitoring/graphite.nix  | 643 ------------------
 nixos/tests/all-tests.nix                     |   1 -
 nixos/tests/graphite.nix                      |  46 --
 .../development/python-modules/django/1_8.nix |  32 -
 .../python-modules/graphite-web/default.nix   |  54 --
 .../waitress-django/default.nix               |  11 -
 .../python-modules/waitress-django/setup.py   |  12 -
 .../waitress-django/src/waitress-serve-django |  14 -
 pkgs/top-level/python-packages.nix            |  20 -
 10 files changed, 834 deletions(-)
 delete mode 100644 nixos/modules/services/monitoring/graphite.nix
 delete mode 100644 nixos/tests/graphite.nix
 delete mode 100644 pkgs/development/python-modules/django/1_8.nix
 delete mode 100644 pkgs/development/python-modules/graphite-web/default.nix
 delete mode 100644 pkgs/development/python-modules/waitress-django/default.nix
 delete mode 100644 pkgs/development/python-modules/waitress-django/setup.py
 delete mode 100755 pkgs/development/python-modules/waitress-django/src/waitress-serve-django

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 917840fb9195..692337a12af7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -518,7 +518,6 @@
   ./services/monitoring/fusion-inventory.nix
   ./services/monitoring/grafana.nix
   ./services/monitoring/grafana-reporter.nix
-  ./services/monitoring/graphite.nix
   ./services/monitoring/hdaps.nix
   ./services/monitoring/heapster.nix
   ./services/monitoring/incron.nix
diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
deleted file mode 100644
index dd147bb37930..000000000000
--- a/nixos/modules/services/monitoring/graphite.nix
+++ /dev/null
@@ -1,643 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.graphite;
-  writeTextOrNull = f: t: mapNullable (pkgs.writeTextDir f) t;
-
-  dataDir = cfg.dataDir;
-  staticDir = cfg.dataDir + "/static";
-
-  graphiteLocalSettingsDir = pkgs.runCommand "graphite_local_settings" {
-      inherit graphiteLocalSettings;
-      preferLocalBuild = true;
-    } ''
-    mkdir -p $out
-    ln -s $graphiteLocalSettings $out/graphite_local_settings.py
-  '';
-
-  graphiteLocalSettings = pkgs.writeText "graphite_local_settings.py" (
-    "STATIC_ROOT = '${staticDir}'\n" +
-    optionalString (config.time.timeZone != null) "TIME_ZONE = '${config.time.timeZone}'\n"
-    + cfg.web.extraConfig
-  );
-
-  graphiteApiConfig = pkgs.writeText "graphite-api.yaml" ''
-    search_index: ${dataDir}/index
-    ${optionalString (config.time.timeZone != null) ''time_zone: ${config.time.timeZone}''}
-    ${optionalString (cfg.api.finders != []) ''finders:''}
-    ${concatMapStringsSep "\n" (f: "  - " + f.moduleName) cfg.api.finders}
-    ${optionalString (cfg.api.functions != []) ''functions:''}
-    ${concatMapStringsSep "\n" (f: "  - " + f) cfg.api.functions}
-    ${cfg.api.extraConfig}
-  '';
-
-  seyrenConfig = {
-    SEYREN_URL = cfg.seyren.seyrenUrl;
-    MONGO_URL = cfg.seyren.mongoUrl;
-    GRAPHITE_URL = cfg.seyren.graphiteUrl;
-  } // cfg.seyren.extraConfig;
-
-  pagerConfig = pkgs.writeText "alarms.yaml" cfg.pager.alerts;
-
-  configDir = pkgs.buildEnv {
-    name = "graphite-config";
-    paths = lists.filter (el: el != null) [
-      (writeTextOrNull "carbon.conf" cfg.carbon.config)
-      (writeTextOrNull "storage-aggregation.conf" cfg.carbon.storageAggregation)
-      (writeTextOrNull "storage-schemas.conf" cfg.carbon.storageSchemas)
-      (writeTextOrNull "blacklist.conf" cfg.carbon.blacklist)
-      (writeTextOrNull "whitelist.conf" cfg.carbon.whitelist)
-      (writeTextOrNull "rewrite-rules.conf" cfg.carbon.rewriteRules)
-      (writeTextOrNull "relay-rules.conf" cfg.carbon.relayRules)
-      (writeTextOrNull "aggregation-rules.conf" cfg.carbon.aggregationRules)
-    ];
-  };
-
-  carbonOpts = name: with config.ids; ''
-    --nodaemon --syslog --prefix=${name} --pidfile /run/${name}/${name}.pid ${name}
-  '';
-
-  carbonEnv = {
-    PYTHONPATH = let
-      cenv = pkgs.python.buildEnv.override {
-        extraLibs = [ pkgs.python27Packages.carbon ];
-      };
-      cenvPack =  "${cenv}/${pkgs.python.sitePackages}";
-    # opt/graphite/lib contains twisted.plugins.carbon-cache
-    in "${cenvPack}/opt/graphite/lib:${cenvPack}";
-    GRAPHITE_ROOT = dataDir;
-    GRAPHITE_CONF_DIR = configDir;
-    GRAPHITE_STORAGE_DIR = dataDir;
-  };
-
-in {
-
-  ###### interface
-
-  options.services.graphite = {
-    dataDir = mkOption {
-      type = types.path;
-      default = "/var/db/graphite";
-      description = ''
-        Data directory for graphite.
-      '';
-    };
-
-    web = {
-      enable = mkOption {
-        description = "Whether to enable graphite web frontend.";
-        default = false;
-        type = types.bool;
-      };
-
-      listenAddress = mkOption {
-        description = "Graphite web frontend listen address.";
-        default = "127.0.0.1";
-        type = types.str;
-      };
-
-      port = mkOption {
-        description = "Graphite web frontend port.";
-        default = 8080;
-        type = types.int;
-      };
-
-      extraConfig = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          Graphite webapp settings. See:
-          <link xlink:href="http://graphite.readthedocs.io/en/latest/config-local-settings.html"/>
-        '';
-      };
-    };
-
-    api = {
-      enable = mkOption {
-        description = ''
-          Whether to enable graphite api. Graphite api is lightweight alternative
-          to graphite web, with api and without dashboard. It's advised to use
-          grafana as alternative dashboard and influxdb as alternative to
-          graphite carbon.
-
-          For more information visit
-          <link xlink:href="https://graphite-api.readthedocs.org/en/latest/"/>
-        '';
-        default = false;
-        type = types.bool;
-      };
-
-      finders = mkOption {
-        description = "List of finder plugins to load.";
-        default = [];
-        example = literalExample "[ pkgs.python27Packages.influxgraph ]";
-        type = types.listOf types.package;
-      };
-
-      functions = mkOption {
-        description = "List of functions to load.";
-        default = [
-          "graphite_api.functions.SeriesFunctions"
-          "graphite_api.functions.PieFunctions"
-        ];
-        type = types.listOf types.str;
-      };
-
-      listenAddress = mkOption {
-        description = "Graphite web service listen address.";
-        default = "127.0.0.1";
-        type = types.str;
-      };
-
-      port = mkOption {
-        description = "Graphite api service port.";
-        default = 8080;
-        type = types.int;
-      };
-
-      package = mkOption {
-        description = "Package to use for graphite api.";
-        default = pkgs.python27Packages.graphite_api;
-        defaultText = "pkgs.python27Packages.graphite_api";
-        type = types.package;
-      };
-
-      extraConfig = mkOption {
-        description = "Extra configuration for graphite api.";
-        default = ''
-          whisper:
-            directories:
-                - ${dataDir}/whisper
-        '';
-        example = ''
-          allowed_origins:
-            - dashboard.example.com
-          cheat_times: true
-          influxdb:
-            host: localhost
-            port: 8086
-            user: influxdb
-            pass: influxdb
-            db: metrics
-          cache:
-            CACHE_TYPE: 'filesystem'
-            CACHE_DIR: '/tmp/graphite-api-cache'
-        '';
-        type = types.lines;
-      };
-    };
-
-    carbon = {
-      config = mkOption {
-        description = "Content of carbon configuration file.";
-        default = ''
-          [cache]
-          # Listen on localhost by default for security reasons
-          UDP_RECEIVER_INTERFACE = 127.0.0.1
-          PICKLE_RECEIVER_INTERFACE = 127.0.0.1
-          LINE_RECEIVER_INTERFACE = 127.0.0.1
-          CACHE_QUERY_INTERFACE = 127.0.0.1
-          # Do not log every update
-          LOG_UPDATES = False
-          LOG_CACHE_HITS = False
-        '';
-        type = types.str;
-      };
-
-      enableCache = mkOption {
-        description = "Whether to enable carbon cache, the graphite storage daemon.";
-        default = false;
-        type = types.bool;
-      };
-
-      storageAggregation = mkOption {
-        description = "Defines how to aggregate data to lower-precision retentions.";
-        default = null;
-        type = types.nullOr types.str;
-        example = ''
-          [all_min]
-          pattern = \.min$
-          xFilesFactor = 0.1
-          aggregationMethod = min
-        '';
-      };
-
-      storageSchemas = mkOption {
-        description = "Defines retention rates for storing metrics.";
-        default = "";
-        type = types.nullOr types.str;
-        example = ''
-          [apache_busyWorkers]
-          pattern = ^servers\.www.*\.workers\.busyWorkers$
-          retentions = 15s:7d,1m:21d,15m:5y
-        '';
-      };
-
-      blacklist = mkOption {
-        description = "Any metrics received which match one of the experssions will be dropped.";
-        default = null;
-        type = types.nullOr types.str;
-        example = "^some\\.noisy\\.metric\\.prefix\\..*";
-      };
-
-      whitelist = mkOption {
-        description = "Only metrics received which match one of the experssions will be persisted.";
-        default = null;
-        type = types.nullOr types.str;
-        example = ".*";
-      };
-
-      rewriteRules = mkOption {
-        description = ''
-          Regular expression patterns that can be used to rewrite metric names
-          in a search and replace fashion.
-        '';
-        default = null;
-        type = types.nullOr types.str;
-        example = ''
-          [post]
-          _sum$ =
-          _avg$ =
-        '';
-      };
-
-      enableRelay = mkOption {
-        description = "Whether to enable carbon relay, the carbon replication and sharding service.";
-        default = false;
-        type = types.bool;
-      };
-
-      relayRules = mkOption {
-        description = "Relay rules are used to send certain metrics to a certain backend.";
-        default = null;
-        type = types.nullOr types.str;
-        example = ''
-          [example]
-          pattern = ^mydata\.foo\..+
-          servers = 10.1.2.3, 10.1.2.4:2004, myserver.mydomain.com
-        '';
-      };
-
-      enableAggregator = mkOption {
-        description = "Whether to enable carbon aggregator, the carbon buffering service.";
-        default = false;
-        type = types.bool;
-      };
-
-      aggregationRules = mkOption {
-        description = "Defines if and how received metrics will be aggregated.";
-        default = null;
-        type = types.nullOr types.str;
-        example = ''
-          <env>.applications.<app>.all.requests (60) = sum <env>.applications.<app>.*.requests
-          <env>.applications.<app>.all.latency (60) = avg <env>.applications.<app>.*.latency
-        '';
-      };
-    };
-
-    seyren = {
-      enable = mkOption {
-        description = "Whether to enable seyren service.";
-        default = false;
-        type = types.bool;
-      };
-
-      port = mkOption {
-        description = "Seyren listening port.";
-        default = 8081;
-        type = types.int;
-      };
-
-      seyrenUrl = mkOption {
-        default = "http://localhost:${toString cfg.seyren.port}/";
-        description = "Host where seyren is accessible.";
-        type = types.str;
-      };
-
-      graphiteUrl = mkOption {
-        default = "http://${cfg.web.listenAddress}:${toString cfg.web.port}";
-        description = "Host where graphite service runs.";
-        type = types.str;
-      };
-
-      mongoUrl = mkOption {
-        default = "mongodb://${config.services.mongodb.bind_ip}:27017/seyren";
-        description = "Mongodb connection string.";
-        type = types.str;
-      };
-
-      extraConfig = mkOption {
-        default = {};
-        description = ''
-          Extra seyren configuration. See
-          <link xlink:href='https://github.com/scobal/seyren#config' />
-        '';
-        type = types.attrsOf types.str;
-        example = literalExample ''
-          {
-            GRAPHITE_USERNAME = "user";
-            GRAPHITE_PASSWORD = "pass";
-          }
-        '';
-      };
-    };
-
-    pager = {
-      enable = mkOption {
-        description = ''
-          Whether to enable graphite-pager service. For more information visit
-          <link xlink:href="https://github.com/seatgeek/graphite-pager"/>
-        '';
-        default = false;
-        type = types.bool;
-      };
-
-      redisUrl = mkOption {
-        description = "Redis connection string.";
-        default = "redis://localhost:${toString config.services.redis.port}/";
-        type = types.str;
-      };
-
-      graphiteUrl = mkOption {
-        description = "URL to your graphite service.";
-        default = "http://${cfg.web.listenAddress}:${toString cfg.web.port}";
-        type = types.str;
-      };
-
-      alerts = mkOption {
-        description = "Alerts configuration for graphite-pager.";
-        default = ''
-          alerts:
-            - target: constantLine(100)
-              warning: 90
-              critical: 200
-              name: Test
-        '';
-        example = ''
-          pushbullet_key: pushbullet_api_key
-          alerts:
-            - target: stats.seatgeek.app.deal_quality.venue_info_cache.hit
-              warning: .5
-              critical: 1
-              name: Deal quality venue cache hits
-        '';
-        type = types.lines;
-      };
-    };
-
-    beacon = {
-      enable = mkEnableOption "graphite beacon";
-
-      config = mkOption {
-        description = "Graphite beacon configuration.";
-        default = {};
-        type = types.attrs;
-      };
-    };
-  };
-
-  ###### implementation
-
-  config = mkMerge [
-    (mkIf cfg.carbon.enableCache {
-      systemd.services.carbonCache = let name = "carbon-cache"; in {
-        description = "Graphite Data Storage Backend";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
-        environment = carbonEnv;
-        serviceConfig = {
-          RuntimeDirectory = name;
-          ExecStart = "${pkgs.pythonPackages.twisted}/bin/twistd ${carbonOpts name}";
-          User = "graphite";
-          Group = "graphite";
-          PermissionsStartOnly = true;
-          PIDFile="/run/${name}/${name}.pid";
-        };
-        preStart = ''
-          install -dm0700 -o graphite -g graphite ${cfg.dataDir}
-          install -dm0700 -o graphite -g graphite ${cfg.dataDir}/whisper
-        '';
-      };
-    })
-
-    (mkIf cfg.carbon.enableAggregator {
-      systemd.services.carbonAggregator = let name = "carbon-aggregator"; in {
-        enable = cfg.carbon.enableAggregator;
-        description = "Carbon Data Aggregator";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
-        environment = carbonEnv;
-        serviceConfig = {
-          RuntimeDirectory = name;
-          ExecStart = "${pkgs.pythonPackages.twisted}/bin/twistd ${carbonOpts name}";
-          User = "graphite";
-          Group = "graphite";
-          PIDFile="/run/${name}/${name}.pid";
-        };
-      };
-    })
-
-    (mkIf cfg.carbon.enableRelay {
-      systemd.services.carbonRelay = let name = "carbon-relay"; in {
-        description = "Carbon Data Relay";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
-        environment = carbonEnv;
-        serviceConfig = {
-          RuntimeDirectory = name;
-          ExecStart = "${pkgs.pythonPackages.twisted}/bin/twistd ${carbonOpts name}";
-          User = "graphite";
-          Group = "graphite";
-          PIDFile="/run/${name}/${name}.pid";
-        };
-      };
-    })
-
-    (mkIf (cfg.carbon.enableCache || cfg.carbon.enableAggregator || cfg.carbon.enableRelay) {
-      environment.systemPackages = [
-        pkgs.pythonPackages.carbon
-      ];
-    })
-
-    (mkIf cfg.web.enable (let
-      python27' = pkgs.python27.override {
-        packageOverrides = self: super: {
-          django = self.django_1_8;
-          django_tagging = self.django_tagging_0_4_3;
-        };
-      };
-      pythonPackages = python27'.pkgs;
-    in {
-      systemd.services.graphiteWeb = {
-        description = "Graphite Web Interface";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
-        path = [ pkgs.perl ];
-        environment = {
-          PYTHONPATH = let
-              penv = pkgs.python.buildEnv.override {
-                extraLibs = [
-                  pythonPackages.graphite-web
-                  pythonPackages.pysqlite
-                ];
-              };
-              penvPack = "${penv}/${pkgs.python.sitePackages}";
-            in concatStringsSep ":" [
-                 "${graphiteLocalSettingsDir}"
-                 "${penvPack}/opt/graphite/webapp"
-                 "${penvPack}"
-                 # explicitly adding pycairo in path because it cannot be imported via buildEnv
-                 "${pkgs.pythonPackages.pycairo}/${pkgs.python.sitePackages}"
-               ];
-          DJANGO_SETTINGS_MODULE = "graphite.settings";
-          GRAPHITE_CONF_DIR = configDir;
-          GRAPHITE_STORAGE_DIR = dataDir;
-          LD_LIBRARY_PATH = "${pkgs.cairo.out}/lib";
-        };
-        serviceConfig = {
-          ExecStart = ''
-            ${pkgs.python27Packages.waitress-django}/bin/waitress-serve-django \
-              --host=${cfg.web.listenAddress} --port=${toString cfg.web.port}
-          '';
-          User = "graphite";
-          Group = "graphite";
-          PermissionsStartOnly = true;
-        };
-        preStart = ''
-          if ! test -e ${dataDir}/db-created; then
-            mkdir -p ${dataDir}/{whisper/,log/webapp/}
-            chmod 0700 ${dataDir}/{whisper/,log/webapp/}
-
-            ${pkgs.pythonPackages.django_1_8}/bin/django-admin.py migrate --noinput
-
-            chown -R graphite:graphite ${dataDir}
-
-            touch ${dataDir}/db-created
-          fi
-
-          # Only collect static files when graphite_web changes.
-          if ! [ "${dataDir}/current_graphite_web" -ef "${pythonPackages.graphite-web}" ]; then
-            mkdir -p ${staticDir}
-            ${pkgs.pythonPackages.django_1_8}/bin/django-admin.py collectstatic  --noinput --clear
-            chown -R graphite:graphite ${staticDir}
-            ln -sfT "${pythonPackages.graphite-web}" "${dataDir}/current_graphite_web"
-          fi
-        '';
-      };
-
-      environment.systemPackages = [ pythonPackages.graphite-web ];
-    }))
-
-    (mkIf cfg.api.enable {
-      systemd.services.graphiteApi = {
-        description = "Graphite Api Interface";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
-        environment = {
-          PYTHONPATH = let
-              aenv = pkgs.python.buildEnv.override {
-                extraLibs = [ cfg.api.package pkgs.cairo pkgs.pythonPackages.cffi ] ++ cfg.api.finders;
-              };
-            in "${aenv}/${pkgs.python.sitePackages}";
-          GRAPHITE_API_CONFIG = graphiteApiConfig;
-          LD_LIBRARY_PATH = "${pkgs.cairo.out}/lib";
-        };
-        serviceConfig = {
-          ExecStart = ''
-            ${pkgs.python27Packages.waitress}/bin/waitress-serve \
-            --host=${cfg.api.listenAddress} --port=${toString cfg.api.port} \
-            graphite_api.app:app
-          '';
-          User = "graphite";
-          Group = "graphite";
-          PermissionsStartOnly = true;
-        };
-        preStart = ''
-          if ! test -e ${dataDir}/db-created; then
-            mkdir -p ${dataDir}/cache/
-            chmod 0700 ${dataDir}/cache/
-
-            chown graphite:graphite ${cfg.dataDir}
-            chown -R graphite:graphite ${cfg.dataDir}/cache
-
-            touch ${dataDir}/db-created
-          fi
-        '';
-      };
-    })
-
-    (mkIf cfg.seyren.enable {
-      systemd.services.seyren = {
-        description = "Graphite Alerting Dashboard";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" "mongodb.service" ];
-        environment = seyrenConfig;
-        serviceConfig = {
-          ExecStart = "${pkgs.seyren}/bin/seyren -httpPort ${toString cfg.seyren.port}";
-          WorkingDirectory = dataDir;
-          User = "graphite";
-          Group = "graphite";
-        };
-        preStart = ''
-          if ! test -e ${dataDir}/db-created; then
-            mkdir -p ${dataDir}
-            chown graphite:graphite ${dataDir}
-          fi
-        '';
-      };
-
-      services.mongodb.enable = mkDefault true;
-    })
-
-    (mkIf cfg.pager.enable {
-      systemd.services.graphitePager = {
-        description = "Graphite Pager Alerting Daemon";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" "redis.service" ];
-        environment = {
-          REDIS_URL = cfg.pager.redisUrl;
-          GRAPHITE_URL = cfg.pager.graphiteUrl;
-        };
-        serviceConfig = {
-          ExecStart = "${pkgs.pythonPackages.graphitepager}/bin/graphite-pager --config ${pagerConfig}";
-          User = "graphite";
-          Group = "graphite";
-        };
-      };
-
-      services.redis.enable = mkDefault true;
-
-      environment.systemPackages = [ pkgs.pythonPackages.graphitepager ];
-    })
-
-    (mkIf cfg.beacon.enable {
-      systemd.services.graphite-beacon = {
-        description = "Grpahite Beacon Alerting Daemon";
-        wantedBy = [ "multi-user.target" ];
-        serviceConfig = {
-          ExecStart = ''
-            ${pkgs.pythonPackages.graphite_beacon}/bin/graphite-beacon \
-              --config=${pkgs.writeText "graphite-beacon.json" (builtins.toJSON cfg.beacon.config)}
-          '';
-          User = "graphite";
-          Group = "graphite";
-        };
-      };
-    })
-
-    (mkIf (
-      cfg.carbon.enableCache || cfg.carbon.enableAggregator || cfg.carbon.enableRelay ||
-      cfg.web.enable || cfg.api.enable ||
-      cfg.seyren.enable || cfg.pager.enable || cfg.beacon.enable
-     ) {
-      users.users.graphite = {
-        uid = config.ids.uids.graphite;
-        description = "Graphite daemon user";
-        home = dataDir;
-      };
-      users.groups.graphite.gid = config.ids.gids.graphite;
-    })
-  ];
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7dd0f23df658..5bed06157ae3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -112,7 +112,6 @@ in
   gocd-server = handleTest ./gocd-server.nix {};
   google-oslogin = handleTest ./google-oslogin {};
   grafana = handleTest ./grafana.nix {};
-  graphite = handleTest ./graphite.nix {};
   graylog = handleTest ./graylog.nix {};
   gvisor = handleTest ./gvisor.nix {};
   hadoop.hdfs = handleTestOn [ "x86_64-linux" ] ./hadoop/hdfs.nix {};
diff --git a/nixos/tests/graphite.nix b/nixos/tests/graphite.nix
deleted file mode 100644
index ba3c73bb878d..000000000000
--- a/nixos/tests/graphite.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-import ./make-test-python.nix ({ pkgs, ... } :
-{
-  name = "graphite";
-  meta = {
-    # Fails on dependency `python-2.7-Twisted`'s test suite
-    # complaining `ImportError: No module named zope.interface`.
-    broken = true;
-  };
-  nodes = {
-    one =
-      { ... }: {
-        virtualisation.memorySize = 1024;
-        time.timeZone = "UTC";
-        services.graphite = {
-          web.enable = true;
-          api = {
-            enable = true;
-            port = 8082;
-            finders = [ pkgs.python27Packages.influxgraph ];
-          };
-          carbon.enableCache = true;
-          seyren.enable = true;
-          pager.enable = true;
-          beacon.enable = true;
-        };
-      };
-  };
-
-  testScript = ''
-    start_all()
-    one.wait_for_unit("default.target")
-    one.wait_for_unit("graphiteWeb.service")
-    one.wait_for_unit("graphiteApi.service")
-    one.wait_for_unit("graphitePager.service")
-    one.wait_for_unit("graphite-beacon.service")
-    one.wait_for_unit("carbonCache.service")
-    one.wait_for_unit("seyren.service")
-    # The services above are of type "simple". systemd considers them active immediately
-    # even if they're still in preStart (which takes quite long for graphiteWeb).
-    # Wait for ports to open so we're sure the services are up and listening.
-    one.wait_for_open_port(8080)
-    one.wait_for_open_port(2003)
-    one.succeed('echo "foo 1 `date +%s`" | nc -N localhost 2003')
-    one.wait_until_succeeds("curl 'http://localhost:8080/metrics/find/?query=foo&format=treejson' --silent | grep foo >&2")
-  '';
-})
diff --git a/pkgs/development/python-modules/django/1_8.nix b/pkgs/development/python-modules/django/1_8.nix
deleted file mode 100644
index d575599cbe1d..000000000000
--- a/pkgs/development/python-modules/django/1_8.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ stdenv
-, buildPythonPackage
-, fetchurl
-}:
-
-buildPythonPackage rec {
-  pname = "Django";
-  version = "1.8.19";
-
-  src = fetchurl {
-    url = "http://www.djangoproject.com/m/releases/1.8/${pname}-${version}.tar.gz";
-    sha256 = "0iy0ni9j1rnx9b06ycgbg2dkrf3qid3y2jipk9x28cykz5f4mm1k";
-  };
-
-  # too complicated to setup
-  doCheck = false;
-
-  meta = with stdenv.lib; {
-    description = "A high-level Python Web framework";
-    homepage = https://www.djangoproject.com/;
-    license = licenses.bsd0;
-    knownVulnerabilities = [
-      # The patches were not backported due to Django 1.8 having reached EOL
-      https://www.djangoproject.com/weblog/2018/aug/01/security-releases/
-      https://www.djangoproject.com/weblog/2019/jan/04/security-releases/
-      https://www.djangoproject.com/weblog/2019/feb/11/security-releases/
-      https://www.djangoproject.com/weblog/2019/jun/03/security-releases/
-      https://www.djangoproject.com/weblog/2019/jul/01/security-releases/
-    ];
-  };
-
-}
diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
deleted file mode 100644
index 88e3118d4561..000000000000
--- a/pkgs/development/python-modules/graphite-web/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ stdenv, buildPythonPackage, fetchPypi, isPy3k, which
-, django, django_tagging, whisper, pycairo, cairocffi, ldap, memcached, pytz, urllib3, scandir
-}:
-if django.version != "1.8.19"
-|| django_tagging.version != "0.4.3"
-then throw "graphite-web should be build with django_1_8 and django_tagging_0_4_3"
-else buildPythonPackage rec {
-  pname = "graphite-web";
-  version = "1.1.6";
-
-  disabled = isPy3k;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "f4c293008ad588456397cd125cdad7f47f4bab5b6dd82b5fb69f5467e7346a2a";
-  };
-
-  propagatedBuildInputs = [
-    django django_tagging whisper pycairo cairocffi
-    ldap memcached pytz urllib3 scandir
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/run-graphite-devel-server.py \
-      --prefix PATH : ${which}/bin
-  '';
-
-  preConfigure = ''
-    # graphite is configured by storing a local_settings.py file inside the
-    # graphite python package. Since that package is stored in the immutable
-    # Nix store we can't modify it. So how do we configure graphite?
-    #
-    # First of all we rename "graphite.local_settings" to
-    # "graphite_local_settings" so that the settings are not looked up in the
-    # graphite package anymore. Secondly we place a directory containing a
-    # graphite_local_settings.py on the PYTHONPATH in the graphite module
-    # <nixpkgs/nixos/modules/services/monitoring/graphite.nix>.
-    substituteInPlace webapp/graphite/settings.py \
-      --replace "graphite.local_settings" " graphite_local_settings"
-
-    substituteInPlace webapp/graphite/settings.py \
-      --replace "join(WEBAPP_DIR, 'content')" "join('$out', 'webapp', 'content')"
-  '';
-
-  # error: invalid command 'test'
-  doCheck = false;
-
-  meta = with stdenv.lib; {
-    homepage = http://graphite.wikidot.com/;
-    description = "Enterprise scalable realtime graphing";
-    maintainers = with maintainers; [ offline basvandijk ];
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/development/python-modules/waitress-django/default.nix b/pkgs/development/python-modules/waitress-django/default.nix
deleted file mode 100644
index 6b3ca778ead1..000000000000
--- a/pkgs/development/python-modules/waitress-django/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ buildPythonPackage, django_1_8, waitress }:
-
-buildPythonPackage {
-  pname = "waitress-django";
-  version = "0.0.0";
-
-  src = ./.;
-  pythonPath = [ django_1_8 waitress ];
-  doCheck = false;
-  meta.description = "A waitress WSGI server serving django";
-}
diff --git a/pkgs/development/python-modules/waitress-django/setup.py b/pkgs/development/python-modules/waitress-django/setup.py
deleted file mode 100644
index 07f7b326fdaf..000000000000
--- a/pkgs/development/python-modules/waitress-django/setup.py
+++ /dev/null
@@ -1,12 +0,0 @@
-#!/usr/bin/env python
-
-from distutils.core import setup
-
-setup( name         = "waitress-django"
-     , version      = "0.0.0"
-     , description  = "A waitress WSGI server serving django"
-     , author       = "Bas van Dijk"
-     , author_email = "v.dijk.bas@gmail.com"
-     , package_dir  = {"" : "src"}
-     , scripts      = ["src/waitress-serve-django"]
-     )
diff --git a/pkgs/development/python-modules/waitress-django/src/waitress-serve-django b/pkgs/development/python-modules/waitress-django/src/waitress-serve-django
deleted file mode 100755
index b710086c22b9..000000000000
--- a/pkgs/development/python-modules/waitress-django/src/waitress-serve-django
+++ /dev/null
@@ -1,14 +0,0 @@
-#!/usr/bin/env python
-import sys
-from waitress import serve
-from waitress.adjustments import Adjustments
-import django
-from django.core.handlers.wsgi import WSGIHandler
-from django.contrib.staticfiles.handlers import StaticFilesHandler
-
-if __name__ == "__main__":
-  kw, args = Adjustments.parse_args(sys.argv[1:])
-  django.setup()
-  # These arguments are specific to the runner, not waitress itself.
-  del kw['call'], kw['help']
-  serve(StaticFilesHandler(WSGIHandler()), **kw)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee2eaffbb0bf..a916b34d8b8b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3325,8 +3325,6 @@ in {
 
   django_2_2 = callPackage ../development/python-modules/django/2_2.nix { };
 
-  django_1_8 = callPackage ../development/python-modules/django/1_8.nix { };
-
   django-allauth = callPackage ../development/python-modules/django-allauth { };
 
   django-anymail = callPackage ../development/python-modules/django-anymail {};
@@ -3407,20 +3405,6 @@ in {
 
   django_tagging = callPackage ../development/python-modules/django_tagging { };
 
-  django_tagging_0_4_3 = if
-       self.django.version != "1.8.19"
-  then throw "django_tagging_0_4_3 should be build with django_1_8"
-  else (callPackage ../development/python-modules/django_tagging {}).overrideAttrs (attrs: rec {
-    pname = "django-tagging";
-    version = "0.4.3";
-
-    src = fetchPypi {
-      inherit pname version;
-      sha256 = "0617azpmp6jpg3d88v2ir97qrc9aqcs2s9gyvv9bgf2cp55khxhs";
-    };
-    propagatedBuildInputs = with self; [ django ];
-  });
-
   django_classytags = callPackage ../development/python-modules/django_classytags { };
 
   # This package may need an older version of Django.
@@ -6223,8 +6207,6 @@ in {
 
   waitress = callPackage ../development/python-modules/waitress { };
 
-  waitress-django = callPackage ../development/python-modules/waitress-django { };
-
   web = callPackage ../development/python-modules/web { };
 
   webob = callPackage ../development/python-modules/webob { };
@@ -6374,8 +6356,6 @@ in {
 
   veryprettytable = callPackage ../development/python-modules/veryprettytable { };
 
-  graphite-web = callPackage ../development/python-modules/graphite-web { };
-
   graphite_api = callPackage ../development/python-modules/graphite-api { };
 
   graphite_beacon = callPackage ../development/python-modules/graphite_beacon { };
