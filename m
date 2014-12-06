From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] sal: add redis and graphite modules, fix a few things
Date: Sat, 06 Dec 2014 17:48:06 +0000
Message-ID: <5246.patch.97336822449a@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246/commits/97336822449aed052923525c7523dbb5f857dc27
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/redis.nix    | 232 --------
 .../modules/services/monitoring/graphite.nix  | 552 -----------------
 services/databases/redis.nix                  | 230 +++++++
 services/module-list.nix                      |   2 +
 services/monitoring/graphite.nix              | 560 ++++++++++++++++++
 services/process-managers/supervisor/test.nix |   2 +
 services/services.nix                         |  21 +
 7 files changed, 815 insertions(+), 784 deletions(-)
 delete mode 100644 nixos/modules/services/databases/redis.nix
 delete mode 100644 nixos/modules/services/monitoring/graphite.nix
 create mode 100644 services/databases/redis.nix
 create mode 100644 services/monitoring/graphite.nix

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
deleted file mode 100644
index b91c389e90a2..000000000000
--- a/nixos/modules/services/databases/redis.nix
+++ /dev/null
@@ -1,232 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.redis;
-  redisBool = b: if b then "yes" else "no";
-  condOption = name: value: if value != null then "${name} ${toString value}" else "";
-
-  redisConfig = pkgs.writeText "redis.conf" ''
-    pidfile ${cfg.pidFile}
-    port ${toString cfg.port}
-    ${condOption "bind" cfg.bind}
-    ${condOption "unixsocket" cfg.unixSocket}
-    loglevel ${cfg.logLevel}
-    logfile ${cfg.logfile}
-    syslog-enabled ${redisBool cfg.syslog}
-    databases ${toString cfg.databases}
-    ${concatMapStrings (d: "save ${toString (builtins.elemAt d 0)} ${toString (builtins.elemAt d 1)}\n") cfg.save}
-    dbfilename ${cfg.dbFilename}
-    dir ${toString cfg.dbpath}
-    ${if cfg.slaveOf != null then "slaveof ${cfg.slaveOf.ip} ${toString cfg.slaveOf.port}" else ""}
-    ${condOption "masterauth" cfg.masterAuth}
-    ${condOption "requirepass" cfg.requirePass}
-    appendOnly ${redisBool cfg.appendOnly}
-    appendfsync ${cfg.appendFsync}
-    slowlog-log-slower-than ${toString cfg.slowLogLogSlowerThan}
-    slowlog-max-len ${toString cfg.slowLogMaxLen}
-    ${cfg.extraConfig}
-  '';
-in
-{
-
-  ###### interface
-
-  options = {
-
-    services.redis = {
-
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable the Redis server.";
-      };
-
-      package = mkOption {
-        type = types.package;
-        default = pkgs.redis;
-        description = "Which Redis derivation to use.";
-      };
-
-      user = mkOption {
-        type = types.str;
-        default = "redis";
-        description = "User account under which Redis runs.";
-      };
-
-      pidFile = mkOption {
-        type = types.path;
-        default = "/var/lib/redis/redis.pid";
-        description = "";
-      };
-
-      port = mkOption {
-        type = types.int;
-        default = 6379;
-        description = "The port for Redis to listen to.";
-      };
-
-      bind = mkOption {
-        type = with types; nullOr str;
-        default = null; # All interfaces
-        description = "The IP interface to bind to.";
-        example = "127.0.0.1";
-      };
-
-      unixSocket = mkOption {
-        type = with types; nullOr path;
-        default = null;
-        description = "The path to the socket to bind to.";
-        example = "/var/run/redis.sock";
-      };
-
-      logLevel = mkOption {
-        type = types.str;
-        default = "notice"; # debug, verbose, notice, warning
-        example = "debug";
-        description = "Specify the server verbosity level, options: debug, verbose, notice, warning.";
-      };
-
-      logfile = mkOption {
-        type = types.str;
-        default = "/dev/null";
-        description = "Specify the log file name. Also 'stdout' can be used to force Redis to log on the standard output.";
-        example = "/var/log/redis.log";
-      };
-
-      syslog = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Enable logging to the system logger.";
-      };
-
-      databases = mkOption {
-        type = types.int;
-        default = 16;
-        description = "Set the number of databases.";
-      };
-
-      save = mkOption {
-        type = with types; listOf (listOf int);
-        default = [ [900 1] [300 10] [60 10000] ];
-        description = "The schedule in which data is persisted to disk, represented as a list of lists where the first element represent the amount of seconds and the second the number of changes.";
-        example = [ [900 1] [300 10] [60 10000] ];
-      };
-
-      dbFilename = mkOption {
-        type = types.str;
-        default = "dump.rdb";
-        description = "The filename where to dump the DB.";
-      };
-
-      dbpath = mkOption {
-        type = types.path;
-        default = "/var/lib/redis";
-        description = "The DB will be written inside this directory, with the filename specified using the 'dbFilename' configuration.";
-      };
-
-      slaveOf = mkOption {
-        default = null; # { ip, port }
-        description = "An attribute set with two attributes: ip and port to which this redis instance acts as a slave.";
-        example = { ip = "192.168.1.100"; port = 6379; };
-      };
-
-      masterAuth = mkOption {
-        default = null;
-        description = ''If the master is password protected (using the requirePass configuration)
-        it is possible to tell the slave to authenticate before starting the replication synchronization
-        process, otherwise the master will refuse the slave request.
-        (STORED PLAIN TEXT, WORLD-READABLE IN NIX STORE)'';
-      };
-
-      requirePass = mkOption {
-        type = with types; nullOr str;
-        default = null;
-        description = "Password for database (STORED PLAIN TEXT, WORLD-READABLE IN NIX STORE)";
-        example = "letmein!";
-      };
-
-      appendOnly = mkOption {
-        type = types.bool;
-        default = false;
-        description = "By default data is only periodically persisted to disk, enable this option to use an append-only file for improved persistence.";
-      };
-
-      appendOnlyFilename = mkOption {
-        type = types.str;
-        default = "appendonly.aof";
-        description = "Filename for the append-only file (stored inside of dbpath)";
-      };
-
-      appendFsync = mkOption {
-        type = types.str;
-        default = "everysec"; # no, always, everysec
-        description = "How often to fsync the append-only log, options: no, always, everysec.";
-      };
-
-      slowLogLogSlowerThan = mkOption {
-        type = types.int;
-        default = 10000;
-        description = "Log queries whose execution take longer than X in milliseconds.";
-        example = 1000;
-      };
-
-      slowLogMaxLen = mkOption {
-        type = types.int;
-        default = 128;
-        description = "Maximum number of items to keep in slow log.";
-      };
-
-      extraConfig = mkOption {
-        type = types.lines;
-        default = "";
-        description = "Extra configuration options for redis.conf.";
-      };
-    };
-
-  };
-
-
-  ###### implementation
-
-  config = mkIf config.services.redis.enable {
-
-    users.extraUsers.redis =
-      { name = cfg.user;
-        uid = config.ids.uids.redis;
-        description = "Redis database user";
-      };
-
-    environment.systemPackages = [ cfg.package ];
-
-    systemd.services.redis_init =
-      { description = "Redis server initialisation";
-
-        wantedBy = [ "redis.service" ];
-        before = [ "redis.service" ];
-
-        serviceConfig.Type = "oneshot";
-
-        script = ''
-          if ! test -e ${cfg.dbpath}; then
-              install -d -m0700 -o ${cfg.user} ${cfg.dbpath}
-          fi
-        '';
-      };
-
-    systemd.services.redis =
-      { description = "Redis server";
-
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
-
-        serviceConfig = {
-          ExecStart = "${cfg.package}/bin/redis-server ${redisConfig}";
-          User = cfg.user;
-        };
-      };
-
-  };
-
-}
diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
deleted file mode 100644
index bbbbcbccb9be..000000000000
--- a/nixos/modules/services/monitoring/graphite.nix
+++ /dev/null
@@ -1,552 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.graphite;
-  writeTextOrNull = f: t: if t == null then null else pkgs.writeTextDir f t;
-
-  dataDir = cfg.dataDir;
-
-  graphiteApiConfig = pkgs.writeText "graphite-api.yaml" ''
-    time_zone: ${config.time.timeZone}
-    search_index: ${dataDir}/index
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
-    --nodaemon --syslog --prefix=${name} --pidfile ${dataDir}/${name}.pid ${name}
-  '';
-  carbonEnv = {
-    PYTHONPATH = "${pkgs.python27Packages.carbon}/lib/python2.7/site-packages";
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
-        type = types.uniq types.bool;
-      };
-
-      host = mkOption {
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
-          <link xlink:href="http://graphite-api.readthedocs.org/en/latest/"/>
-        '';
-        default = false;
-        type = types.uniq types.bool;
-      };
-
-      finders = mkOption {
-        description = "List of finder plugins to load.";
-        default = [];
-        example = [ pkgs.python27Packages.graphite_influxdb ];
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
-      host = mkOption {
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
-        example = literalExample ''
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
-        type = types.str;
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
-        type = types.uniq types.bool;
-      };
-
-      storageAggregation = mkOption {
-        description = "Defines how to aggregate data to lower-precision retentions.";
-        default = null;
-        type = types.uniq (types.nullOr types.string);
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
-        type = types.uniq (types.nullOr types.string);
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
-        type = types.uniq (types.nullOr types.string);
-        example = "^some\.noisy\.metric\.prefix\..*";
-      };
-
-      whitelist = mkOption {
-        description = "Only metrics received which match one of the experssions will be persisted.";
-        default = null;
-        type = types.uniq (types.nullOr types.string);
-        example = ".*";
-      };
-
-      rewriteRules = mkOption {
-        description = ''
-          Regular expression patterns that can be used to rewrite metric names
-          in a search and replace fashion.
-        '';
-        default = null;
-        type = types.uniq (types.nullOr types.string);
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
-        type = types.uniq types.bool;
-      };
-
-      relayRules = mkOption {
-        description = "Relay rules are used to send certain metrics to a certain backend.";
-        default = null;
-        type = types.uniq (types.nullOr types.string);
-        example = ''
-          [example]
-          pattern = ^mydata\.foo\..+
-          servers = 10.1.2.3, 10.1.2.4:2004, myserver.mydomain.com
-        '';
-      };
-
-      enableAggregator = mkOption {
-        description = "Whether to enable carbon agregator, the carbon buffering service.";
-        default = false;
-        type = types.uniq types.bool;
-      };
-
-      aggregationRules = mkOption {
-        description = "Defines if and how received metrics will be agregated.";
-        default = null;
-        type = types.uniq (types.nullOr types.string);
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
-        type = types.uniq types.bool;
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
-        default = "http://${cfg.web.host}:${toString cfg.web.port}";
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
-        type = types.uniq types.bool;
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
-        default = "http://${cfg.web.host}:${toString cfg.web.port}";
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
-        example = literalExample ''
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
-  };
-
-  ###### implementation
-
-  config = mkMerge [
-    (mkIf cfg.carbon.enableCache {
-      systemd.services.carbonCache = {
-        description = "Graphite Data Storage Backend";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network-interfaces.target" ];
-        environment = carbonEnv;
-        serviceConfig = {
-          ExecStart = "${pkgs.twisted}/bin/twistd ${carbonOpts "carbon-cache"}";
-          User = "graphite";
-          Group = "graphite";
-          PermissionsStartOnly = true;
-        };
-        preStart = ''
-          mkdir -p ${cfg.dataDir}/whisper
-          chmod 0700 ${cfg.dataDir}/whisper
-          chown -R graphite:graphite ${cfg.dataDir}
-        '';
-      };
-    })
-
-    (mkIf cfg.carbon.enableAggregator {
-      systemd.services.carbonAggregator = {
-        enable = cfg.carbon.enableAggregator;
-        description = "Carbon Data Aggregator";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network-interfaces.target" ];
-        environment = carbonEnv;
-        serviceConfig = {
-          ExecStart = "${pkgs.twisted}/bin/twistd ${carbonOpts "carbon-aggregator"}";
-          User = "graphite";
-          Group = "graphite";
-        };
-      };
-    })
-
-    (mkIf cfg.carbon.enableRelay {
-      systemd.services.carbonRelay = {
-        description = "Carbon Data Relay";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network-interfaces.target" ];
-        environment = carbonEnv;
-        serviceConfig = {
-          ExecStart = "${pkgs.twisted}/bin/twistd ${carbonOpts "carbon-relay"}";
-          User = "graphite";
-          Group = "graphite";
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
-    (mkIf cfg.web.enable {
-      systemd.services.graphiteWeb = {
-        description = "Graphite Web Interface";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network-interfaces.target" ];
-        path = [ pkgs.perl ];
-        environment = {
-          PYTHONPATH = "${pkgs.python27Packages.graphite_web}/lib/python2.7/site-packages";
-          DJANGO_SETTINGS_MODULE = "graphite.settings";
-          GRAPHITE_CONF_DIR = configDir;
-          GRAPHITE_STORAGE_DIR = dataDir;
-        };
-        serviceConfig = {
-          ExecStart = ''
-            ${pkgs.python27Packages.waitress}/bin/waitress-serve \
-            --host=${cfg.web.host} --port=${toString cfg.web.port} \
-            --call django.core.handlers.wsgi:WSGIHandler'';
-          User = "graphite";
-          Group = "graphite";
-          PermissionsStartOnly = true;
-        };
-        preStart = ''
-          if ! test -e ${dataDir}/db-created; then
-            mkdir -p ${dataDir}/{whisper/,log/webapp/}
-            chmod 0700 ${dataDir}/{whisper/,log/webapp/}
-
-            # populate database
-            ${pkgs.python27Packages.graphite_web}/bin/manage-graphite.py syncdb --noinput
-
-            # create index
-            ${pkgs.python27Packages.graphite_web}/bin/build-index.sh
-
-            touch ${dataDir}/db-created
-
-            chown -R graphite:graphite ${cfg.dataDir}
-          fi
-        '';
-      };
-
-      environment.systemPackages = [ pkgs.python27Packages.graphite_web ];
-    })
-
-    (mkIf cfg.api.enable {
-      systemd.services.graphiteApi = {
-        description = "Graphite Api Interface";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network-interfaces.target" ];
-        environment = {
-          PYTHONPATH =
-            "${cfg.api.package}/lib/python2.7/site-packages:" +
-            concatMapStringsSep ":" (f: f + "/lib/python2.7/site-packages") cfg.api.finders;
-          GRAPHITE_API_CONFIG = graphiteApiConfig;
-          LD_LIBRARY_PATH = "${pkgs.cairo}/lib";
-        };
-        serviceConfig = {
-          ExecStart = ''
-            ${pkgs.python27Packages.waitress}/bin/waitress-serve \
-            --host=${cfg.api.host} --port=${toString cfg.api.port} \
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
-            touch ${dataDir}/db-created
-
-            chown -R graphite:graphite ${cfg.dataDir}
-          fi
-        '';
-      };
-    })
-
-    (mkIf cfg.seyren.enable {
-      systemd.services.seyren = {
-        description = "Graphite Alerting Dashboard";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network-interfaces.target" "mongodb.service" ];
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
-            chown -R graphite:graphite ${dataDir}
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
-        after = [ "network-interfaces.target" "redis.service" ];
-        environment = {
-          REDIS_URL = cfg.pager.redisUrl;
-          GRAPHITE_URL = cfg.pager.graphiteUrl;
-        };
-        serviceConfig = {
-          ExecStart = "${pkgs.pythonPackages.graphite_pager}/bin/graphite-pager --config ${pagerConfig}";
-          User = "graphite";
-          Group = "graphite";
-        };
-      };
-
-      services.redis.enable = mkDefault true;
-
-      environment.systemPackages = [ pkgs.pythonPackages.graphite_pager ];
-    })
-
-    (mkIf (
-      cfg.carbon.enableCache || cfg.carbon.enableAggregator || cfg.carbon.enableRelay ||
-      cfg.web.enable || cfg.api.enable ||
-      cfg.seyren.enable || cfg.pager.enable
-     ) {
-      users.extraUsers = singleton {
-        name = "graphite";
-        uid = config.ids.uids.graphite;
-        description = "Graphite daemon user";
-        home = dataDir;
-      };
-      users.extraGroups.graphite.gid = config.ids.gids.graphite;
-    })
-  ];
-}
diff --git a/services/databases/redis.nix b/services/databases/redis.nix
new file mode 100644
index 000000000000..d9140268694b
--- /dev/null
+++ b/services/databases/redis.nix
@@ -0,0 +1,230 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.redis;
+  redisBool = b: if b then "yes" else "no";
+  condOption = name: value: if value != null then "${name} ${toString value}" else "";
+
+  redisConfig = pkgs.writeText "redis.conf" ''
+    pidfile ${cfg.pidFile}
+    port ${toString cfg.port}
+    ${condOption "bind" cfg.bind}
+    ${condOption "unixsocket" cfg.unixSocket}
+    loglevel ${cfg.logLevel}
+    syslog-enabled ${redisBool cfg.syslog}
+    databases ${toString cfg.databases}
+    ${concatMapStrings (d: "save ${toString (builtins.elemAt d 0)} ${toString (builtins.elemAt d 1)}\n") cfg.save}
+    dbfilename ${cfg.dbFilename}
+    dir ${toString cfg.dbpath}
+    ${if cfg.slaveOf != null then "slaveof ${cfg.slaveOf.ip} ${toString cfg.slaveOf.port}" else ""}
+    ${condOption "masterauth" cfg.masterAuth}
+    ${condOption "requirepass" cfg.requirePass}
+    appendOnly ${redisBool cfg.appendOnly}
+    appendfsync ${cfg.appendFsync}
+    slowlog-log-slower-than ${toString cfg.slowLogLogSlowerThan}
+    slowlog-max-len ${toString cfg.slowLogMaxLen}
+    ${cfg.extraConfig}
+  '';
+in
+{
+
+  ###### interface
+
+  options = {
+
+    services.redis = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to enable the Redis server.";
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.redis;
+        description = "Which Redis derivation to use.";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "redis";
+        description = "User account under which Redis runs.";
+      };
+
+      pidFile = mkOption {
+        type = types.path;
+        default = config.sal.dataContainerPaths.redis-run;
+        description = "";
+      };
+
+      port = mkOption {
+        type = types.int;
+        default = 6379;
+        description = "The port for Redis to listen to.";
+      };
+
+      bind = mkOption {
+        type = with types; nullOr str;
+        default = null; # All interfaces
+        description = "The IP interface to bind to.";
+        example = "127.0.0.1";
+      };
+
+      unixSocket = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        description = "The path to the socket to bind to.";
+        example = "/var/run/redis.sock";
+      };
+
+      logLevel = mkOption {
+        type = types.str;
+        default = "notice"; # debug, verbose, notice, warning
+        example = "debug";
+        description = "Specify the server verbosity level, options: debug, verbose, notice, warning.";
+      };
+
+      logfile = mkOption {
+        type = types.str;
+        default = "/dev/null";
+        description = "Specify the log file name. Also 'stdout' can be used to force Redis to log on the standard output.";
+        example = "/var/log/redis.log";
+      };
+
+      syslog = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable logging to the system logger.";
+      };
+
+      databases = mkOption {
+        type = types.int;
+        default = 16;
+        description = "Set the number of databases.";
+      };
+
+      save = mkOption {
+        type = with types; listOf (listOf int);
+        default = [ [900 1] [300 10] [60 10000] ];
+        description = "The schedule in which data is persisted to disk, represented as a list of lists where the first element represent the amount of seconds and the second the number of changes.";
+        example = [ [900 1] [300 10] [60 10000] ];
+      };
+
+      dbFilename = mkOption {
+        type = types.str;
+        default = "dump.rdb";
+        description = "The filename where to dump the DB.";
+      };
+
+      dbpath = mkOption {
+        type = types.path;
+        default = config.sal.dataContainerPaths.redis;
+        description = "The DB will be written inside this directory, with the filename specified using the 'dbFilename' configuration.";
+      };
+
+      slaveOf = mkOption {
+        default = null; # { ip, port }
+        description = "An attribute set with two attributes: ip and port to which this redis instance acts as a slave.";
+        example = { ip = "192.168.1.100"; port = 6379; };
+      };
+
+      masterAuth = mkOption {
+        default = null;
+        description = ''If the master is password protected (using the requirePass configuration)
+        it is possible to tell the slave to authenticate before starting the replication synchronization
+        process, otherwise the master will refuse the slave request.
+        (STORED PLAIN TEXT, WORLD-READABLE IN NIX STORE)'';
+      };
+
+      requirePass = mkOption {
+        type = with types; nullOr str;
+        default = null;
+        description = "Password for database (STORED PLAIN TEXT, WORLD-READABLE IN NIX STORE)";
+        example = "letmein!";
+      };
+
+      appendOnly = mkOption {
+        type = types.bool;
+        default = false;
+        description = "By default data is only periodically persisted to disk, enable this option to use an append-only file for improved persistence.";
+      };
+
+      appendOnlyFilename = mkOption {
+        type = types.str;
+        default = "appendonly.aof";
+        description = "Filename for the append-only file (stored inside of dbpath)";
+      };
+
+      appendFsync = mkOption {
+        type = types.str;
+        default = "everysec"; # no, always, everysec
+        description = "How often to fsync the append-only log, options: no, always, everysec.";
+      };
+
+      slowLogLogSlowerThan = mkOption {
+        type = types.int;
+        default = 10000;
+        description = "Log queries whose execution take longer than X in milliseconds.";
+        example = 1000;
+      };
+
+      slowLogMaxLen = mkOption {
+        type = types.int;
+        default = 128;
+        description = "Maximum number of items to keep in slow log.";
+      };
+
+      extraConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = "Extra configuration options for redis.conf.";
+      };
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = mkIf config.services.redis.enable {
+
+    users.extraUsers.redis =
+      { name = cfg.user;
+        uid = config.ids.uids.redis;
+        description = "Redis database user";
+      };
+
+    environment.systemPackages = [ cfg.package ];
+
+    sal.services.redis =
+      { description = "Redis server";
+        platforms = package.meta.platforms;
+
+        requires = {
+          networking = true;
+          ports = [ cfg.port ];
+          dataContainers = ["redis" "redis-run"];
+        };
+
+        start.command =
+          "${cfg.package}/bin/redis-server ${redisConfig}";
+        user = cfg.user;
+      };
+
+    sal.dataContainers.redis = {
+      type = "db";
+      mode = "0770";
+      user = cfg.user;
+    };
+
+    sal.dataContainers.redis-run = {
+      type = "run";
+      mode = "0770";
+      user = cfg.user;
+    };
+  };
+
+}
diff --git a/services/module-list.nix b/services/module-list.nix
index 834f4675b675..6dc5489fdcc3 100644
--- a/services/module-list.nix
+++ b/services/module-list.nix
@@ -3,7 +3,9 @@
   ./databases/mongodb.nix
   ./databases/influxdb.nix
   ./databases/postgresql.nix
+  ./databases/redis.nix
   ./logging/logstash.nix
+  ./monitoring/graphite.nix
   ./search/elasticsearch.nix
   ./web-servers/nginx/default.nix
 ]
diff --git a/services/monitoring/graphite.nix b/services/monitoring/graphite.nix
new file mode 100644
index 000000000000..2e3af3ddcf64
--- /dev/null
+++ b/services/monitoring/graphite.nix
@@ -0,0 +1,560 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.graphite;
+  pm = config.sal.processManager;
+  writeTextOrNull = f: t: if t == null then null else pkgs.writeTextDir f t;
+
+  dataDir = cfg.dataDir;
+
+  graphiteApiConfig = pkgs.writeText "graphite-api.yaml" ''
+    time_zone: ${config.sal.timeZone}
+    search_index: ${dataDir}/index
+    ${optionalString (cfg.api.finders != []) ''finders:''}
+    ${concatMapStringsSep "\n" (f: "  - " + f.moduleName) cfg.api.finders}
+    ${optionalString (cfg.api.functions != []) ''functions:''}
+    ${concatMapStringsSep "\n" (f: "  - " + f) cfg.api.functions}
+    ${cfg.api.extraConfig}
+  '';
+
+  seyrenConfig = {
+    SEYREN_URL = cfg.seyren.seyrenUrl;
+    MONGO_URL = cfg.seyren.mongoUrl;
+    GRAPHITE_URL = cfg.seyren.graphiteUrl;
+  } // cfg.seyren.extraConfig;
+
+  pagerConfig = pkgs.writeText "alarms.yaml" cfg.pager.alerts;
+
+  configDir = pkgs.buildEnv {
+    name = "graphite-config";
+    paths = lists.filter (el: el != null) [
+      (writeTextOrNull "carbon.conf" cfg.carbon.config)
+      (writeTextOrNull "storage-aggregation.conf" cfg.carbon.storageAggregation)
+      (writeTextOrNull "storage-schemas.conf" cfg.carbon.storageSchemas)
+      (writeTextOrNull "blacklist.conf" cfg.carbon.blacklist)
+      (writeTextOrNull "whitelist.conf" cfg.carbon.whitelist)
+      (writeTextOrNull "rewrite-rules.conf" cfg.carbon.rewriteRules)
+      (writeTextOrNull "relay-rules.conf" cfg.carbon.relayRules)
+      (writeTextOrNull "aggregation-rules.conf" cfg.carbon.aggregationRules)
+    ];
+  };
+
+  carbonOpts = name: with config.ids; ''
+    --nodaemon --syslog --prefix=${name} --pidfile ${dataDir}/${name}.pid ${name}
+  '';
+  carbonEnv = {
+    PYTHONPATH = "${pkgs.python27Packages.carbon}/lib/python2.7/site-packages";
+    GRAPHITE_ROOT = dataDir;
+    GRAPHITE_CONF_DIR = configDir;
+    GRAPHITE_STORAGE_DIR = dataDir;
+  };
+
+in {
+
+  ###### interface
+
+  options.services.graphite = {
+    dataDir = mkOption {
+      type = types.path;
+      default = config.sal.dataContainerPaths.graphite;
+      description = ''
+        Data directory for graphite.
+      '';
+    };
+
+    web = {
+      enable = mkOption {
+        description = "Whether to enable graphite web frontend.";
+        default = false;
+        type = types.uniq types.bool;
+      };
+
+      host = mkOption {
+        description = "Graphite web frontend listen address.";
+        default = "127.0.0.1";
+        type = types.str;
+      };
+
+      port = mkOption {
+        description = "Graphite web frontend port.";
+        default = 8080;
+        type = types.int;
+      };
+    };
+
+    api = {
+      enable = mkOption {
+        description = ''
+          Whether to enable graphite api. Graphite api is lightweight alternative
+          to graphite web, with api and without dashboard. It's advised to use
+          grafana as alternative dashboard and influxdb as alternative to
+          graphite carbon.
+
+          For more information visit
+          <link xlink:href="http://graphite-api.readthedocs.org/en/latest/"/>
+        '';
+        default = false;
+        type = types.uniq types.bool;
+      };
+
+      finders = mkOption {
+        description = "List of finder plugins to load.";
+        default = [];
+        example = [ pkgs.python27Packages.graphite_influxdb ];
+        type = types.listOf types.package;
+      };
+
+      functions = mkOption {
+        description = "List of functions to load.";
+        default = [
+          "graphite_api.functions.SeriesFunctions"
+          "graphite_api.functions.PieFunctions"
+        ];
+        type = types.listOf types.str;
+      };
+
+      host = mkOption {
+        description = "Graphite web service listen address.";
+        default = "127.0.0.1";
+        type = types.str;
+      };
+
+      port = mkOption {
+        description = "Graphite api service port.";
+        default = 8080;
+        type = types.int;
+      };
+
+      package = mkOption {
+        description = "Package to use for graphite api.";
+        default = pkgs.python27Packages.graphite_api;
+        type = types.package;
+      };
+
+      extraConfig = mkOption {
+        description = "Extra configuration for graphite api.";
+        default = ''
+          whisper:
+            directories:
+                - ${dataDir}/whisper
+        '';
+        example = literalExample ''
+          allowed_origins:
+            - dashboard.example.com
+          cheat_times: true
+          influxdb:
+            host: localhost
+            port: 8086
+            user: influxdb
+            pass: influxdb
+            db: metrics
+          cache:
+            CACHE_TYPE: 'filesystem'
+            CACHE_DIR: '/tmp/graphite-api-cache'
+        '';
+        type = types.str;
+      };
+    };
+
+    carbon = {
+      config = mkOption {
+        description = "Content of carbon configuration file.";
+        default = ''
+          [cache]
+          # Listen on localhost by default for security reasons
+          UDP_RECEIVER_INTERFACE = 127.0.0.1
+          PICKLE_RECEIVER_INTERFACE = 127.0.0.1
+          LINE_RECEIVER_INTERFACE = 127.0.0.1
+          CACHE_QUERY_INTERFACE = 127.0.0.1
+          # Do not log every update
+          LOG_UPDATES = False
+          LOG_CACHE_HITS = False
+        '';
+        type = types.str;
+      };
+
+      enableCache = mkOption {
+        description = "Whether to enable carbon cache, the graphite storage daemon.";
+        default = false;
+        type = types.uniq types.bool;
+      };
+
+      storageAggregation = mkOption {
+        description = "Defines how to aggregate data to lower-precision retentions.";
+        default = null;
+        type = types.uniq (types.nullOr types.string);
+        example = ''
+          [all_min]
+          pattern = \.min$
+          xFilesFactor = 0.1
+          aggregationMethod = min
+        '';
+      };
+
+      storageSchemas = mkOption {
+        description = "Defines retention rates for storing metrics.";
+        default = "";
+        type = types.uniq (types.nullOr types.string);
+        example = ''
+          [apache_busyWorkers]
+          pattern = ^servers\.www.*\.workers\.busyWorkers$
+          retentions = 15s:7d,1m:21d,15m:5y
+        '';
+      };
+
+      blacklist = mkOption {
+        description = "Any metrics received which match one of the experssions will be dropped.";
+        default = null;
+        type = types.uniq (types.nullOr types.string);
+        example = "^some\.noisy\.metric\.prefix\..*";
+      };
+
+      whitelist = mkOption {
+        description = "Only metrics received which match one of the experssions will be persisted.";
+        default = null;
+        type = types.uniq (types.nullOr types.string);
+        example = ".*";
+      };
+
+      rewriteRules = mkOption {
+        description = ''
+          Regular expression patterns that can be used to rewrite metric names
+          in a search and replace fashion.
+        '';
+        default = null;
+        type = types.uniq (types.nullOr types.string);
+        example = ''
+          [post]
+          _sum$ =
+          _avg$ =
+        '';
+      };
+
+      enableRelay = mkOption {
+        description = "Whether to enable carbon relay, the carbon replication and sharding service.";
+        default = false;
+        type = types.uniq types.bool;
+      };
+
+      relayRules = mkOption {
+        description = "Relay rules are used to send certain metrics to a certain backend.";
+        default = null;
+        type = types.uniq (types.nullOr types.string);
+        example = ''
+          [example]
+          pattern = ^mydata\.foo\..+
+          servers = 10.1.2.3, 10.1.2.4:2004, myserver.mydomain.com
+        '';
+      };
+
+      enableAggregator = mkOption {
+        description = "Whether to enable carbon agregator, the carbon buffering service.";
+        default = false;
+        type = types.uniq types.bool;
+      };
+
+      aggregationRules = mkOption {
+        description = "Defines if and how received metrics will be agregated.";
+        default = null;
+        type = types.uniq (types.nullOr types.string);
+        example = ''
+          <env>.applications.<app>.all.requests (60) = sum <env>.applications.<app>.*.requests
+          <env>.applications.<app>.all.latency (60) = avg <env>.applications.<app>.*.latency
+        '';
+      };
+    };
+
+    seyren = {
+      enable = mkOption {
+        description = "Whether to enable seyren service.";
+        default = false;
+        type = types.uniq types.bool;
+      };
+
+      port = mkOption {
+        description = "Seyren listening port.";
+        default = 8081;
+        type = types.int;
+      };
+
+      seyrenUrl = mkOption {
+        default = "http://localhost:${toString cfg.seyren.port}/";
+        description = "Host where seyren is accessible.";
+        type = types.str;
+      };
+
+      graphiteUrl = mkOption {
+        default = "http://${cfg.web.host}:${toString cfg.web.port}";
+        description = "Host where graphite service runs.";
+        type = types.str;
+      };
+
+      mongoUrl = mkOption {
+        default = "mongodb://${config.services.mongodb.bind_ip}:27017/seyren";
+        description = "Mongodb connection string.";
+        type = types.str;
+      };
+
+      extraConfig = mkOption {
+        default = {};
+        description = ''
+          Extra seyren configuration. See
+          <link xlink:href='https://github.com/scobal/seyren#config' />
+        '';
+        type = types.attrsOf types.str;
+        example = literalExample ''
+          {
+            GRAPHITE_USERNAME = "user";
+            GRAPHITE_PASSWORD = "pass";
+          }
+        '';
+      };
+    };
+
+    pager = {
+      enable = mkOption {
+        description = ''
+          Whether to enable graphite-pager service. For more information visit
+          <link xlink:href="https://github.com/seatgeek/graphite-pager"/>
+        '';
+        default = false;
+        type = types.uniq types.bool;
+      };
+
+      redisUrl = mkOption {
+        description = "Redis connection string.";
+        default = "redis://localhost:${toString config.services.redis.port}/";
+        type = types.str;
+      };
+
+      graphiteUrl = mkOption {
+        description = "URL to your graphite service.";
+        default = "http://${cfg.web.host}:${toString cfg.web.port}";
+        type = types.str;
+      };
+
+      alerts = mkOption {
+        description = "Alerts configuration for graphite-pager.";
+        default = ''
+          alerts:
+            - target: constantLine(100)
+              warning: 90
+              critical: 200
+              name: Test
+        '';
+        example = literalExample ''
+          pushbullet_key: pushbullet_api_key
+          alerts:
+            - target: stats.seatgeek.app.deal_quality.venue_info_cache.hit
+              warning: .5
+              critical: 1
+              name: Deal quality venue cache hits
+        '';
+        type = types.lines;
+      };
+    };
+  };
+
+  ###### implementation
+
+  config = mkMerge [
+    (mkIf cfg.carbon.enableCache {
+      sal.services.carbonCache = {
+        description = "Graphite Data Storage Backend";
+        platforms = pkgs.python27Packages.carbon.meta.platforms;
+
+        requires = {
+          networking = true;
+          dataContainers = ["graphite"];
+        };
+
+        environment = carbonEnv;
+
+        start.command =
+          "${pkgs.twisted}/bin/twistd ${carbonOpts "carbon-cache"}";
+        user = "graphite";
+        group = "graphite";
+      };
+    })
+
+    (mkIf cfg.carbon.enableAggregator {
+      sal.services.carbonAggregator = {
+        description = "Carbon Data Aggregator";
+        platforms = pkgs.python27Packages.carbon.meta.platforms;
+
+        requires.networking = true;
+
+        environment = carbonEnv;
+        start.command =
+          "${pkgs.twisted}/bin/twistd ${carbonOpts "carbon-aggregator"}";
+        user = "graphite";
+        group = "graphite";
+      };
+    })
+
+    (mkIf cfg.carbon.enableRelay {
+      sal.services.carbonRelay = {
+        description = "Carbon Data Relay";
+        platforms = pkgs.python27Packages.carbon.meta.platforms;
+
+        requires.networking = true;
+
+        environment = carbonEnv;
+        start.command =
+          "${pkgs.twisted}/bin/twistd ${carbonOpts "carbon-relay"}";
+        user = "graphite";
+        group = "graphite";
+      };
+    })
+
+    (mkIf (cfg.carbon.enableCache || cfg.carbon.enableAggregator || cfg.carbon.enableRelay) {
+      environment.systemPackages = [
+        pkgs.pythonPackages.carbon
+      ];
+    })
+
+    (mkIf cfg.web.enable {
+      sal.services.graphiteWeb = {
+        description = "Graphite Web Interface";
+        platforms = pkgs.python27Packages.graphite_web.meta.platforms;
+
+        requires = {
+          networking = true;
+          ports = [ cfg.web.port ];
+          dataContainers = ["graphite"];
+        };
+        path = [ pkgs.perl ];
+        environment = {
+          PYTHONPATH = "${pkgs.python27Packages.graphite_web}/lib/python2.7/site-packages";
+          DJANGO_SETTINGS_MODULE = "graphite.settings";
+          GRAPHITE_CONF_DIR = configDir;
+          GRAPHITE_STORAGE_DIR = dataDir;
+        };
+
+        start.command = ''
+            ${pkgs.python27Packages.waitress}/bin/waitress-serve \
+            --host=${cfg.web.host} --port=${toString cfg.web.port} \
+            --call django.core.handlers.wsgi:WSGIHandler'';
+        user = "graphite";
+        group = "graphite";
+
+        preStart.script = ''
+          if ! test -e ${dataDir}/db-created; then
+            mkdir -p ${dataDir}/{whisper/,log/webapp/}
+
+            # populate database
+            ${pkgs.python27Packages.graphite_web}/bin/manage-graphite.py syncdb --noinput
+
+            # create index
+            ${pkgs.python27Packages.graphite_web}/bin/build-index.sh
+
+            touch ${dataDir}/db-created
+          fi
+        '';
+      };
+
+      environment.systemPackages = [ pkgs.python27Packages.graphite_web ];
+    })
+
+    (mkIf cfg.api.enable {
+      sal.services.graphiteApi = {
+        description = "Graphite Api Interface";
+        platforms = cfg.api.package.meta.platforms;
+
+        requires = {
+          networking = true;
+          ports = [ cfg.api.port ];
+          dataContainers = ["graphite"];
+        };
+
+        environment = {
+          PYTHONPATH =
+            "${cfg.api.package}/lib/python2.7/site-packages:" +
+            concatMapStringsSep ":" (f: f + "/lib/python2.7/site-packages") cfg.api.finders;
+          GRAPHITE_API_CONFIG = graphiteApiConfig;
+          LD_LIBRARY_PATH = "${pkgs.cairo}/lib";
+        };
+        start.command = ''
+          ${pkgs.python27Packages.waitress}/bin/waitress-serve \
+          --host=${cfg.api.host} --port=${toString cfg.api.port} \
+          graphite_api.app:app
+        '';
+        user = "graphite";
+        group = "graphite";
+
+        preStart.script = ''
+          mkdir -p ${dataDir}/cache/
+        '';
+      };
+    })
+
+    (mkIf cfg.seyren.enable {
+      sal.services.seyren = {
+        description = "Graphite Alerting Dashboard";
+        platforms = pkgs.seyren.meta.platforms;
+
+        requires = {
+          networking = true;
+          services = [ "mongodb" ];
+          dataContainers = [ "graphite" ];
+        };
+        environment = seyrenConfig;
+
+        start.command =
+          "${pkgs.seyren}/bin/seyren -httpPort ${toString cfg.seyren.port}";
+        workingDirectory = dataDir;
+        user = "graphite";
+        group = "graphite";
+      };
+
+      services.mongodb.enable = mkIf pm.enableDefaults (mkDefault true);
+    })
+
+    (mkIf cfg.pager.enable {
+      sal.services.graphitePager = {
+        description = "Graphite Pager Alerting Daemon";
+
+        requires = {
+          networking = true;
+          services = [ "redis" ];
+        };
+        environment = {
+          REDIS_URL = cfg.pager.redisUrl;
+          GRAPHITE_URL = cfg.pager.graphiteUrl;
+        };
+
+        start.command =
+          "${pkgs.pythonPackages.graphite_pager}/bin/graphite-pager --config ${pagerConfig}";
+        user = "graphite";
+        group = "graphite";
+      };
+
+      services.redis.enable = mkIf pm.enableDefaults (mkDefault true);
+
+      environment.systemPackages = [ pkgs.pythonPackages.graphite_pager ];
+    })
+
+    (mkIf (
+      cfg.carbon.enableCache || cfg.carbon.enableAggregator || cfg.carbon.enableRelay ||
+      cfg.web.enable || cfg.api.enable ||
+      cfg.seyren.enable || cfg.pager.enable
+     ) {
+      sal.dataContainers.graphite = {
+        type = "lib";
+        mode = "0770";
+        user = "graphite";
+        group = "graphite";
+      };
+
+      users.extraUsers = singleton {
+        name = "graphite";
+        uid = config.ids.uids.graphite;
+        description = "Graphite daemon user";
+        home = dataDir;
+      };
+      users.extraGroups.graphite.gid = config.ids.gids.graphite;
+    })
+  ];
+}
diff --git a/services/process-managers/supervisor/test.nix b/services/process-managers/supervisor/test.nix
index d452351fded4..4b459039a556 100644
--- a/services/process-managers/supervisor/test.nix
+++ b/services/process-managers/supervisor/test.nix
@@ -9,4 +9,6 @@
   services.nginx.enable = true;
   services.logstash.enable = true;
   services.logstash.enableWeb = true;
+  services.graphite.api.enable = true;
+  services.graphite.seyren.enable = true;
 }
diff --git a/services/services.nix b/services/services.nix
index c7ccccc0fbec..bd0cf1bd4a28 100644
--- a/services/services.nix
+++ b/services/services.nix
@@ -54,6 +54,17 @@ in {
       example = "nixos";
     };
 
+    sal.timeZone = mkOption {
+      default = "UTC";
+      type = types.str;
+      example = "America/New_York";
+      description = ''
+        The time zone used when displaying times and dates. See <link
+        xlink:href="https://en.wikipedia.org/wiki/List_of_tz_database_time_zones"/>
+        for a comprehensive list of possible values for this setting.
+      '';
+    };
+
     sal.processManager.name = mkOption {
       type = types.str;
       description = "Name of the process manager.";
@@ -126,9 +137,19 @@ in {
         Extra packages to be put in path.
       '';
     };
+
+    sal.processManager.enableDefaults = mkOption {
+      default = true;
+      type = types.bool;
+      description = ''
+        Whether to enable default services.
+      '';
+    };
   };
 
   config = {
+    sal.timeZone = mkAliasDefinitions (options.time.timeZone or {});
+
     assertions =
       # Check services
       (flatten (mapAttrsToList (n: s:
