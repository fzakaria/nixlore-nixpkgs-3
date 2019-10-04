From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matomo: fix phpfpm config, add test
Date: Fri, 04 Oct 2019 20:03:06 +0000
Message-ID: <70413.patch.97a59d8c7c39@nixpkgs.nixlore.dev>
In-Reply-To: <70413@nixpkgs.nixlore.dev>
References: <70413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70413/commits/97a59d8c7c39cf41dcf5ca0a7b48a9bf4e0211f9
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module was broken since a30a1e27:

  The option `services.phpfpm.pools.matomo.user' is used but not defined.

This commit also switches the module to `socket` and `settings` options
introduced in 62b774a7 and 400c6aac.

Test is added to avoid future breakages.
---
 maintainers/maintainer-list.nix            |  6 ++
 nixos/modules/services/web-apps/matomo.nix | 71 +++++++++++++++-------
 nixos/tests/all-tests.nix                  |  1 +
 nixos/tests/matomo.nix                     | 31 ++++++++++
 4 files changed, 86 insertions(+), 23 deletions(-)
 create mode 100644 nixos/tests/matomo.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 02ebefa1a0fa..473cee66ebee 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -692,6 +692,12 @@
     githubId = 135230;
     name = "Aycan iRiCAN";
   };
+  b42 = {
+    email = "martin@martinmilata.cz";
+    github = "mmilata";
+    githubId = 85857;
+    name = "Martin Milata";
+  };
   babariviere = {
     email = "babathriviere@gmail.com";
     github = "babariviere";
diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
index 1e34aff8d171..9b333e637210 100644
--- a/nixos/modules/services/web-apps/matomo.nix
+++ b/nixos/modules/services/web-apps/matomo.nix
@@ -10,9 +10,10 @@ let
   pool = user;
   # it's not possible to use /run/phpfpm/${pool}.sock because /run/phpfpm/ is root:root 0770,
   # and therefore is not accessible by the web server.
-  phpSocket = "/run/phpfpm-${pool}.sock";
+  phpSocket = config.services.phpfpm.pools."${pool}".socket;
   phpExecutionUnit = "phpfpm-${pool}";
   databaseService = "mysql.service";
+  usingStructuralSettings = (cfg.phpfpmProcessManagerConfig == null);
 
   fqdn =
     let
@@ -72,19 +73,40 @@ in {
       };
 
       phpfpmProcessManagerConfig = mkOption {
-        type = types.str;
-        default = ''
-          ; default phpfpm process manager settings
-          pm = dynamic
-          pm.max_children = 75
-          pm.start_servers = 10
-          pm.min_spare_servers = 5
-          pm.max_spare_servers = 20
-          pm.max_requests = 500
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Settings for phpfpm's process manager. You might need to change this depending on the load for Matomo.
+
+          This option is deprecated in favor of <option>phpfpmProcessManagerSettings</option>. If this option is defined it takes precedence over the new option for backwards compatibility.
+        '';
+      };
+
+      phpfpmProcessManagerSettings = mkOption {
+        type = with types; attrsOf (oneOf [ str int bool ]);
+        default = {
+          pm = "dynamic";
+          "pm.max_children" = 75;
+          "pm.start_servers" = 10;
+          "pm.min_spare_servers" = 5;
+          "pm.max_spare_servers" = 20;
+          "pm.max_requests" = 500;
+
+          catch_workers_output = true;
+        };
+        defaultText = literalExample ''
+          {
+            pm = "dynamic";
+            "pm.max_children" = 75;
+            "pm.start_servers" = 10;
+            "pm.min_spare_servers" = 5;
+            "pm.max_spare_servers" = 20;
+            "pm.max_requests" = 500;
 
-          ; log worker's stdout, but this has a performance hit
-          catch_workers_output = yes
+            catch_workers_output = true;
+          };
         '';
+
         description = ''
           Settings for phpfpm's process manager. You might need to change this depending on the load for Matomo.
         '';
@@ -124,9 +146,12 @@ in {
   };
 
   config = mkIf cfg.enable {
-    warnings = mkIf (cfg.nginx != null && cfg.webServerUser != null) [
+    warnings = (optional (cfg.nginx != null && cfg.webServerUser != null) 
       "If services.matomo.nginx is set, services.matomo.nginx.webServerUser is ignored and should be removed."
-    ];
+    ) ++
+    (optional (!usingStructuralSettings)
+      "Using config.services.matomo.phpfpmProcessManagerConfig is deprecated and will become unsupported in a future release. Please migrate your configuration to config.services.matomo.phpfpmProcessManagerSettings."
+    );
 
     assertions = [ {
         assertion = cfg.nginx != null || cfg.webServerUser != null;
@@ -233,15 +258,15 @@ in {
       else if (cfg.webServerUser != null) then cfg.webServerUser else "";
     in {
       ${pool} = {
-        listen = phpSocket;
-        extraConfig = ''
-          listen.owner = ${socketOwner}
-          listen.group = root
-          listen.mode = 0600
-          user = ${user}
-          env[PIWIK_USER_PATH] = ${dataDir}
-          ${cfg.phpfpmProcessManagerConfig}
-        '';
+        inherit user;
+        extraConfig = mkIf (!usingStructuralSettings) cfg.phpfpmProcessManagerConfig;
+        settings = {
+          "listen.owner" = socketOwner;
+          "listen.group" = "root";
+          "listen.mode" = "0600";
+          "env[PIWIK_USER_PATH]" = dataDir;
+        }
+        // (optionalAttrs usingStructuralSettings cfg.phpfpmProcessManagerSettings);
       };
     };
 
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2c6c3a429707..9b70911976e8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -155,6 +155,7 @@ in
   #logstash = handleTest ./logstash.nix {};
   mailcatcher = handleTest ./mailcatcher.nix {};
   mathics = handleTest ./mathics.nix {};
+  matomo = handleTest ./matomo.nix {};
   matrix-synapse = handleTest ./matrix-synapse.nix {};
   mediawiki = handleTest ./mediawiki.nix {};
   memcached = handleTest ./memcached.nix {};
diff --git a/nixos/tests/matomo.nix b/nixos/tests/matomo.nix
new file mode 100644
index 000000000000..bf3654cbe2a3
--- /dev/null
+++ b/nixos/tests/matomo.nix
@@ -0,0 +1,31 @@
+import ./make-test.nix ({ pkgs, ...} : {
+  name = "matomo";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ b42 ];
+  };
+
+  nodes = {
+    matomo = { config, pkgs, ... }: {
+      services.matomo = {
+        enable = true;
+        nginx = {
+          forceSSL = false;
+          enableACME = false;
+        };
+      };
+      services.mysql = {
+        enable = true;
+        package = pkgs.mysql;
+      };
+      services.nginx.enable = true;
+    };
+  };
+
+  testScript = ''
+    $matomo->start;
+    $matomo->waitForUnit("mysql.service");
+    $matomo->waitForUnit("phpfpm-matomo.service");
+    $matomo->waitForUnit("nginx.service");
+    $matomo->succeed("curl -sSfL http://matomo/ | grep '<title>Matomo[^<]*Installation'");
+  '';
+})
