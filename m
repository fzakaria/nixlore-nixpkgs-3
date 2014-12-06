From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] services: put resources to resources, more sane ports
Date: Sat, 06 Dec 2014 17:48:11 +0000
Message-ID: <5246.patch.af797a950d7d@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246/commits/af797a950d7db6488c5471e4e79ab45e33893c57
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/sal.nix             |  14 +-
 services/databases/influxdb.nix               |   5 +-
 services/databases/mongodb.nix                |  11 +-
 services/databases/postgresql.nix             |   7 +-
 services/databases/redis.nix                  |  10 +-
 services/lib/resources.nix                    | 130 ++++++++++++++++++
 services/lib/service-config.nix               |  95 +------------
 services/lib/services.nix                     |  37 +----
 services/logging/logstash.nix                 |   6 +-
 services/module-list.nix                      |   1 +
 services/monitoring/graphite.nix              |   9 +-
 services/monitoring/statsd.nix                |   4 +-
 services/process-managers/docker/module.nix   |  13 +-
 .../process-managers/supervisor/module.nix    |  12 +-
 services/search/elasticsearch.nix             |   5 +-
 services/web-servers/nginx/default.nix        |   5 +-
 16 files changed, 180 insertions(+), 184 deletions(-)
 create mode 100644 services/lib/resources.nix

diff --git a/nixos/modules/system/boot/sal.nix b/nixos/modules/system/boot/sal.nix
index 3229b31d764a..f7a3e83d012c 100644
--- a/nixos/modules/system/boot/sal.nix
+++ b/nixos/modules/system/boot/sal.nix
@@ -88,12 +88,10 @@ in {
           concatStrings (map (n:
           let
             dc = getAttr n config.sal.dataContainers;
-            path = "/var/${dc.type}/${if dc.name != "" then dc.name else n}";
-
           in ''
-            mkdir -m ${dc.mode} -p ${path}
-            ${optionalString (dc.user != "") "chown -R ${dc.user} ${path}"}
-            ${optionalString (dc.group != "") "chgrp -R ${dc.group} ${path}"}
+            mkdir -m ${dc.mode} -p ${dc.path}
+            ${optionalString (dc.user != "") "chown -R ${dc.user} ${dc.path}"}
+            ${optionalString (dc.group != "") "chgrp -R ${dc.group} ${dc.path}"}
           ''
           ) s.requires.dataContainers)
         );
@@ -106,10 +104,6 @@ in {
     inherit (s) description;
 
     listenStreams = [ s.listen ];
-  }) config.sal.sockets;
-
-  sal.dataContainerPaths = mapAttrs (n: dc:
-    "/var/${dc.type}/${if dc.name != "" then dc.name else n}"
-  ) config.sal.dataContainers;
+  }) config.resources.sockets;
 
 }
diff --git a/services/databases/influxdb.nix b/services/databases/influxdb.nix
index bc3ba4aabb69..b3206953adab 100644
--- a/services/databases/influxdb.nix
+++ b/services/databases/influxdb.nix
@@ -77,7 +77,7 @@ in
       };
 
       dataDir = mkOption {
-        default = config.sal.dataContainerPaths.influxdb;
+        default = config.resources.dataContainers.influxdb.path;
         description = "Data directory for influxd data files.";
         type = types.path;
       };
@@ -233,8 +233,7 @@ in
       '';
     };
 
-    sal.dataContainers.influxdb = {
-      description = "PostgreSQL data container";
+    resources.dataContainers.influxdb = {
       type = "db";
       mode = "0770";
       inherit (cfg) user group;
diff --git a/services/databases/mongodb.nix b/services/databases/mongodb.nix
index f5c066d8fc8d..4022e806cbaa 100644
--- a/services/databases/mongodb.nix
+++ b/services/databases/mongodb.nix
@@ -59,12 +59,12 @@ in
       };
 
       dbpath = mkOption {
-        default = config.sal.dataContainerPaths.mongodb;
+        default = config.resources.dataContainers.mongodb.path;
         description = "Location where MongoDB stores its files";
       };
 
       pidFile = mkOption {
-        default = "${config.sal.dataContainerPaths.mongodb-state}/mongodb.pid";
+        default = "${config.resources.dataContainers.mongodb-state.path}/mongodb.pid";
         description = "Location of MongoDB pid file";
       };
 
@@ -100,21 +100,20 @@ in
       requires = {
         networking = true;
         dataContainers = ["mongodb" "mongodb-state"];
+        port = [ 27017 ];
       };
 
       pidFile = cfg.pidFile;
       user = "mongodb";
     };
 
-    sal.dataContainers.mongodb = {
-      description = "Mongodb data container";
+    resources.dataContainers.mongodb = {
       type = "db";
       mode = "700";
       user = "mongodb";
     };
 
-    sal.dataContainers.mongodb-state = {
-      description = "Mongodb state container";
+    resources.dataContainers.mongodb-state = {
       name = "mongodb";
       type = "run";
       mode = "755";
diff --git a/services/databases/postgresql.nix b/services/databases/postgresql.nix
index a8291649afcc..911173223c29 100644
--- a/services/databases/postgresql.nix
+++ b/services/databases/postgresql.nix
@@ -73,7 +73,7 @@ in
 
       dataDir = mkOption {
         type = types.path;
-        default = config.sal.dataContainerPaths.postgresql;
+        default = config.resources.dataContainers.postgresql.path;
         description = ''
           Data directory for PostgreSQL.
         '';
@@ -172,8 +172,8 @@ in
         requires = {
           networking = true;
           dataContainers = [ "postgresql" ];
-          ports = [ cfg.port ];
           dropPrivileges = pm.supports.privileged;
+          ports = [ cfg.port ];
         };
 
         environment.PGDATA = cfg.dataDir;
@@ -226,8 +226,7 @@ in
         stop.stopMode = "mixed";
       };
 
-    sal.dataContainers.postgresql = {
-      description = "PostgreSQL data container";
+    resources.dataContainers.postgresql = {
       type = "db";
       mode = "0700";
       user = "postgres";
diff --git a/services/databases/redis.nix b/services/databases/redis.nix
index d9140268694b..eafe1b7dfe2e 100644
--- a/services/databases/redis.nix
+++ b/services/databases/redis.nix
@@ -56,7 +56,7 @@ in
 
       pidFile = mkOption {
         type = types.path;
-        default = config.sal.dataContainerPaths.redis-run;
+        default = config.resources.dataContainers.redis-run.path;
         description = "";
       };
 
@@ -121,7 +121,7 @@ in
 
       dbpath = mkOption {
         type = types.path;
-        default = config.sal.dataContainerPaths.redis;
+        default = config.resources.dataContainers.redis.path;
         description = "The DB will be written inside this directory, with the filename specified using the 'dbFilename' configuration.";
       };
 
@@ -205,8 +205,8 @@ in
 
         requires = {
           networking = true;
-          ports = [ cfg.port ];
           dataContainers = ["redis" "redis-run"];
+          ports = [ cfg.port ];
         };
 
         start.command =
@@ -214,13 +214,13 @@ in
         user = cfg.user;
       };
 
-    sal.dataContainers.redis = {
+    resources.dataContainers.redis = {
       type = "db";
       mode = "0770";
       user = cfg.user;
     };
 
-    sal.dataContainers.redis-run = {
+    resources.dataContainers.redis-run = {
       type = "run";
       mode = "0770";
       user = cfg.user;
diff --git a/services/lib/resources.nix b/services/lib/resources.nix
new file mode 100644
index 000000000000..ee9d0928d695
--- /dev/null
+++ b/services/lib/resources.nix
@@ -0,0 +1,130 @@
+{ config, lib, pkgs,  ... }:
+
+with lib;
+
+let
+  gconfig = config;
+
+  commonOptions = {
+    description = mkOption {
+      type = types.str;
+      default = "";
+      description = "Resource description.";
+    };
+  };
+
+  dataContainerOptions = { name, config, ... }: {
+    options = commonOptions // {
+
+      name = mkOption {
+        type = types.str;
+        description = "Name of data container.";
+      };
+
+      type = mkOption {
+        default = "lib";
+        type = types.enum ["db" "lib" "log" "run" "spool"];
+        description = "Type of data container.";
+      };
+
+      mode = mkOption {
+        default = "600";
+        type = types.str;
+        description = "File mode for data container";
+      };
+
+      user = mkOption {
+        default = "";
+        type = types.str;
+        description = "Data container user.";
+      };
+
+      group = mkOption {
+        default = "";
+        type = types.str;
+        description = "Data container group.";
+      };
+
+      path = mkOption {
+        type = types.path;
+        description = "Path exposed for resources.";
+      };
+
+    };
+
+    config = {
+      name = mkDefault name;
+      path = mkDefault (gconfig.resources.dataContainerMapping config);
+    };
+  };
+
+  socketOptions = { name, config, ... }: {
+    options = commonOptions // {
+      name = mkOption {
+        type = types.str;
+        description = "Name of socket.";
+      };
+
+      listen = mkOption {
+        type = types.str;
+        example = "0.0.0.0:993";
+        description = "Address or file where socket should listen.";
+      };
+
+      type = mkOption {
+        type = types.enum ["inet" "inet6" "unix"];
+        description = "Type of listening socket";
+      };
+
+      mode = mkOption {
+        default = "600";
+        type = types.str;
+        description = "File mode for socker";
+      };
+
+      user = mkOption {
+        default = "";
+        type = types.str;
+        description = "Socket owner user.";
+      };
+
+      group = mkOption {
+        default = "";
+        type = types.str;
+        description = "Socket owner group.";
+      };
+    };
+
+    config = {
+      name = mkDefault name;
+    };
+  };
+
+
+in {
+  options = {
+    resources.dataContainers = mkOption {
+      default = {};
+      type = types.attrsOf types.optionSet;
+      options = [ dataContainerOptions ];
+      description = "Definition of data containers.";
+    };
+
+    resources.dataContainerMapping = mkOption {
+      default = dc: "/var/${dc.type}/${dc.name}";
+      description = "Mapping function for data containers that defines
+        concrete paths where the data should be.";
+    };
+
+    resources.sockets = mkOption {
+      default = {};
+      type = types.attrsOf types.optionSet;
+      options = [ socketOptions ];
+      description = "Definition of socket resources.";
+    };
+  };
+
+  config = {
+    assertions = [];
+  };
+}
diff --git a/services/lib/service-config.nix b/services/lib/service-config.nix
index 595570f6c0ba..efadfa3d6a86 100644
--- a/services/lib/service-config.nix
+++ b/services/lib/service-config.nix
@@ -70,81 +70,10 @@ rec {
     };
   };
 
-  dataContainerOptions = { name, config, ... }: {
-    options = commonOptions // {
-
-      name = mkOption {
-        default = "";
-        type = types.str;
-        description = "Name of data container.";
-      };
-
-      type = mkOption {
-        default = "lib";
-        type = types.enum ["db" "lib" "log" "run" "spool"];
-        description = "Type of data container.";
-      };
-
-      mode = mkOption {
-        default = "600";
-        type = types.str;
-        description = "File mode for data container";
-      };
-
-      user = mkOption {
-        default = "";
-        type = types.str;
-        description = "Data container user.";
-      };
-
-      group = mkOption {
-        default = "";
-        type = types.str;
-        description = "Data container group.";
-      };
-
-    };
-
-    config = {
-      name = mkDefault name;
-    };
-
-  };
-
-  socketOptions = commonOptions // {
-    listen = mkOption {
-      type = types.str;
-      example = "0.0.0.0:993";
-      description = "Address or file where socket should listen.";
-    };
-
-    type = mkOption {
-      type = types.enum ["inet" "inet6" "unix"];
-      description = "Type of listening socket";
-    };
-
-    mode = mkOption {
-      default = "600";
-      type = types.str;
-      description = "File mode for socker";
-    };
-
-    user = mkOption {
-      default = "";
-      type = types.str;
-      description = "Socket owner user.";
-    };
-
-    group = mkOption {
-      default = "";
-      type = types.str;
-      description = "Socket owner group.";
-    };
-  };
-
   serviceOptions =  { name, config, ... }: {
     options = commonOptions // {
       name = mkOption {
+        default = name;
         type = types.str;
         description = ''
           The name of the service.
@@ -295,23 +224,17 @@ rec {
           '';
         };
 
-        dataContainers = mkOption {
+        ports = mkOption {
           default = [];
-          type = types.listOf types.str;
-          description = ''
-            List of data container names required by service.
-          '';
+          type = types.int;
+          description = "List of ports service is bound to.";
         };
 
-        ports = mkOption {
+        dataContainers = mkOption {
           default = [];
-          type = types.listOf (types.either types.int types.attrs);
-          apply = ports: map (el:
-            if isInt el then {number = el; type = "tcp";} else el
-          ) ports;
-          example = [ 80 {number = 53; type = "udp";} ];
+          type = types.listOf types.str;
           description = ''
-            List of free ports required by service.
+            List of data container names required by service.
           '';
         };
 
@@ -352,9 +275,5 @@ rec {
         };
       };
     };
-
-    config = {
-      name = mkDefault name;
-    };
   };
 }
diff --git a/services/lib/services.nix b/services/lib/services.nix
index bd0cf1bd4a28..4e701be5271c 100644
--- a/services/lib/services.nix
+++ b/services/lib/services.nix
@@ -28,26 +28,6 @@ in {
       description = "Definition of sal services.";
     };
 
-    sal.sockets = mkOption {
-      default = {};
-      type = types.attrsOf types.optionSet;
-      options = [ socketOptions ];
-      description = "Definition of sal sockets.";
-    };
-
-    sal.dataContainers = mkOption {
-      default = {};
-      type = types.attrsOf types.optionSet;
-      options = [ dataContainerOptions ];
-      description = "Definition of sal data containers.";
-    };
-
-    sal.dataContainerPaths = mkOption {
-      default = [];
-      type = types.attrsOf types.path;
-      description = "Paths to data containers.";
-    };
-
     sal.systemName = mkOption {
       type = types.str;
       description = "Name of the system sal is providing services for.";
@@ -192,24 +172,9 @@ in {
               "Service ${n} command for ${cmd} can only start with systems privilges and ${pm.name} does not seem to have them";
           })
           ["start" "stop" "reload" "preStart" "postStart" "postStop"]
-        ) ++
-
-        # Check ports
-        (
-          map (port: mapAttrsToList (n2: s2: {
-            assertion =
-              !(contains port s2.requires.ports && !pm.supports.networkNamespaces);
-            message =
-              "Service ${n} ports clash with service ${n2} ports and ${pm.name} does not support network namespaces.";
-          }) (filterAttrs (n2: s2: s2 != s) config.sal.services)) s.requires.ports
         )
-      ) config.sal.services)) ++
 
-      # Check sockets
-      (mapAttrsToList (n: v: [{
-        assertion = contains v.type pm.supports.socketTypes;
-        message = "Socket ${n} with type ${v.type} is not supported on ${pm.name}.";
-      }]) config.sal.sockets);
+      ) config.sal.services));
 
   };
 }
diff --git a/services/logging/logstash.nix b/services/logging/logstash.nix
index 844a1b1ea977..959ce9d96763 100644
--- a/services/logging/logstash.nix
+++ b/services/logging/logstash.nix
@@ -144,11 +144,7 @@ in {
       description = "Logstash Daemon";
       platforms = cfg.package.meta.platforms;
 
-      requires = {
-        networking = true;
-        ports = optionals cfg.enableWeb [ cfg.port ];
-      };
-
+      requires.networking = true;
       environment.JAVA_HOME = jre;
 
       preStart.script = ''
diff --git a/services/module-list.nix b/services/module-list.nix
index 378133b960cd..1c2534452725 100644
--- a/services/module-list.nix
+++ b/services/module-list.nix
@@ -1,5 +1,6 @@
 [
   ./lib/services.nix
+  ./lib/resources.nix
   ./databases/mongodb.nix
   ./databases/influxdb.nix
   ./databases/postgresql.nix
diff --git a/services/monitoring/graphite.nix b/services/monitoring/graphite.nix
index 2e3af3ddcf64..d8b04896bc61 100644
--- a/services/monitoring/graphite.nix
+++ b/services/monitoring/graphite.nix
@@ -58,7 +58,7 @@ in {
   options.services.graphite = {
     dataDir = mkOption {
       type = types.path;
-      default = config.sal.dataContainerPaths.graphite;
+      default = config.resources.dataContainers.graphite.path;
       description = ''
         Data directory for graphite.
       '';
@@ -422,8 +422,8 @@ in {
 
         requires = {
           networking = true;
-          ports = [ cfg.web.port ];
           dataContainers = ["graphite"];
+          ports = [ cfg.web.port ];
         };
         path = [ pkgs.perl ];
         environment = {
@@ -465,8 +465,8 @@ in {
 
         requires = {
           networking = true;
-          ports = [ cfg.api.port ];
           dataContainers = ["graphite"];
+          ports = [ cfg.api.port ];
         };
 
         environment = {
@@ -499,6 +499,7 @@ in {
           networking = true;
           services = [ "mongodb" ];
           dataContainers = [ "graphite" ];
+          ports = [ cfg.seyren.port ];
         };
         environment = seyrenConfig;
 
@@ -541,7 +542,7 @@ in {
       cfg.web.enable || cfg.api.enable ||
       cfg.seyren.enable || cfg.pager.enable
      ) {
-      sal.dataContainers.graphite = {
+      resources.dataContainers.graphite = {
         type = "lib";
         mode = "0770";
         user = "graphite";
diff --git a/services/monitoring/statsd.nix b/services/monitoring/statsd.nix
index 1818e64784fb..b2e4bd77df14 100644
--- a/services/monitoring/statsd.nix
+++ b/services/monitoring/statsd.nix
@@ -100,6 +100,7 @@ in
       name = "statsd";
       uid = config.ids.uids.statsd;
       description = "Statsd daemon user";
+
     };
 
     sal.services.statsd = {
@@ -108,8 +109,9 @@ in
 
       requires = {
         networking = true;
-        ports = [ cfg.port cfg.mgmt_port ];
+        ports = [ cfg.mgmt_port cfg.port ];
       };
+
       environment = {
         NODE_PATH=concatMapStringsSep ":" (el: "${el}/lib/node_modules") (filter (el: (nixType el) != "string") cfg.backends);
       };
diff --git a/services/process-managers/docker/module.nix b/services/process-managers/docker/module.nix
index dc2d9a9184ad..b509f2b82e6c 100644
--- a/services/process-managers/docker/module.nix
+++ b/services/process-managers/docker/module.nix
@@ -311,9 +311,9 @@ in {
         PATH = "${makeSearchPath "bin" service.path}:${makeSearchPath "sbin" service.path}";
       };
       links = mkDefault service.requires.services;
-      expose = mkDefault (map (p: p.number) service.requires.ports);
+      expose = service.requires.ports;
       volumes = map (name: {
-        volumePath = mkDefault sal.dataContainerPaths."${name}";
+        volumePath = mkDefault sal.dataContainers."${name}".path;
       }) service.requires.dataContainers;
       workingDirectory = mkDefault service.workingDirectory;
       startScript = let
@@ -334,11 +334,10 @@ in {
         ${concatStringsSep "\n" (map (name:
         let
           dc = getAttr name config.sal.dataContainers;
-          path = getAttr name config.sal.dataContainerPaths;
         in ''
         mkdir -m ${dc.mode} -p ${path}
-        chown ${if dc.user == "" then "root" else dc.user} ${path}
-        chgrp ${if dc.group == "" then "root" else dc.user} ${path}
+        chown ${if dc.user == "" then "root" else dc.user} ${dc.path}
+        chgrp ${if dc.group == "" then "root" else dc.user} ${dc.path}
         '') service.requires.dataContainers)}
 
         # Run pre start scripts
@@ -377,9 +376,5 @@ in {
         wait
       '';
     }) config.sal.services;
-
-    sal.dataContainerPaths = mapAttrs (n: dc:
-      "/var/${dc.type}/${if dc.name != "" then dc.name else n}"
-    ) config.sal.dataContainers;
   };
 }
diff --git a/services/process-managers/supervisor/module.nix b/services/process-managers/supervisor/module.nix
index 4eec7714ae6b..c91f647e3c64 100644
--- a/services/process-managers/supervisor/module.nix
+++ b/services/process-managers/supervisor/module.nix
@@ -271,12 +271,11 @@ in {
 
         ${concatStringsSep "\n" (map (name:
         let
-          dc = getAttr name config.sal.dataContainers;
-          path = getAttr name config.sal.dataContainerPaths;
+          dc = getAttr name config.resources.dataContainers;
         in ''
-        mkdir -m ${dc.mode} -p ${path}
+        mkdir -m ${dc.mode} -p ${dc.path}
         ${optionalString (pm.supports.privileged && dc.user != "")
-          "chown $ cfg.unprivilegedUser} ${path}" }
+          "chown $ cfg.unprivilegedUser} ${dc.path}" }
         '') service.requires.dataContainers)}
 
         # Setup SIGTERM trap
@@ -338,8 +337,7 @@ in {
       ${concatMapStringsSep "\n" (s: s.section) (attrValues cfg.services)}
     '';
 
-    sal.dataContainerPaths = mapAttrs (n: dc:
-      "${cfg.stateDir}/${dc.type}/${if dc.name != "" then dc.name else n}"
-    ) config.sal.dataContainers;
+    resources.dataContainerMapping =
+      dc: "${cfg.stateDir}/${dc.type}/${dc.name}";
   };
 }
diff --git a/services/search/elasticsearch.nix b/services/search/elasticsearch.nix
index 57dadcd74ed0..c23f40a52493 100644
--- a/services/search/elasticsearch.nix
+++ b/services/search/elasticsearch.nix
@@ -93,7 +93,7 @@ in {
 
     dataDir = mkOption {
       type = types.path;
-      default = config.sal.dataContainerPaths.elasticsearch;
+      default = config.resources.dataContainers.elasticsearch.path;
       description = ''
         Data directory for elasticsearch.
       '';
@@ -144,8 +144,7 @@ in {
       '';
     };
 
-    sal.dataContainers.elasticsearch = {
-      description = "Elasticsearch data container";
+    resources.dataContainers.elasticsearch = {
       type = "lib";
       mode = "0700";
       user = "elasticsearch";
diff --git a/services/web-servers/nginx/default.nix b/services/web-servers/nginx/default.nix
index 816c1effe70e..b7c119edaafa 100644
--- a/services/web-servers/nginx/default.nix
+++ b/services/web-servers/nginx/default.nix
@@ -63,7 +63,7 @@ in
       };
 
       stateDir = mkOption {
-        default = config.sal.dataContainerPaths.nginx;
+        default = config.resources.dataContainers.nginx.path;
         description = "
           Directory holding all state for nginx to run.
         ";
@@ -104,8 +104,7 @@ in
       start.command = "${nginx}/bin/nginx -c ${configFile} -p ${cfg.stateDir}";
     };
 
-    sal.dataContainers.nginx = {
-      description = "Nginx data container";
+    resources.dataContainers.nginx = {
       type = "spool";
       mode = "700";
       inherit (cfg) user group;
