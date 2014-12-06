From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] sal: add statsd service
Date: Sat, 06 Dec 2014 17:48:10 +0000
Message-ID: <5246.patch.82358cad275c@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246/commits/82358cad275c0300981b853611e6dd077f18eada
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/statsd.nix  | 120 -----------------
 services/module-list.nix                      |   1 +
 services/monitoring/statsd.nix                | 126 ++++++++++++++++++
 services/process-managers/supervisor/test.nix |   1 +
 4 files changed, 128 insertions(+), 120 deletions(-)
 delete mode 100644 nixos/modules/services/monitoring/statsd.nix
 create mode 100644 services/monitoring/statsd.nix

diff --git a/nixos/modules/services/monitoring/statsd.nix b/nixos/modules/services/monitoring/statsd.nix
deleted file mode 100644
index 942ce72f6a36..000000000000
--- a/nixos/modules/services/monitoring/statsd.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-
-  cfg = config.services.statsd;
-
-  configFile = pkgs.writeText "statsd.conf" ''
-    {
-      address: "${cfg.host}",
-      port: "${toString cfg.port}",
-      mgmt_address: "${cfg.mgmt_address}",
-      mgmt_port: "${toString cfg.mgmt_port}",
-      backends: [${concatMapStringsSep "," (el: if (nixType el) == "string" then ''"./backends/${el}"'' else ''"${head el.names}"'') cfg.backends}],
-      ${optionalString (cfg.graphiteHost!=null) ''graphiteHost: "${cfg.graphiteHost}",''}
-      ${optionalString (cfg.graphitePort!=null) ''graphitePort: "${toString cfg.graphitePort}",''}
-      console: {
-        prettyprint: false
-      },
-      log: {
-        backend: "syslog"
-      },
-      automaticConfigReload: false${optionalString (cfg.extraConfig != null) ","}
-      ${cfg.extraConfig}
-    }
-  '';
-
-in
-
-{
-
-  ###### interface
-
-  options.services.statsd = {
-
-    enable = mkOption {
-      description = "Whether to enable statsd stats aggregation service";
-      default = false;
-      type = types.uniq types.bool;
-    };
-
-    host = mkOption {
-      description = "Address that statsd listens on over UDP";
-      default = "127.0.0.1";
-      type = types.str;
-    };
-
-    port = mkOption {
-      description = "Port that stats listens for messages on over UDP";
-      default = 8125;
-      type = types.uniq types.int;
-    };
-
-    mgmt_address = mkOption {
-      description = "Address to run managment TCP interface on";
-      default = "127.0.0.1";
-      type = types.str;
-    };
-
-    mgmt_port = mkOption {
-      description = "Port to run the management TCP interface on";
-      default = 8126;
-      type = types.uniq types.int;
-    };
-
-    backends = mkOption {
-      description = "List of backends statsd will use for data persistance";
-      default = ["graphite"];
-      example = ["graphite" pkgs.nodePackages."statsd-influxdb-backend"];
-      type = types.listOf (types.either types.str types.package);
-    };
-
-    graphiteHost = mkOption {
-      description = "Hostname or IP of Graphite server";
-      default = null;
-      type = types.nullOr types.str;
-    };
-
-    graphitePort = mkOption {
-      description = "Port of Graphite server (i.e. carbon-cache).";
-      default = null;
-      type = types.nullOr types.int;
-    };
-
-    extraConfig = mkOption {
-      description = "Extra configuration options for statsd";
-      default = "";
-      type = types.nullOr types.str;
-    };
-
-  };
-
-  ###### implementation
-
-  config = mkIf cfg.enable {
-
-    users.extraUsers = singleton {
-      name = "statsd";
-      uid = config.ids.uids.statsd;
-      description = "Statsd daemon user";
-    };
-
-    systemd.services.statsd = {
-      description = "Statsd Server";
-      wantedBy = [ "multi-user.target" ];
-      environment = {
-        NODE_PATH=concatMapStringsSep ":" (el: "${el}/lib/node_modules") (filter (el: (nixType el) != "string") cfg.backends);
-      };
-      serviceConfig = {
-        ExecStart = "${pkgs.nodePackages.statsd}/bin/statsd ${configFile}";
-        User = "statsd";
-      };
-    };
-
-    environment.systemPackages = [pkgs.nodePackages.statsd];
-
-  };
-
-}
diff --git a/services/module-list.nix b/services/module-list.nix
index a03863b81d86..378133b960cd 100644
--- a/services/module-list.nix
+++ b/services/module-list.nix
@@ -6,6 +6,7 @@
   ./databases/redis.nix
   ./logging/logstash.nix
   ./monitoring/graphite.nix
+  ./monitoring/statsd.nix
   ./search/elasticsearch.nix
   ./web-servers/nginx/default.nix
 ]
diff --git a/services/monitoring/statsd.nix b/services/monitoring/statsd.nix
new file mode 100644
index 000000000000..1818e64784fb
--- /dev/null
+++ b/services/monitoring/statsd.nix
@@ -0,0 +1,126 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.statsd;
+  pm = config.sal.processManager;
+
+  configFile = pkgs.writeText "statsd.conf" ''
+    {
+      address: "${cfg.host}",
+      port: "${toString cfg.port}",
+      mgmt_address: "${cfg.mgmt_address}",
+      mgmt_port: "${toString cfg.mgmt_port}",
+      backends: [${concatMapStringsSep "," (el: if (nixType el) == "string" then ''"./backends/${el}"'' else ''"${head el.names}"'') cfg.backends}],
+      ${optionalString (cfg.graphiteHost!=null) ''graphiteHost: "${cfg.graphiteHost}",''}
+      ${optionalString (cfg.graphitePort!=null) ''graphitePort: "${toString cfg.graphitePort}",''}
+      console: {
+        prettyprint: false
+      },
+      log: {
+        backend: "${if pm.supports.syslog then "syslog" else "stdout"}"
+      },
+      automaticConfigReload: false${optionalString (cfg.extraConfig != null) ","}
+      ${cfg.extraConfig}
+    }
+  '';
+
+in
+
+{
+
+  ###### interface
+
+  options.services.statsd = {
+
+    enable = mkOption {
+      description = "Whether to enable statsd stats aggregation service";
+      default = false;
+      type = types.uniq types.bool;
+    };
+
+    host = mkOption {
+      description = "Address that statsd listens on over UDP";
+      default = "127.0.0.1";
+      type = types.str;
+    };
+
+    port = mkOption {
+      description = "Port that stats listens for messages on over UDP";
+      default = 8125;
+      type = types.uniq types.int;
+    };
+
+    mgmt_address = mkOption {
+      description = "Address to run managment TCP interface on";
+      default = "127.0.0.1";
+      type = types.str;
+    };
+
+    mgmt_port = mkOption {
+      description = "Port to run the management TCP interface on";
+      default = 8126;
+      type = types.uniq types.int;
+    };
+
+    backends = mkOption {
+      description = "List of backends statsd will use for data persistance";
+      default = ["graphite"];
+      example = ["graphite" pkgs.nodePackages."statsd-influxdb-backend"];
+      type = types.listOf (types.either types.str types.package);
+    };
+
+    graphiteHost = mkOption {
+      description = "Hostname or IP of Graphite server";
+      default = null;
+      type = types.nullOr types.str;
+    };
+
+    graphitePort = mkOption {
+      description = "Port of Graphite server (i.e. carbon-cache).";
+      default = null;
+      type = types.nullOr types.int;
+    };
+
+    extraConfig = mkOption {
+      description = "Extra configuration options for statsd";
+      default = "";
+      type = types.nullOr types.str;
+    };
+
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+
+    users.extraUsers = singleton {
+      name = "statsd";
+      uid = config.ids.uids.statsd;
+      description = "Statsd daemon user";
+    };
+
+    sal.services.statsd = {
+      description = "Statsd Server";
+      platforms = platforms.unix;
+
+      requires = {
+        networking = true;
+        ports = [ cfg.port cfg.mgmt_port ];
+      };
+      environment = {
+        NODE_PATH=concatMapStringsSep ":" (el: "${el}/lib/node_modules") (filter (el: (nixType el) != "string") cfg.backends);
+      };
+
+      start.command =
+        "${pkgs.nodePackages.statsd}/bin/statsd ${configFile}";
+      user = "statsd";
+    };
+
+    environment.systemPackages = [pkgs.nodePackages.statsd];
+
+  };
+
+}
diff --git a/services/process-managers/supervisor/test.nix b/services/process-managers/supervisor/test.nix
index 4b459039a556..6b2468c0a812 100644
--- a/services/process-managers/supervisor/test.nix
+++ b/services/process-managers/supervisor/test.nix
@@ -11,4 +11,5 @@
   services.logstash.enableWeb = true;
   services.graphite.api.enable = true;
   services.graphite.seyren.enable = true;
+  services.statsd.enable = true;
 }
