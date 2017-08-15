From: "Albert Peschar" <albert@peschar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] graphite_web: move overrides to service
Date: Tue, 15 Aug 2017 14:21:51 +0000
Message-ID: <28297.patch.9b0eebabbc7b@nixpkgs.nixlore.dev>
In-Reply-To: <28297@nixpkgs.nixlore.dev>
References: <28297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28297/commits/9b0eebabbc7b4c82a5df79c2974411666bfdc105
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/monitoring/graphite.nix  | 21 ++++++++++++-------
 pkgs/top-level/python-packages.nix            |  2 +-
 2 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
index 05cf63d88456..0153b6ddd297 100644
--- a/nixos/modules/services/monitoring/graphite.nix
+++ b/nixos/modules/services/monitoring/graphite.nix
@@ -63,6 +63,13 @@ let
     GRAPHITE_STORAGE_DIR = dataDir;
   };
 
+  pythonPackages = pkgs.python27Packages.override {
+    overrides = self: super: {
+      django = super.django_1_8;
+      django_tagging = super.django_tagging.override { django = self.django; };
+    };
+  };
+
 in {
 
   ###### interface
@@ -457,14 +464,14 @@ in {
           PYTHONPATH = let
               penv = pkgs.python.buildEnv.override {
                 extraLibs = [
-                  pkgs.python27Packages.graphite_web
-                  pkgs.python27Packages.pysqlite
+                  pythonPackages.graphite_web
+                  pythonPackages.pysqlite
                 ];
               };
               penvPack = "${penv}/${pkgs.python.sitePackages}";
               # opt/graphite/webapp contains graphite/settings.py
               # explicitly adding pycairo in path because it cannot be imported via buildEnv
-            in "${penvPack}/opt/graphite/webapp:${penvPack}:${pkgs.pythonPackages.pycairo}/${pkgs.python.sitePackages}";
+            in "${penvPack}/opt/graphite/webapp:${penvPack}:${pythonPackages.pycairo}/${pkgs.python.sitePackages}";
           DJANGO_SETTINGS_MODULE = "graphite.settings";
           GRAPHITE_CONF_DIR = configDir;
           GRAPHITE_STORAGE_DIR = dataDir;
@@ -472,7 +479,7 @@ in {
         };
         serviceConfig = {
           ExecStart = ''
-            ${pkgs.python27Packages.waitress}/bin/waitress-serve \
+            ${pythonPackages.waitress}/bin/waitress-serve \
             --host=${cfg.web.listenAddress} --port=${toString cfg.web.port} \
             --call django.core.wsgi:get_wsgi_application'';
           User = "graphite";
@@ -485,10 +492,10 @@ in {
             chmod 0700 ${dataDir}/{whisper/,log/webapp/}
 
             # populate database
-            ${pkgs.python27Packages.django_1_8}/bin/django-admin.py syncdb --noinput
+            ${pythonPackages.django}/bin/django-admin.py syncdb --noinput
 
             # create index
-            ${pkgs.python27Packages.graphite_web}/bin/build-index.sh
+            ${pythonPackages.graphite_web}/bin/build-index.sh
 
             chown -R graphite:graphite ${cfg.dataDir}
 
@@ -497,7 +504,7 @@ in {
         '';
       };
 
-      environment.systemPackages = [ pkgs.python27Packages.graphite_web ];
+      environment.systemPackages = [ pythonPackages.graphite_web ];
     })
 
     (mkIf cfg.api.enable {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 878313df2a71..db7987294504 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -25660,7 +25660,7 @@ EOF
       sha256 = "0q8bwlj75jqyzmazfsi5sa26xl58ssa8wdxm2l4j0jqyn8xpfnmc";
     };
 
-    propagatedBuildInputs = with self; [ django_1_8 (django_tagging.override { django = django_1_8; }) whisper pycairo ldap memcached pytz urllib3 cairocffi scandir pyparsing ];
+    propagatedBuildInputs = with self; [ django django_tagging whisper pycairo ldap memcached pytz urllib3 cairocffi scandir pyparsing ];
 
     postInstall = ''
       wrapProgram $out/bin/run-graphite-devel-server.py \
