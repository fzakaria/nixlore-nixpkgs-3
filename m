From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] sal: add influxdb, logstash & elasticsearch, fix a few things
Date: Sat, 06 Dec 2014 17:48:05 +0000
Message-ID: <5246.patch.3bbd0e4cd2c4@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246/commits/3bbd0e4cd2c437c36c8c7f8d1fff99fa7f1c5b92
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   4 -
 nixos/modules/services/databases/influxdb.nix | 246 -----------------
 nixos/modules/services/logging/logstash.nix   | 159 -----------
 .../modules/services/search/elasticsearch.nix | 154 -----------
 .../services/web-servers/nginx/default.nix    | 116 --------
 nixos/modules/system/boot/sal.nix             |  12 +
 nixos/tests/sal.nix                           |   4 +-
 services/databases/influxdb.nix               | 255 ++++++++++++++++++
 services/logging/logstash.nix                 | 167 ++++++++++++
 services/module-list.nix                      |   4 +
 .../process-managers/supervisor/module.nix    |  11 +-
 services/process-managers/supervisor/test.nix |   6 +-
 services/search/elasticsearch.nix             | 163 +++++++++++
 services/service-config.nix                   | 124 +++------
 services/services.nix                         |  10 +-
 services/web-servers/nginx/default.nix        | 125 +++++++++
 16 files changed, 781 insertions(+), 779 deletions(-)
 delete mode 100644 nixos/modules/services/databases/influxdb.nix
 delete mode 100644 nixos/modules/services/logging/logstash.nix
 delete mode 100644 nixos/modules/services/search/elasticsearch.nix
 delete mode 100644 nixos/modules/services/web-servers/nginx/default.nix
 create mode 100644 services/databases/influxdb.nix
 create mode 100644 services/logging/logstash.nix
 create mode 100644 services/search/elasticsearch.nix
 create mode 100644 services/web-servers/nginx/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 78f196603ceb..7576ef8fd7a7 100755
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -110,7 +110,6 @@
   ./services/databases/couchdb.nix
   ./services/databases/firebird.nix
   ./services/databases/hbase.nix
-  ./services/databases/influxdb.nix
   ./services/databases/memcached.nix
   ./services/databases/monetdb.nix
   ./services/databases/mysql.nix
@@ -151,7 +150,6 @@
   ./services/logging/klogd.nix
   ./services/logging/logcheck.nix
   ./services/logging/logrotate.nix
-  ./services/logging/logstash.nix
   ./services/logging/rsyslogd.nix
   ./services/logging/syslogd.nix
   ./services/logging/syslog-ng.nix
@@ -293,7 +291,6 @@
   ./services/scheduling/chronos.nix
   ./services/scheduling/cron.nix
   ./services/scheduling/fcron.nix
-  ./services/search/elasticsearch.nix
   ./services/search/solr.nix
   ./services/security/clamav.nix
   ./services/security/fail2ban.nix
@@ -319,7 +316,6 @@
   ./services/web-servers/lighttpd/cgit.nix
   ./services/web-servers/lighttpd/default.nix
   ./services/web-servers/lighttpd/gitweb.nix
-  ./services/web-servers/nginx/default.nix
   ./services/web-servers/phpfpm.nix
   ./services/web-servers/tomcat.nix
   ./services/web-servers/varnish/default.nix
diff --git a/nixos/modules/services/databases/influxdb.nix b/nixos/modules/services/databases/influxdb.nix
deleted file mode 100644
index b57ccebae16e..000000000000
--- a/nixos/modules/services/databases/influxdb.nix
+++ /dev/null
@@ -1,246 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.influxdb;
-
-  influxdbConfig = pkgs.writeText "config.toml" ''
-    bind-address = "${cfg.bindAddress}"
-
-    [logging]
-    level  = "info"
-    file   = "stdout"
-
-    [admin]
-    port   = ${toString cfg.adminPort}
-    assets = "${pkgs.influxdb}/share/influxdb/admin"
-
-    [api]
-    port   = ${toString cfg.apiPort}
-    ${cfg.apiExtraConfig}
-
-    [input_plugins]
-      ${cfg.inputPluginsConfig}
-
-    [raft]
-    dir = "${cfg.dataDir}/raft"
-    ${cfg.raftConfig}
-
-    [storage]
-    dir = "${cfg.dataDir}/db"
-    ${cfg.storageConfig}
-
-    [cluster]
-    ${cfg.clusterConfig}
-
-    [sharding]
-      ${cfg.shardingConfig}
-
-    [wal]
-    dir = "${cfg.dataDir}/wal"
-    ${cfg.walConfig}
-
-    ${cfg.extraConfig}
-  '';
-in
-{
-
-  ###### interface
-
-  options = {
-
-    services.influxdb = {
-
-      enable = mkOption {
-        default = false;
-        description = "Whether to enable the influxdb server";
-        type = types.uniq types.bool;
-      };
-
-      package = mkOption {
-        default = pkgs.influxdb;
-        description = "Which influxdb derivation to use";
-        type = types.package;
-      };
-
-      user = mkOption {
-        default = "influxdb";
-        description = "User account under which influxdb runs";
-        type = types.string;
-      };
-
-      group = mkOption {
-        default = "influxdb";
-        description = "Group under which influxdb runs";
-        type = types.string;
-      };
-
-      dataDir = mkOption {
-        default = "/var/db/influxdb";
-        description = "Data directory for influxd data files.";
-        type = types.path;
-      };
-
-      bindAddress = mkOption {
-        default = "127.0.0.1";
-        description = "Address where influxdb listens";
-        type = types.str;
-      };
-
-      adminPort = mkOption {
-        default = 8083;
-        description = "The port where influxdb admin listens";
-        type = types.int;
-      };
-
-      apiPort = mkOption {
-        default = 8086;
-        description = "The port where influxdb api listens";
-        type = types.int;
-      };
-
-      apiExtraConfig = mkOption {
-        default = ''
-          read-timeout = "5s"
-        '';
-        description = "Extra influxdb api configuration";
-        example = ''
-          ssl-port = 8084
-          ssl-cert = /path/to/cert.pem
-          read-timeout = "5s"
-        '';
-        type = types.lines;
-      };
-
-      inputPluginsConfig = mkOption {
-        default = "";
-        description = "Configuration of influxdb extra plugins";
-        example = ''
-          [input_plugins.graphite]
-          enabled = true
-          port = 2003
-          database = "graphite"
-        '';
-      };
-
-      raftConfig = mkOption {
-        default = ''
-          port = 8090
-        '';
-        description = "Influxdb raft configuration";
-        type = types.lines;
-      };
-
-      storageConfig = mkOption {
-        default = ''
-          write-buffer-size = 10000
-        '';
-        description = "Influxdb raft configuration";
-        type = types.lines;
-      };
-
-      clusterConfig = mkOption {
-        default = ''
-          protobuf_port = 8099
-          protobuf_timeout = "2s"
-          protobuf_heartbeat = "200ms"
-          protobuf_min_backoff = "1s"
-          protobuf_max_backoff = "10s"
-
-          write-buffer-size = 10000
-          max-response-buffer-size = 100
-
-          concurrent-shard-query-limit = 10
-        '';
-        description = "Influxdb cluster configuration";
-        type = types.lines;
-      };
-
-      leveldbConfig = mkOption {
-        default = ''
-          max-open-files = 40
-          lru-cache-size = "200m"
-          max-open-shards = 0
-          point-batch-size = 100
-          write-batch-size = 5000000
-        '';
-        description = "Influxdb leveldb configuration";
-        type = types.lines;
-      };
-
-      shardingConfig = mkOption {
-        default = ''
-          replication-factor = 1
-
-          [sharding.short-term]
-          duration = "7d"
-          split = 1
-
-          [sharding.long-term]
-          duration = "30d"
-          split = 1
-        '';
-        description = "Influxdb sharding configuration";
-        type = types.lines;
-      };
-
-      walConfig = mkOption {
-        default = ''
-          flush-after = 1000
-          bookmark-after = 1000
-          index-after = 1000
-          requests-per-logfile = 10000
-        '';
-        description = "Influxdb write-ahead log configuration";
-        type = types.lines;
-      };
-
-      extraConfig = mkOption {
-        default = "";
-        description = "Extra configuration options for influxdb";
-        type = types.string;
-      };
-    };
-
-  };
-
-
-  ###### implementation
-
-  config = mkIf config.services.influxdb.enable {
-
-    systemd.services.influxdb = {
-      description = "InfluxDB Server";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network-interfaces.target" ];
-      serviceConfig = {
-        ExecStart = ''${cfg.package}/bin/influxdb -config "${influxdbConfig}"'';
-        User = "${cfg.user}";
-        Group = "${cfg.group}";
-        PermissionsStartOnly = true;
-      };
-      preStart = ''
-        mkdir -m 0770 -p ${cfg.dataDir}
-        if [ "$(id -u)" = 0 ]; then chown -R ${cfg.user}:${cfg.group} ${cfg.dataDir}; fi
-      '';
-      postStart = mkBefore ''
-        until ${pkgs.curl}/bin/curl -s -o /dev/null 'http://${cfg.bindAddress}:${toString cfg.apiPort}/'; do
-          sleep 1;
-        done
-      '';
-    };
-
-    users.extraUsers = optional (cfg.user == "influxdb") {
-      name = "influxdb";
-      uid = config.ids.uids.influxdb;
-      description = "Influxdb daemon user";
-    };
-
-    users.extraGroups = optional (cfg.group == "influxdb") {
-      name = "influxdb";
-      gid = config.ids.gids.influxdb;
-    };
-  };
-
-}
diff --git a/nixos/modules/services/logging/logstash.nix b/nixos/modules/services/logging/logstash.nix
deleted file mode 100644
index 117ee1c900f5..000000000000
--- a/nixos/modules/services/logging/logstash.nix
+++ /dev/null
@@ -1,159 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.logstash;
-  pluginPath = lib.concatStringsSep ":" cfg.plugins;
-  havePluginPath = lib.length cfg.plugins > 0;
-  ops = lib.optionalString;
-  verbosityFlag = {
-    debug = "--debug";
-    info  = "--verbose";
-    warn  = ""; # intentionally empty
-    error = "--quiet";
-    fatal = "--silent";
-  }."${cfg.logLevel}";
-
-in
-
-{
-  ###### interface
-
-  options = {
-
-    services.logstash = {
-
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable logstash.";
-      };
-
-      package = mkOption {
-        type = types.package;
-        default = pkgs.logstash;
-        example = literalExample "pkgs.logstash";
-        description = "Logstash package to use.";
-      };
-
-      plugins = mkOption {
-        type = types.listOf types.path;
-        default = [ ];
-        example = literalExample "[ pkgs.logstash-contrib ]";
-        description = "The paths to find other logstash plugins in.";
-      };
-
-      logLevel = mkOption {
-        type = types.enum [ "debug" "info" "warn" "error" "fatal" ];
-        default = "warn";
-        description = "Logging verbosity level.";
-      };
-
-      watchdogTimeout = mkOption {
-        type = types.int;
-        default = 10;
-        description = "Set watchdog timeout value in seconds.";
-      };
-
-      filterWorkers = mkOption {
-        type = types.int;
-        default = 1;
-        description = "The quantity of filter workers to run.";
-      };
-
-      enableWeb = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable the logstash web interface.";
-      };
-
-      address = mkOption {
-        type = types.str;
-        default = "0.0.0.0";
-        description = "Address on which to start webserver.";
-      };
-
-      port = mkOption {
-        type = types.str;
-        default = "9292";
-        description = "Port on which to start webserver.";
-      };
-
-      inputConfig = mkOption {
-        type = types.lines;
-        default = ''stdin { type => "example" }'';
-        description = "Logstash input configuration.";
-        example = ''
-          # Read from journal
-          pipe {
-            command => "${pkgs.systemd}/bin/journalctl -f -o json"
-            type => "syslog" codec => json {}
-          }
-        '';
-      };
-
-      filterConfig = mkOption {
-        type = types.lines;
-        default = ''noop {}'';
-        description = "logstash filter configuration.";
-        example = ''
-          if [type] == "syslog" {
-            # Keep only relevant systemd fields
-            # http://www.freedesktop.org/software/systemd/man/systemd.journal-fields.html
-            prune {
-              whitelist_names => [
-                "type", "@timestamp", "@version",
-                "MESSAGE", "PRIORITY", "SYSLOG_FACILITY",
-              ]
-            }
-          }
-        '';
-      };
-
-      outputConfig = mkOption {
-        type = types.lines;
-        default = ''stdout { debug => true debug_format => "json"}'';
-        description = "Logstash output configuration.";
-        example = ''
-          redis { host => "localhost" data_type => "list" key => "logstash" codec => json }
-          elasticsearch { embedded => true }
-        '';
-      };
-
-    };
-  };
-
-
-  ###### implementation
-
-  config = mkIf cfg.enable {
-    systemd.services.logstash = with pkgs; {
-      description = "Logstash Daemon";
-      wantedBy = [ "multi-user.target" ];
-      environment = { JAVA_HOME = jre; };
-      serviceConfig = {
-        ExecStart =
-          "${cfg.package}/bin/logstash agent " +
-          "-w ${toString cfg.filterWorkers} " +
-          ops havePluginPath "--pluginpath ${pluginPath} " +
-          "${verbosityFlag} " +
-          "--watchdog-timeout ${toString cfg.watchdogTimeout} " +
-          "-f ${writeText "logstash.conf" ''
-            input {
-              ${cfg.inputConfig}
-            }
-
-            filter {
-              ${cfg.filterConfig}
-            }
-
-            output {
-              ${cfg.outputConfig}
-            }
-          ''} " +
-          ops cfg.enableWeb "-- web -a ${cfg.address} -p ${cfg.port}";
-      };
-    };
-  };
-}
diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
deleted file mode 100644
index 12f163db463d..000000000000
--- a/nixos/modules/services/search/elasticsearch.nix
+++ /dev/null
@@ -1,154 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.elasticsearch;
-
-  esConfig = ''
-    network.host: ${cfg.host}
-    network.port: ${toString cfg.port}
-    network.tcp.port: ${toString cfg.tcp_port}
-    cluster.name: ${cfg.cluster_name}
-    ${cfg.extraConf}
-  '';
-
-  configDir = pkgs.buildEnv {
-    name = "elasticsearch-config";
-    paths = [
-      (pkgs.writeTextDir "elasticsearch.yml" esConfig)
-      (pkgs.writeTextDir "logging.yml" cfg.logging)
-    ];
-  };
-
-  esPlugins = pkgs.buildEnv {
-    name = "elasticsearch-plugins";
-    paths = cfg.plugins;
-  };
-
-in {
-
-  ###### interface
-
-  options.services.elasticsearch = {
-    enable = mkOption {
-      description = "Whether to enable elasticsearch.";
-      default = false;
-      type = types.uniq types.bool;
-    };
-
-    host = mkOption {
-      description = "Elasticsearch listen address.";
-      default = "127.0.0.1";
-      type = types.str;
-    };
-
-    port = mkOption {
-      description = "Elasticsearch port to listen for HTTP traffic.";
-      default = 9200;
-      type = types.int;
-    };
-
-    tcp_port = mkOption {
-      description = "Elasticsearch port for the node to node communication.";
-      default = 9300;
-      type = types.int;
-    };
-
-    cluster_name = mkOption {
-      description = "Elasticsearch name that identifies your cluster for auto-discovery.";
-      default = "elasticsearch";
-      type = types.str;
-    };
-
-    extraConf = mkOption {
-      description = "Extra configuration for elasticsearch.";
-      default = "";
-      type = types.str;
-      example = ''
-        node.name: "elasticsearch"
-        node.master: true
-        node.data: false
-        index.number_of_shards: 5
-        index.number_of_replicas: 1
-      '';
-    };
-
-    logging = mkOption {
-      description = "Elasticsearch logging configuration.";
-      default = ''
-        rootLogger: INFO, console
-        logger:
-          action: INFO
-          com.amazonaws: WARN
-        appender:
-          console:
-            type: console
-            layout:
-              type: consolePattern
-              conversionPattern: "[%d{ISO8601}][%-5p][%-25c] %m%n"
-      '';
-      type = types.str;
-    };
-
-    dataDir = mkOption {
-      type = types.path;
-      default = "/var/lib/elasticsearch";
-      description = ''
-        Data directory for elasticsearch.
-      '';
-    };
-
-    extraCmdLineOptions = mkOption {
-      description = "Extra command line options for the elasticsearch launcher.";
-      default = [];
-      type = types.listOf types.string;
-      example = [ "-Djava.net.preferIPv4Stack=true" ];
-    };
-
-    plugins = mkOption {
-      description = "Extra elasticsearch plugins";
-      default = [];
-      type = types.listOf types.package;
-    };
-
-  };
-
-  ###### implementation
-
-  config = mkIf cfg.enable {
-    systemd.services.elasticsearch = {
-      description = "Elasticsearch Daemon";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network-interfaces.target" ];
-      environment = { ES_HOME = cfg.dataDir; };
-      serviceConfig = {
-        ExecStart = "${pkgs.elasticsearch}/bin/elasticsearch -Des.path.conf=${configDir} ${toString cfg.extraCmdLineOptions}";
-        User = "elasticsearch";
-        PermissionsStartOnly = true;
-      };
-      preStart = ''
-        mkdir -m 0700 -p ${cfg.dataDir}
-        if [ "$(id -u)" = 0 ]; then chown -R elasticsearch ${cfg.dataDir}; fi
-
-        # Install plugins
-        rm ${cfg.dataDir}/plugins || true
-        ln -s ${esPlugins}/plugins ${cfg.dataDir}/plugins
-      '';
-      postStart = mkBefore ''
-        until ${pkgs.curl}/bin/curl -s -o /dev/null ${cfg.host}:${toString cfg.port}; do
-          sleep 1
-        done
-      '';
-    };
-
-    environment.systemPackages = [ pkgs.elasticsearch ];
-
-    users.extraUsers = singleton {
-      name = "elasticsearch";
-      uid = config.ids.uids.elasticsearch;
-      description = "Elasticsearch daemon user";
-      home = cfg.dataDir;
-    };
-  };
-}
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
deleted file mode 100644
index 7c2d3a42973a..000000000000
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.nginx;
-  nginx = cfg.package;
-  configFile = pkgs.writeText "nginx.conf" ''
-    user ${cfg.user} ${cfg.group};
-    daemon off;
-    ${cfg.config}
-    ${optionalString (cfg.httpConfig != "") ''
-    http {
-      ${cfg.httpConfig}
-    }
-    ''}
-    ${cfg.appendConfig}
-  '';
-in
-
-{
-  options = {
-    services.nginx = {
-      enable = mkOption {
-        default = false;
-        description = "
-          Enable the nginx Web Server.
-        ";
-      };
-
-      package = mkOption {
-        default = pkgs.nginx;
-        type = types.package;
-        description = "
-          Nginx package to use.
-        ";
-      };
-
-      config = mkOption {
-        default = "events {}";
-        description = "
-          Verbatim nginx.conf configuration.
-        ";
-      };
-
-      appendConfig = mkOption {
-        type = types.lines;
-        default = "";
-        description = ''
-          Configuration lines appended to the generated Nginx
-          configuration file. Commonly used by different modules
-          providing http snippets. <option>appendConfig</option>
-          can be specified more than once and it's value will be
-          concatenated (contrary to <option>config</option> which
-          can be set only once).
-        '';
-      };
-
-      httpConfig = mkOption {
-        type = types.lines;
-        default = "";
-        description = "Configuration lines to be appended inside of the http {} block.";
-      };
-
-      stateDir = mkOption {
-        default = "/var/spool/nginx";
-        description = "
-          Directory holding all state for nginx to run.
-        ";
-      };
-
-      user = mkOption {
-        default = "nginx";
-        description = "User account under which nginx runs.";
-      };
-
-      group = mkOption {
-        default = "nginx";
-        description = "Group account under which nginx runs.";
-      };
-
-    };
-
-  };
-
-  config = mkIf cfg.enable {
-    # TODO: test user supplied config file pases syntax test
-
-    systemd.services.nginx = {
-      description = "Nginx Web Server";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      path = [ nginx ];
-      preStart =
-        ''
-        mkdir -p ${cfg.stateDir}/logs
-        chmod 700 ${cfg.stateDir}
-        chown -R ${cfg.user}:${cfg.group} ${cfg.stateDir}
-        '';
-      serviceConfig = {
-        ExecStart = "${nginx}/bin/nginx -c ${configFile} -p ${cfg.stateDir}";
-      };
-    };
-
-    users.extraUsers = optionalAttrs (cfg.user == "nginx") (singleton
-      { name = "nginx";
-        group = cfg.group;
-        uid = config.ids.uids.nginx;
-      });
-
-    users.extraGroups = optionalAttrs (cfg.group == "nginx") (singleton
-      { name = "nginx";
-        gid = config.ids.gids.nginx;
-      });
-  };
-}
diff --git a/nixos/modules/system/boot/sal.nix b/nixos/modules/system/boot/sal.nix
index bc06af45733a..3229b31d764a 100644
--- a/nixos/modules/system/boot/sal.nix
+++ b/nixos/modules/system/boot/sal.nix
@@ -20,6 +20,7 @@ in {
   sal.processManager.envNames = {
     mainPid = "MAINPID";
   };
+  sal.processManager.extraPath = [ pkgs.su ];
 
   systemd.services = mapAttrs (n: s:
     let
@@ -62,7 +63,18 @@ in {
           User = s.user;
           Group = s.group;
           WorkingDirectory = s.workingDirectory;
+          Restart = let
+            restart = remove "changed" s.restart;
+          in
+            if length restart == 0 then "no" else
+            if length restart == 1 then head restart else
+            if contains "success" restart && contains "failure" restart
+            then "allways" else "no";
+          SuccessExitStatus =
+            concatMapStringsSep " " (c: toString c) s.exitCodes;
         };
+
+        restartIfChanged = contains "changed" s.restart;
       }
       (mkIf (s.start.command != "") {
         serviceConfig.ExecStart =
diff --git a/nixos/tests/sal.nix b/nixos/tests/sal.nix
index ffa3cc8a5303..987ea3858492 100644
--- a/nixos/tests/sal.nix
+++ b/nixos/tests/sal.nix
@@ -2,8 +2,6 @@ import ./make-test.nix {
   name = "sal";
 
   machine = { config, pkgs, ... }: {
-    services.postgresql.enable = true;
-    services.postgresql.package = pkgs.postgresql92;
     services.mongodb.enable = true;
     services.mongodb.extraConfig = ''
       nojournal = true
@@ -13,7 +11,7 @@ import ./make-test.nix {
   testScript =
     ''
       startAll;
-      $machine->waitForUnit("mongodb.service");
+      $machine->waitForUnit("elasticsearch.service");
       $machine->shutdown;
     '';
 }
diff --git a/services/databases/influxdb.nix b/services/databases/influxdb.nix
new file mode 100644
index 000000000000..628a05dd97e7
--- /dev/null
+++ b/services/databases/influxdb.nix
@@ -0,0 +1,255 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.influxdb;
+
+  influxdbConfig = pkgs.writeText "config.toml" ''
+    bind-address = "${cfg.bindAddress}"
+
+    [logging]
+    level  = "info"
+    file   = "stdout"
+
+    [admin]
+    port   = ${toString cfg.adminPort}
+    assets = "${pkgs.influxdb}/share/influxdb/admin"
+
+    [api]
+    port   = ${toString cfg.apiPort}
+    ${cfg.apiExtraConfig}
+
+    [input_plugins]
+      ${cfg.inputPluginsConfig}
+
+    [raft]
+    dir = "${cfg.dataDir}/raft"
+    ${cfg.raftConfig}
+
+    [storage]
+    dir = "${cfg.dataDir}/db"
+    ${cfg.storageConfig}
+
+    [cluster]
+    ${cfg.clusterConfig}
+
+    [sharding]
+      ${cfg.shardingConfig}
+
+    [wal]
+    dir = "${cfg.dataDir}/wal"
+    ${cfg.walConfig}
+
+    ${cfg.extraConfig}
+  '';
+in
+{
+
+  ###### interface
+
+  options = {
+
+    services.influxdb = {
+
+      enable = mkOption {
+        default = false;
+        description = "Whether to enable the influxdb server";
+        type = types.uniq types.bool;
+      };
+
+      package = mkOption {
+        default = pkgs.influxdb;
+        description = "Which influxdb derivation to use";
+        type = types.package;
+      };
+
+      user = mkOption {
+        default = "influxdb";
+        description = "User account under which influxdb runs";
+        type = types.string;
+      };
+
+      group = mkOption {
+        default = "influxdb";
+        description = "Group under which influxdb runs";
+        type = types.string;
+      };
+
+      dataDir = mkOption {
+        default = config.sal.dataContainerPaths.influxdb;
+        description = "Data directory for influxd data files.";
+        type = types.path;
+      };
+
+      bindAddress = mkOption {
+        default = "127.0.0.1";
+        description = "Address where influxdb listens";
+        type = types.str;
+      };
+
+      adminPort = mkOption {
+        default = 8083;
+        description = "The port where influxdb admin listens";
+        type = types.int;
+      };
+
+      apiPort = mkOption {
+        default = 8086;
+        description = "The port where influxdb api listens";
+        type = types.int;
+      };
+
+      apiExtraConfig = mkOption {
+        default = ''
+          read-timeout = "5s"
+        '';
+        description = "Extra influxdb api configuration";
+        example = ''
+          ssl-port = 8084
+          ssl-cert = /path/to/cert.pem
+          read-timeout = "5s"
+        '';
+        type = types.lines;
+      };
+
+      inputPluginsConfig = mkOption {
+        default = "";
+        description = "Configuration of influxdb extra plugins";
+        example = ''
+          [input_plugins.graphite]
+          enabled = true
+          port = 2003
+          database = "graphite"
+        '';
+      };
+
+      raftConfig = mkOption {
+        default = ''
+          port = 8090
+        '';
+        description = "Influxdb raft configuration";
+        type = types.lines;
+      };
+
+      storageConfig = mkOption {
+        default = ''
+          write-buffer-size = 10000
+        '';
+        description = "Influxdb raft configuration";
+        type = types.lines;
+      };
+
+      clusterConfig = mkOption {
+        default = ''
+          protobuf_port = 8099
+          protobuf_timeout = "2s"
+          protobuf_heartbeat = "200ms"
+          protobuf_min_backoff = "1s"
+          protobuf_max_backoff = "10s"
+
+          write-buffer-size = 10000
+          max-response-buffer-size = 100
+
+          concurrent-shard-query-limit = 10
+        '';
+        description = "Influxdb cluster configuration";
+        type = types.lines;
+      };
+
+      leveldbConfig = mkOption {
+        default = ''
+          max-open-files = 40
+          lru-cache-size = "200m"
+          max-open-shards = 0
+          point-batch-size = 100
+          write-batch-size = 5000000
+        '';
+        description = "Influxdb leveldb configuration";
+        type = types.lines;
+      };
+
+      shardingConfig = mkOption {
+        default = ''
+          replication-factor = 1
+
+          [sharding.short-term]
+          duration = "7d"
+          split = 1
+
+          [sharding.long-term]
+          duration = "30d"
+          split = 1
+        '';
+        description = "Influxdb sharding configuration";
+        type = types.lines;
+      };
+
+      walConfig = mkOption {
+        default = ''
+          flush-after = 1000
+          bookmark-after = 1000
+          index-after = 1000
+          requests-per-logfile = 10000
+        '';
+        description = "Influxdb write-ahead log configuration";
+        type = types.lines;
+      };
+
+      extraConfig = mkOption {
+        default = "";
+        description = "Extra configuration options for influxdb";
+        type = types.string;
+      };
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = mkIf config.services.influxdb.enable {
+
+    sal.services.influxdb = {
+      inherit (cfg) user group;
+      description = "InfluxDB Server";
+      platforms = pkgs.influxdb.meta.platforms;
+
+      requires = {
+        networking = true;
+        dataContainers = ["influxdb"];
+        ports = [ cfg.apiPort cfg.adminPort ];
+      };
+
+      start.command = ''${cfg.package}/bin/influxdb -config "${influxdbConfig}"'';
+
+      preStart.script = ''
+        if [ "$(id -u)" = 0 ]; then chown -R ${cfg.user}:${cfg.group} ${cfg.dataDir}; fi
+      '';
+      postStart.script = mkBefore ''
+        until ${pkgs.curl}/bin/curl -s -o /dev/null 'http://${cfg.bindAddress}:${toString cfg.apiPort}/'; do
+          sleep 1;
+        done
+      '';
+    };
+
+    sal.dataContainers.influxdb = {
+      description = "PostgreSQL data container";
+      type = "db";
+      mode = "0770";
+      inherit (cfg) user group;
+    };
+
+    users.extraUsers = mkIf (cfg.user == "influxdb") {
+      name = "influxdb";
+      uid = config.ids.uids.influxdb;
+      description = "Influxdb daemon user";
+    };
+
+    users.extraGroups = mkIf (cfg.group == "influxdb") {
+      name = "influxdb";
+      gid = config.ids.gids.influxdb;
+    };
+  };
+
+}
diff --git a/services/logging/logstash.nix b/services/logging/logstash.nix
new file mode 100644
index 000000000000..844a1b1ea977
--- /dev/null
+++ b/services/logging/logstash.nix
@@ -0,0 +1,167 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.logstash;
+  pluginPath = lib.concatStringsSep ":" cfg.plugins;
+  havePluginPath = lib.length cfg.plugins > 0;
+  ops = lib.optionalString;
+  verbosityFlag = {
+    debug = "--debug";
+    info  = "--verbose";
+    warn  = ""; # intentionally empty
+    error = "--quiet";
+    fatal = "--silent";
+  }."${cfg.logLevel}";
+
+  configFile = pkgs.writeText "logstash.conf" ''
+    input {
+      ${cfg.inputConfig}
+    }
+
+    filter {
+      ${cfg.filterConfig}
+    }
+
+    output {
+      ${cfg.outputConfig}
+    }
+  '';
+
+in {
+  ###### interface
+
+  options = {
+
+    services.logstash = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable logstash.";
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.logstash;
+        example = literalExample "pkgs.logstash";
+        description = "Logstash package to use.";
+      };
+
+      plugins = mkOption {
+        type = types.listOf types.path;
+        default = [ ];
+        example = literalExample "[ pkgs.logstash-contrib ]";
+        description = "The paths to find other logstash plugins in.";
+      };
+
+      logLevel = mkOption {
+        type = types.enum [ "debug" "info" "warn" "error" "fatal" ];
+        default = "warn";
+        description = "Logging verbosity level.";
+      };
+
+      watchdogTimeout = mkOption {
+        type = types.int;
+        default = 10;
+        description = "Set watchdog timeout value in seconds.";
+      };
+
+      filterWorkers = mkOption {
+        type = types.int;
+        default = 1;
+        description = "The quantity of filter workers to run.";
+      };
+
+      enableWeb = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable the logstash web interface.";
+      };
+
+      address = mkOption {
+        type = types.str;
+        default = "0.0.0.0";
+        description = "Address on which to start webserver.";
+      };
+
+      port = mkOption {
+        type = types.int;
+        default = 9292;
+        description = "Port on which to start webserver.";
+      };
+
+      inputConfig = mkOption {
+        type = types.lines;
+        default = ''stdin { type => "example" }'';
+        description = "Logstash input configuration.";
+        example = ''
+          # Read from journal
+          pipe {
+            command => "${pkgs.systemd}/bin/journalctl -f -o json"
+            type => "syslog" codec => json {}
+          }
+        '';
+      };
+
+      filterConfig = mkOption {
+        type = types.lines;
+        default = ''noop {}'';
+        description = "logstash filter configuration.";
+        example = ''
+          if [type] == "syslog" {
+            # Keep only relevant systemd fields
+            # http://www.freedesktop.org/software/systemd/man/systemd.journal-fields.html
+            prune {
+              whitelist_names => [
+                "type", "@timestamp", "@version",
+                "MESSAGE", "PRIORITY", "SYSLOG_FACILITY",
+              ]
+            }
+          }
+        '';
+      };
+
+      outputConfig = mkOption {
+        type = types.lines;
+        default = ''stdout { }'';
+        description = "Logstash output configuration.";
+        example = ''
+          redis { host => "localhost" data_type => "list" key => "logstash" codec => json }
+          elasticsearch { embedded => true }
+        '';
+      };
+
+    };
+  };
+
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+    sal.services.logstash = with pkgs; {
+      description = "Logstash Daemon";
+      platforms = cfg.package.meta.platforms;
+
+      requires = {
+        networking = true;
+        ports = optionals cfg.enableWeb [ cfg.port ];
+      };
+
+      environment.JAVA_HOME = jre;
+
+      preStart.script = ''
+        ${cfg.package}/bin/logstash agent --configtest --config ${configFile}
+      '';
+      start.command =
+        "${cfg.package}/bin/logstash agent " +
+        "-w ${toString cfg.filterWorkers} " +
+        ops havePluginPath "--pluginpath ${pluginPath} " +
+        "${verbosityFlag} " +
+        "--watchdog-timeout ${toString cfg.watchdogTimeout} " +
+        "-f ${configFile} " +
+        ops cfg.enableWeb "-- web -a ${cfg.address} -p ${toString cfg.port}";
+    };
+  };
+}
diff --git a/services/module-list.nix b/services/module-list.nix
index 5e2d9a996a47..834f4675b675 100644
--- a/services/module-list.nix
+++ b/services/module-list.nix
@@ -1,5 +1,9 @@
 [
   ./services.nix
   ./databases/mongodb.nix
+  ./databases/influxdb.nix
   ./databases/postgresql.nix
+  ./logging/logstash.nix
+  ./search/elasticsearch.nix
+  ./web-servers/nginx/default.nix
 ]
diff --git a/services/process-managers/supervisor/module.nix b/services/process-managers/supervisor/module.nix
index 11605fc28260..711eadbe623c 100644
--- a/services/process-managers/supervisor/module.nix
+++ b/services/process-managers/supervisor/module.nix
@@ -52,7 +52,7 @@ let
       environment = mkOption {
         description = "Supervisor service environment variables.";
         default = {};
-        type = types.attrsOf types.str;
+        type = types.attrsOf (types.either types.str types.package);
       };
 
       stopsignal = mkOption {
@@ -169,9 +169,6 @@ let
       }
       process_name=${if config.processname!="" then config.processname else "%(program_name)s"}
       ${optionalString (config.directory != null) "directory=${config.directory}"}
-      environment=${
-        concatStringsSep "," (mapAttrsToList (k: v: "${k}=\"${v}\"") config.environment)
-      }
       autostart=${b2s config.autostart}
       autorestart=${if isBool config.autorestart then b2s config.autorestart else config.autorestart}
       stopwaitsecs=${toString config.stopwaitsecs}
@@ -265,6 +262,9 @@ in {
       in (pkgs.writeScript "supervisor-${name}-service" ''
         #!${pkgs.stdenv.shell} -e
 
+        export PATH="${makeSearchPath "bin" service.path}:${makeSearchPath "sbin" service.path}"
+        ${concatStrings (mapAttrsToList (k: v: "export ${k}=\"${v}\"\n") service.environment)}
+
         ${concatStringsSep "\n" (map (name:
         let
           dc = getAttr name config.sal.dataContainers;
@@ -306,9 +306,6 @@ in {
       pidfile = service.pidFile;
       forking = if service.type == "forking" then true else false;
       directory = service.workingDirectory;
-      environment = service.environment // {
-        PATH = "${makeSearchPath "bin" service.path}:${makeSearchPath "sbin" service.path}";
-      };
       stopsignal = service.stop.stopSignal;
       stopwaitsecs = service.stop.timeout;
       stopasgroup = (if service.stop.stopMode == "group" then true else false);
diff --git a/services/process-managers/supervisor/test.nix b/services/process-managers/supervisor/test.nix
index 1524b3fd2451..d452351fded4 100644
--- a/services/process-managers/supervisor/test.nix
+++ b/services/process-managers/supervisor/test.nix
@@ -4,5 +4,9 @@
   services.postgresql.enable = true;
   services.postgresql.package = pkgs.postgresql;
   services.postgresql.port = 65100;
-  services.mongodb.enable = true;
+  services.elasticsearch.enable = true;
+  services.influxdb.enable = true;
+  services.nginx.enable = true;
+  services.logstash.enable = true;
+  services.logstash.enableWeb = true;
 }
diff --git a/services/search/elasticsearch.nix b/services/search/elasticsearch.nix
new file mode 100644
index 000000000000..57dadcd74ed0
--- /dev/null
+++ b/services/search/elasticsearch.nix
@@ -0,0 +1,163 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.elasticsearch;
+
+  esConfig = ''
+    network.host: ${cfg.host}
+    network.port: ${toString cfg.port}
+    network.tcp.port: ${toString cfg.tcp_port}
+    cluster.name: ${cfg.cluster_name}
+    ${cfg.extraConf}
+  '';
+
+  configDir = pkgs.buildEnv {
+    name = "elasticsearch-config";
+    paths = [
+      (pkgs.writeTextDir "elasticsearch.yml" esConfig)
+      (pkgs.writeTextDir "logging.yml" cfg.logging)
+    ];
+  };
+
+  esPlugins = pkgs.buildEnv {
+    name = "elasticsearch-plugins";
+    paths = cfg.plugins;
+  };
+
+in {
+
+  ###### interface
+
+  options.services.elasticsearch = {
+    enable = mkOption {
+      description = "Whether to enable elasticsearch.";
+      default = false;
+      type = types.uniq types.bool;
+    };
+
+    host = mkOption {
+      description = "Elasticsearch listen address.";
+      default = "127.0.0.1";
+      type = types.str;
+    };
+
+    port = mkOption {
+      description = "Elasticsearch port to listen for HTTP traffic.";
+      default = 9200;
+      type = types.int;
+    };
+
+    tcp_port = mkOption {
+      description = "Elasticsearch port for the node to node communication.";
+      default = 9300;
+      type = types.int;
+    };
+
+    cluster_name = mkOption {
+      description = "Elasticsearch name that identifies your cluster for auto-discovery.";
+      default = "elasticsearch";
+      type = types.str;
+    };
+
+    extraConf = mkOption {
+      description = "Extra configuration for elasticsearch.";
+      default = "";
+      type = types.str;
+      example = ''
+        node.name: "elasticsearch"
+        node.master: true
+        node.data: false
+        index.number_of_shards: 5
+        index.number_of_replicas: 1
+      '';
+    };
+
+    logging = mkOption {
+      description = "Elasticsearch logging configuration.";
+      default = ''
+        rootLogger: INFO, console
+        logger:
+          action: INFO
+          com.amazonaws: WARN
+        appender:
+          console:
+            type: console
+            layout:
+              type: consolePattern
+              conversionPattern: "[%d{ISO8601}][%-5p][%-25c] %m%n"
+      '';
+      type = types.str;
+    };
+
+    dataDir = mkOption {
+      type = types.path;
+      default = config.sal.dataContainerPaths.elasticsearch;
+      description = ''
+        Data directory for elasticsearch.
+      '';
+    };
+
+    extraCmdLineOptions = mkOption {
+      description = "Extra command line options for the elasticsearch launcher.";
+      default = [];
+      type = types.listOf types.string;
+      example = [ "-Djava.net.preferIPv4Stack=true" ];
+    };
+
+    plugins = mkOption {
+      description = "Extra elasticsearch plugins";
+      default = [];
+      type = types.listOf types.package;
+    };
+
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+    sal.services.elasticsearch = {
+      description = "Elasticsearch Daemon";
+      platforms = platforms.unix;
+      requires = {
+        networking = true;
+        dataContainers = ["elasticsearch"];
+        ports = [ cfg.port ];
+      };
+      environment.ES_HOME = cfg.dataDir;
+
+      start.command = "${pkgs.elasticsearch}/bin/elasticsearch -Des.path.conf=${configDir} ${toString cfg.extraCmdLineOptions}";
+
+      user = "elasticsearch";
+
+      preStart.script = ''
+        # Install plugins
+        rm ${cfg.dataDir}/plugins || true
+        ln -s ${esPlugins}/plugins ${cfg.dataDir}/plugins
+      '';
+
+      postStart.script = mkBefore ''
+        until ${pkgs.curl}/bin/curl -s -o /dev/null ${cfg.host}:${toString cfg.port}; do
+          sleep 1
+        done
+      '';
+    };
+
+    sal.dataContainers.elasticsearch = {
+      description = "Elasticsearch data container";
+      type = "lib";
+      mode = "0700";
+      user = "elasticsearch";
+    };
+
+    environment.systemPackages = [ pkgs.elasticsearch ];
+
+    users.extraUsers = singleton {
+      name = "elasticsearch";
+      uid = config.ids.uids.elasticsearch;
+      description = "Elasticsearch daemon user";
+      home = cfg.dataDir;
+    };
+  };
+}
diff --git a/services/service-config.nix b/services/service-config.nix
index b757c25697bf..03da5d5c298a 100644
--- a/services/service-config.nix
+++ b/services/service-config.nix
@@ -81,7 +81,7 @@ rec {
 
       type = mkOption {
         default = "lib";
-        type = types.enum ["db" "lib" "log" "run"];
+        type = types.enum ["db" "lib" "log" "run" "spool"];
         description = "Type of data container.";
       };
 
@@ -112,7 +112,6 @@ rec {
   };
 
   socketOptions = commonOptions // {
-
     listen = mkOption {
       type = types.str;
       example = "0.0.0.0:993";
@@ -124,90 +123,23 @@ rec {
       description = "Type of listening socket";
     };
 
-  };
-
-  userOptions = { name, config, ... }: {
-
-    options = {
-
-      name = mkOption {
-        type = types.str;
-        description = ''
-          The name of the user account. If undefined, the name of the
-          attribute set will be used.
-        '';
-      };
-
-      description = mkOption {
-        type = types.str;
-        default = "";
-        example = "Alice Q. User";
-        description = ''
-          A short description of the user account, typically the
-          user's full name.  This is actually the “GECOS” or “comment”
-          field in <filename>/etc/passwd</filename>.
-        '';
-      };
-
-      uid = mkOption {
-        type = with types; nullOr int;
-        default = null;
-        description = ''
-          The account UID. If the UID is null, a free UID is picked on
-          activation.
-        '';
-      };
-
-      group = mkOption {
-        type = types.str;
-        default = "nogroup";
-        description = "The user's primary group.";
-      };
-
-      extraGroups = mkOption {
-        type = types.listOf types.str;
-        default = [];
-        description = "The user's auxiliary groups.";
-      };
-
-      home = mkOption {
-        type = types.str;
-        default = "/var/empty";
-        description = "The user's home directory.";
-      };
-
-      shell = mkOption {
-        type = types.str;
-        default = "/run/current-system/sw/sbin/nologin";
-        description = "The path to the user's shell.";
-      };
-
-      createHome = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          If true, the home directory will be created automatically. If this
-          option is true and the home directory already exists but is not
-          owned by the user, directory owner and group will be changed to
-          match the user.
-        '';
-      };
-
-      useDefaultShell = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          If true, the user's shell will be set to
-          <option>users.defaultUserShell</option>.
-        '';
-      };
-
+    mode = mkOption {
+      default = "600";
+      type = types.str;
+      description = "File mode for socker";
     };
 
-    config = {
-      name = mkDefault name;
+    user = mkOption {
+      default = "";
+      type = types.str;
+      description = "Socket owner user.";
     };
 
+    group = mkOption {
+      default = "";
+      type = types.str;
+      description = "Socket owner group.";
+    };
   };
 
   serviceOptions =  { name, config, ... }: {
@@ -235,7 +167,7 @@ rec {
 
       environment = mkOption {
         default = {};
-        type = types.attrsOf types.str;
+        type = types.attrsOf (types.either types.str types.package);
         example = { PATH = "/foo/bar/bin"; LANG = "nl_NL.UTF-8"; };
         description = "Environment variables passed to the service's processes.";
       };
@@ -318,11 +250,27 @@ rec {
         description = "Service working directory.";
       };
 
-      restart = mkOption {
-        default = "no";
-        type = types.enum ["success" "failure" "always" "no"];
-        description = "Condition when to restart a service.";
-      };
+      restart = mkOption (let
+        restartConditions = ["success" "failure" "changed"];
+      in {
+        default = ["changed"];
+        apply = value:
+          if isList value then value else
+          if value == "allways" then restartConditions
+          else [value "changed"];
+        type = types.uniq (
+          types.either
+            (types.enum (restartConditions ++ ["allways"]))
+            (types.listOf (types.enum restartConditions))
+        );
+        description = ''
+          Conditions when to restart a service. If value is a list
+          it must contain one of "success", "failure" and "changed" values.
+          If value is a string, it must be one of "sucess", "failure" or
+          "allways". At the same time if value is a string "changed" condition
+          is allways applied.
+        '';
+      });
 
       exitCodes = mkOption {
         default = [0 1 2 15 13];
diff --git a/services/services.nix b/services/services.nix
index 456febeabc2b..c7ccccc0fbec 100644
--- a/services/services.nix
+++ b/services/services.nix
@@ -14,7 +14,7 @@ let
           pkgs.findutils
           pkgs.gnugrep
           pkgs.gnused
-        ];
+        ] ++ pm.extraPath;
       }
     ];
   };
@@ -118,6 +118,14 @@ in {
         you will get environment variable in it's variable form.
       '';
     };
+
+    sal.processManager.extraPath = mkOption {
+      default = [];
+      type = types.listOf types.package;
+      description = ''
+        Extra packages to be put in path.
+      '';
+    };
   };
 
   config = {
diff --git a/services/web-servers/nginx/default.nix b/services/web-servers/nginx/default.nix
new file mode 100644
index 000000000000..816c1effe70e
--- /dev/null
+++ b/services/web-servers/nginx/default.nix
@@ -0,0 +1,125 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.nginx;
+  nginx = cfg.package;
+  configFile = pkgs.writeText "nginx.conf" ''
+    user ${cfg.user} ${cfg.group};
+    daemon off;
+    ${cfg.config}
+    ${optionalString (cfg.httpConfig != "") ''
+    http {
+      ${cfg.httpConfig}
+    }
+    ''}
+    ${cfg.appendConfig}
+  '';
+in
+
+{
+  options = {
+    services.nginx = {
+      enable = mkOption {
+        default = false;
+        description = "
+          Enable the nginx Web Server.
+        ";
+      };
+
+      package = mkOption {
+        default = pkgs.nginx;
+        type = types.package;
+        description = "
+          Nginx package to use.
+        ";
+      };
+
+      config = mkOption {
+        default = "events {}";
+        description = "
+          Verbatim nginx.conf configuration.
+        ";
+      };
+
+      appendConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = ''
+          Configuration lines appended to the generated Nginx
+          configuration file. Commonly used by different modules
+          providing http snippets. <option>appendConfig</option>
+          can be specified more than once and it's value will be
+          concatenated (contrary to <option>config</option> which
+          can be set only once).
+        '';
+      };
+
+      httpConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = "Configuration lines to be appended inside of the http {} block.";
+      };
+
+      stateDir = mkOption {
+        default = config.sal.dataContainerPaths.nginx;
+        description = "
+          Directory holding all state for nginx to run.
+        ";
+      };
+
+      user = mkOption {
+        default = "nginx";
+        description = "User account under which nginx runs.";
+      };
+
+      group = mkOption {
+        default = "nginx";
+        description = "Group account under which nginx runs.";
+      };
+
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+    # TODO: test user supplied config file pases syntax test
+
+    sal.services.nginx = {
+      inherit (cfg) user group;
+      description = "Nginx Web Server";
+      platforms = nginx.meta.platforms;
+
+      requires = {
+        networking = true;
+        dataContainers = ["nginx"];
+      };
+
+      path = [ nginx ];
+      preStart.script =''
+        mkdir -p ${cfg.stateDir}/logs
+      '';
+
+      start.command = "${nginx}/bin/nginx -c ${configFile} -p ${cfg.stateDir}";
+    };
+
+    sal.dataContainers.nginx = {
+      description = "Nginx data container";
+      type = "spool";
+      mode = "700";
+      inherit (cfg) user group;
+    };
+
+    users.extraUsers = optionalAttrs (cfg.user == "nginx") (singleton
+      { name = "nginx";
+        group = cfg.group;
+        uid = config.ids.uids.nginx;
+      });
+
+    users.extraGroups = optionalAttrs (cfg.group == "nginx") (singleton
+      { name = "nginx";
+        gid = config.ids.gids.nginx;
+      });
+  };
+}
