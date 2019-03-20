From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/elastic-apm-server: init
Date: Wed, 20 Mar 2019 23:12:32 +0000
Message-ID: <57995.patch.e52de4e0a929@nixpkgs.nixlore.dev>
In-Reply-To: <57995@nixpkgs.nixlore.dev>
References: <57995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57995/commits/e52de4e0a92990167d626a8189d73f7efe0b8931
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/logging/beats/apm-server.nix     |  79 ++++++++++
 nixos/modules/services/logging/beats/lib.nix  | 145 ++++++++++++++++++
 nixos/tests/elk.nix                           |  14 ++
 4 files changed, 239 insertions(+)
 create mode 100644 nixos/modules/services/logging/beats/apm-server.nix
 create mode 100644 nixos/modules/services/logging/beats/lib.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6623be753d78..564c4cddbba9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -340,6 +340,7 @@
   ./services/logging/rsyslogd.nix
   ./services/logging/syslog-ng.nix
   ./services/logging/syslogd.nix
+  ./services/logging/beats/apm-server.nix
   ./services/mail/clamsmtp.nix
   ./services/mail/davmail.nix
   ./services/mail/dkimproxy-out.nix
diff --git a/nixos/modules/services/logging/beats/apm-server.nix b/nixos/modules/services/logging/beats/apm-server.nix
new file mode 100644
index 000000000000..4a3622590a2f
--- /dev/null
+++ b/nixos/modules/services/logging/beats/apm-server.nix
@@ -0,0 +1,79 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  beatslib = import ./lib.nix { inherit lib pkgs; };
+
+  mkApmServerConfig = cfg: {
+
+    apm-server.host = "${cfg.listenAddress}:${toString cfg.port}";
+
+  };
+
+
+in
+
+{
+  ###### interface
+
+  options = {
+
+    services.beats.apm-server = recursiveUpdate
+      (beatslib.mkCommonOptions { name = "apm-server"; defaults = { package = pkgs.elastic-apm-server; }; })
+      {
+
+        listenAddress = mkOption {
+          description = "Address on which to listen.";
+          type = types.str;
+          default = "localhost";
+        };
+
+        port = mkOption {
+          description = "Port on which to listen.";
+          type = types.int;
+          default = 8200;
+        };
+
+        elasticsearch.indices = mkOption {
+          description = "Array of index selector rules";
+          type = with types; listOf attrs;
+          default = [
+            {
+              index = "apm-%{[beat.version]}-sourcemap";
+              when.contains.processor.event = "sourcemap";
+            }
+            {
+              index = "apm-%{[beat.version]}-error-%{+yyyy.MM.dd}";
+              when.contains.processor.event = "error";
+            }
+            {
+              index = "apm-%{[beat.version]}-transaction-%{+yyyy.MM.dd}";
+              when.contains.processor.event = "transaction";
+            }
+            {
+              index = "apm-%{[beat.version]}-span-%{+yyyy.MM.dd}";
+              when.contains.processor.event = "span";
+            }
+            {
+              index = "apm-%{[beat.version]}-metric-%{+yyyy.MM.dd}";
+              when.contains.processor.event = "metric";
+            }
+            {
+              index = "apm-%{[beat.version]}-onboarding-%{+yyyy.MM.dd}";
+              when.contains.processor.event = "onboarding";
+            }
+          ];
+        };
+
+      };
+
+  };
+
+  config = beatslib.mkNixosConfig {
+    mkBeatConfig = mkApmServerConfig;
+    cfg = config.services.beats.apm-server;
+  };
+
+}
diff --git a/nixos/modules/services/logging/beats/lib.nix b/nixos/modules/services/logging/beats/lib.nix
new file mode 100644
index 000000000000..bd37ac1c1da4
--- /dev/null
+++ b/nixos/modules/services/logging/beats/lib.nix
@@ -0,0 +1,145 @@
+{ lib, pkgs, ... }:
+
+with lib;
+
+{
+
+  mkCommonOptions = { name, defaults }: {
+
+    enable = mkEnableOption "Enable ${name}.";
+
+    package = mkOption {
+      description = "${name} package to use.";
+      type = types.package;
+      default = defaults.package;
+    };
+
+    executable = mkOption {
+      description = "Name of the executable within <option>package</option> to run.";
+      type = types.str;
+      default = defaults.executable or name;
+    };
+
+    name = mkOption {
+      description = "Name of the beat";
+      type = types.str;
+      default = defaults.name or name;
+    };
+
+    tags = mkOption {
+      description = "Tags to place on the shipped log messages";
+      type = types.listOf types.str;
+      default = [];
+    };
+
+    stateDir = mkOption {
+      description = "The state directory.";
+      type = types.str;
+      default = defaults.stateDir or "/var/lib/${name}";
+    };
+
+    loglevel = mkOption {
+      description = "Logging verbosity level.";
+      type = types.enum [ "debug" "info" "warning" "error" "fatal" ];
+      default = "warning";
+    };
+
+    extraConfig = mkOption {
+      description = "Additional config to be added to the beats config.json.";
+      type = types.attrs;
+      default = {};
+    };
+
+    elasticsearch = {
+      hosts = mkOption {
+        description = "Elasticsearch hosts";
+        type = with types; listOf str;
+        default = [ "localhost:9200" ];
+      };
+
+      username = mkOption {
+        description = "Username for elasticsearch basic auth.";
+        type = types.nullOr types.str;
+        default = null;
+      };
+
+      password = mkOption {
+        description = "Password for elasticsearch basic auth.";
+        type = types.nullOr types.str;
+        default = null;
+      };
+    };
+
+    kibana = {
+      host = mkOption {
+        description = "Host where kibana is reachable.";
+        type = types.str;
+        default = "localhost:5601";
+      };
+    };
+
+  };
+
+  mkNixosConfig = { cfg, mkBeatConfig }: let
+
+    mkCommonBeatConfig = cfg: {
+      inherit (cfg) tags;
+
+      path = {
+        data = "${cfg.stateDir}/data";
+        logs = "${cfg.stateDir}/logs";
+      };
+
+      logging.level = cfg.loglevel;
+
+      output = { inherit (cfg) elasticsearch; };
+
+      setup.template = {
+        fields = "${cfg.package}/share/fields.yml";
+        settings.index = {
+          number_of_shards = 1;
+          codec = "best_compression";
+        };
+      };
+
+      setup.kibana = {
+        inherit (cfg.kibana) host;
+      };
+
+      setup.dashboards = {
+        enabled = true;
+        directory ="${cfg.package}/share/kibana";
+      };
+    };
+
+    beatConfig = foldl' recursiveUpdate {} [
+      (mkCommonBeatConfig cfg)
+      (mkBeatConfig cfg)
+      cfg.extraConfig
+    ];
+    beatConfigJSON = pkgs.writeText "${cfg.name}.json" (builtins.toJSON beatConfig);
+
+  in mkIf cfg.enable {
+
+    systemd.services.${cfg.name} = {
+      wantedBy = [ "multi-user.target" ];
+
+      after = let
+        hasLocalKibana = lib.strings.hasInfix "localhost" cfg.kibana.host;
+        hasLocalElasticsearch = (findSingle (x: lib.strings.hasInfix "localhost" x) null "multiple" cfg.elasticsearch.hosts) != null;
+      in []
+        ++ optional hasLocalKibana "kibana.service"
+        ++ optional hasLocalElasticsearch "elasticsearch.service";
+
+      preStart = ''
+        mkdir -p ${beatConfig.path.data}
+        mkdir -p ${beatConfig.path.logs}
+      '';
+
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/${cfg.executable} -c ${beatConfigJSON}";
+      };
+    };
+  };
+
+}
diff --git a/nixos/tests/elk.nix b/nixos/tests/elk.nix
index e7ae023f3ff2..68f064887e71 100644
--- a/nixos/tests/elk.nix
+++ b/nixos/tests/elk.nix
@@ -96,6 +96,16 @@ let
                       unit_count: 1
                 '';
               };
+
+              beats.apm-server = {
+                enable = true;
+                extraConfig = {
+                  setup.dashboards = {
+                    always_kibana = true;
+                    retry.enabled = true;
+                  };
+                };
+              };
             };
           };
       };
@@ -125,6 +135,10 @@ let
       $one->waitUntilSucceeds("curl --silent --show-error '${esUrl}/_search' -H 'Content-Type: application/json' -d '{\"query\" : { \"match\" : { \"message\" : \"flowers\"}}}' | jq .hits.total | grep -v 0");
       $one->waitUntilSucceeds("curl --silent --show-error '${esUrl}/_search' -H 'Content-Type: application/json' -d '{\"query\" : { \"match\" : { \"message\" : \"dragons\"}}}' | jq .hits.total | grep 0");
 
+      # See if apm-server is healthy.
+      $one->waitForUnit("apm-server.service");
+      $one->waitUntilSucceeds("curl --silent --show-error 'http://localhost:8200/' | grep 'ok'");
+
       # Test elasticsearch-curator.
       $one->systemctl("stop logstash");
       $one->systemctl("start elasticsearch-curator");
