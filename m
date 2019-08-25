From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/36] environment.etc change type: dd-agent.nix
Date: Sun, 25 Aug 2019 18:40:49 +0000
Message-ID: <67458.patch.720dd0833953@nixpkgs.nixlore.dev>
In-Reply-To: <67458@nixpkgs.nixlore.dev>
References: <67458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67458/commits/720dd08339536e211e27d9badbaf90983a29339a
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/dd-agent/dd-agent.nix | 48 +++++--------------
 1 file changed, 13 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/services/monitoring/dd-agent/dd-agent.nix b/nixos/modules/services/monitoring/dd-agent/dd-agent.nix
index abc8d65d58f2..3cfa89e503ea 100644
--- a/nixos/modules/services/monitoring/dd-agent/dd-agent.nix
+++ b/nixos/modules/services/monitoring/dd-agent/dd-agent.nix
@@ -75,41 +75,19 @@ let
   jmxConfig = pkgs.writeText "jmx.yaml" cfg.jmxConfig;
   processConfig = pkgs.writeText "process.yaml" cfg.processConfig;
 
-  etcfiles =
-    let
-      defaultConfd = import ./dd-agent-defaults.nix;
-    in (map (f: { source = "${pkgs.dd-agent}/agent/conf.d-system/${f}";
-                  target = "dd-agent/conf.d/${f}";
-                }) defaultConfd) ++ [
-      { source = ddConf;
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
+  etcfiles = {
+    "dd-agent/datadog.conf".source = ddConf;
+    "dd-agent/conf.d/disk.yaml".source = diskConfig;
+    "dd-agent/conf.d/network.yaml".source = networkConfig;
+    "dd-agent/conf.d/postgres.yaml".source = mkIf (cfg.postgresqlConfig != null) postgresqlConfig;
+    "dd-agent/conf.d/nginx.yaml".source = mkIf (cfg.nginxConfig != null) nginxConfig;
+    "dd-agent/conf.d/mongo.yaml".source = mkIf (cfg.mongoConfig != null) mongoConfig;
+    "dd-agent/conf.d/process.yaml".source = mkIf (cfg.processConfig != null) processConfig;
+    "dd-agent/conf.d/jmx.yaml".source = mkIf (cfg.jmxConfig != null) jmxConfig;
+  } // listToAttrs (map (f: nameValuePair
+  "dd-agent/conf.d/${f}"
+  { source = "${pkgs.dd-agent}/agent/conf.d-system/${f}"; })
+  (import ./dd-agent-defaults.nix));
 
 in {
   options.services.dd-agent = {
