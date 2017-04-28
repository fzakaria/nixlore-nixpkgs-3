From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: datadog: correctly pass conf.d to the daemon
Date: Fri, 28 Apr 2017 14:04:03 +0000
Message-ID: <25288.patch.5830e71f2d86@nixpkgs.nixlore.dev>
In-Reply-To: <25288@nixpkgs.nixlore.dev>
References: <25288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25288/commits/5830e71f2d8606f68eb10e81b4017e28fdf2c22c
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before NixOS 17.03, we were using dd-agent 5.5.X which
used configuration from /etc/dd-agent/conf.d

In NixOS 17.03 the default conf.d location is first used relative,
meaning that $out/agent/conf.d was used without NixOS overrides.

This patch first copies $out/agent/cond.d and then applies all nixos
config changes and stores them in a single derivation.
---
 .../modules/services/monitoring/dd-agent.nix  | 60 ++++++++-----------
 pkgs/tools/networking/dd-agent/default.nix    |  3 +
 2 files changed, 27 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/services/monitoring/dd-agent.nix b/nixos/modules/services/monitoring/dd-agent.nix
index de9c357b2199..5aca76d51cf0 100644
--- a/nixos/modules/services/monitoring/dd-agent.nix
+++ b/nixos/modules/services/monitoring/dd-agent.nix
@@ -57,7 +57,7 @@ let
     instances:
       - use_mount: no
   '';
-  
+
   networkConfig = pkgs.writeText "network.yaml" ''
     init_config:
 
@@ -68,44 +68,29 @@ let
           - lo
           - lo0
   '';
-  
+
   postgresqlConfig = pkgs.writeText "postgres.yaml" cfg.postgresqlConfig;
   nginxConfig = pkgs.writeText "nginx.yaml" cfg.nginxConfig;
   mongoConfig = pkgs.writeText "mongo.yaml" cfg.mongoConfig;
   jmxConfig = pkgs.writeText "jmx.yaml" cfg.jmxConfig;
   processConfig = pkgs.writeText "process.yaml" cfg.processConfig;
-  
-  etcfiles =
-    [ { source = ddConf;
-        target = "dd-agent/datadog.conf";
-      }
-      { source = diskConfig;
-        target = "dd-agent/conf.d/disk.yaml";
-      }
-      { source = networkConfig;
-        target = "dd-agent/conf.d/network.yaml";
-      } ] ++
-    (optional (cfg.postgresqlConfig != null)
-      { source = postgresqlConfig;
-        target = "dd-agent/conf.d/postgres.yaml";
-      }) ++
-    (optional (cfg.nginxConfig != null)
-      { source = nginxConfig;
-        target = "dd-agent/conf.d/nginx.yaml";
-      }) ++
-    (optional (cfg.mongoConfig != null)
-      { source = mongoConfig;
-        target = "dd-agent/conf.d/mongo.yaml";
-      }) ++
-    (optional (cfg.processConfig != null)
-      { source = processConfig;
-        target = "dd-agent/conf.d/process.yaml";
-      }) ++
-    (optional (cfg.jmxConfig != null)
-      { source = jmxConfig;
-        target = "dd-agent/conf.d/jmx.yaml";
-      });
 
+  conf-d = pkgs.runCommand "dd-agent-conf.d" {} ''
+    mkdir -p $out/conf.d
+
+    # Copy default configs first
+    cp -R ${pkgs.dd-agent}/agent/conf.d-system/* $out/conf.d/
+
+    # Override config files
+    ln -sf ${ddConf} $out/datadog.conf
+    ln -sf ${diskConfig} $out/conf.d/disk.yaml
+    ln -sf ${networkConfig} $out/conf.d/network.yaml
+    ${optionalString (cfg.postgresqlConfig != null) "ln -sf ${postgresqlConfig} $out/conf.d/postgres.yaml"}
+    ${optionalString (cfg.nginxConfig != null) "ln -sf ${nginxConfig} $out/conf.d/nginx.yaml"}
+    ${optionalString (cfg.mongoConfig != null) "ln -sf ${mongoConfig} $out/conf.d/mongo.yaml"}
+    ${optionalString (cfg.processConfig != null) "ln -sf ${processConfig} $out/conf.d/process.yaml"}
+    ${optionalString (cfg.jmxConfig != null) "ln -sf ${jmxConfig} $out/conf.d/jmx.yaml"}
+  '';
 in {
   options.services.dd-agent = {
     enable = mkOption {
@@ -145,7 +130,7 @@ in {
       default = null;
       type = types.uniq (types.nullOr types.string);
     };
-    
+
     mongoConfig = mkOption {
       description = "MongoDB integration configuration";
       default = null;
@@ -161,7 +146,7 @@ in {
     processConfig = mkOption {
       description = ''
         Process integration configuration
- 
+
         See http://docs.datadoghq.com/integrations/process/
       '';
       default = null;
@@ -227,6 +212,9 @@ in {
       restartTriggers = [ pkgs.dd-agent ddConf diskConfig networkConfig postgresqlConfig nginxConfig mongoConfig jmxConfig ];
     };
 
-    environment.etc = etcfiles;
+    environment.etc = [{
+      source = conf-d;
+      target = "dd-agent";
+    }];
   };
 }
diff --git a/pkgs/tools/networking/dd-agent/default.nix b/pkgs/tools/networking/dd-agent/default.nix
index 10b7b47b3f4c..e9a70b17130c 100644
--- a/pkgs/tools/networking/dd-agent/default.nix
+++ b/pkgs/tools/networking/dd-agent/default.nix
@@ -64,6 +64,9 @@ in stdenv.mkDerivation rec {
     ln -s $out/agent/dogstatsd.py $out/bin/dogstatsd
     ln -s $out/agent/ddagent.py $out/bin/dd-forwarder
 
+    # Move out default conf.d so that /etc/dd-agent/conf.d is used
+    mv $out/agent/conf.d $out/agent/conf.d-system
+
     cat > $out/bin/dd-jmxfetch <<EOF
     #!/usr/bin/env bash
     exec ${python}/bin/python $out/agent/jmxfetch.py $@
