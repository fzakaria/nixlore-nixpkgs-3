From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] graphite-web: use django-2.0
Date: Mon, 24 Dec 2018 23:36:51 +0000
Message-ID: <52799.patch.3d146016c18d@nixpkgs.nixlore.dev>
In-Reply-To: <52799@nixpkgs.nixlore.dev>
References: <52799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52799/commits/3d146016c18d63a84c8747896882c3ab5f7069f0
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/monitoring/graphite.nix  | 32 +++++++++----------
 .../python-modules/carbon/default.nix         |  6 ++--
 .../development/python-modules/django/1_8.nix | 30 -----------------
 .../python-modules/graphite-web/default.nix   | 17 ++++++----
 .../waitress-django/default.nix               |  4 +--
 pkgs/top-level/python-packages.nix            | 12 +++----
 6 files changed, 35 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/development/python-modules/django/1_8.nix

diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
index cdc98b407e90..4551a86bc73d 100644
--- a/nixos/modules/services/monitoring/graphite.nix
+++ b/nixos/modules/services/monitoring/graphite.nix
@@ -60,7 +60,7 @@ let
   carbonEnv = {
     PYTHONPATH = let
       cenv = pkgs.python.buildEnv.override {
-        extraLibs = [ pkgs.python27Packages.carbon ];
+        extraLibs = [ pkgs.python3Packages.carbon ];
       };
       cenvPack =  "${cenv}/${pkgs.python.sitePackages}";
     # opt/graphite/lib contains twisted.plugins.carbon-cache
@@ -130,7 +130,7 @@ in {
       finders = mkOption {
         description = "List of finder plugins to load.";
         default = [];
-        example = literalExample "[ pkgs.python27Packages.influxgraph ]";
+        example = literalExample "[ pkgs.python3Packages.influxgraph ]";
         type = types.listOf types.package;
       };
 
@@ -157,8 +157,8 @@ in {
 
       package = mkOption {
         description = "Package to use for graphite api.";
-        default = pkgs.python27Packages.graphite_api;
-        defaultText = "pkgs.python27Packages.graphite_api";
+        default = pkgs.python3Packages.graphite_api;
+        defaultText = "pkgs.python3Packages.graphite_api";
         type = types.package;
       };
 
@@ -460,13 +460,13 @@ in {
     })
 
     (mkIf cfg.web.enable (let
-      python27' = pkgs.python27.override {
+      python3' = pkgs.python3.override {
         packageOverrides = self: super: {
-          django = self.django_1_8;
-          django_tagging = self.django_tagging_0_4_3;
+          django = self.django_2_0;
+          django_tagging = self.django_tagging_0_4_6;
         };
       };
-      pythonPackages = python27'.pkgs;
+      pythonPackages = python3'.pkgs;
     in {
       systemd.services.graphiteWeb = {
         description = "Graphite Web Interface";
@@ -475,19 +475,19 @@ in {
         path = [ pkgs.perl ];
         environment = {
           PYTHONPATH = let
-              penv = pkgs.python.buildEnv.override {
+              penv = python3'.buildEnv.override {
                 extraLibs = [
                   pythonPackages.graphite-web
-                  pythonPackages.pysqlite
+                  # TODO: do we need this? pythonPackages.pysqlite
                 ];
               };
-              penvPack = "${penv}/${pkgs.python.sitePackages}";
+              penvPack = "${penv}/${python3'.sitePackages}";
             in concatStringsSep ":" [
                  "${graphiteLocalSettingsDir}"
                  "${penvPack}/opt/graphite/webapp"
                  "${penvPack}"
                  # explicitly adding pycairo in path because it cannot be imported via buildEnv
-                 "${pkgs.pythonPackages.pycairo}/${pkgs.python.sitePackages}"
+                 "${pythonPackages.pycairo}/${python3'.sitePackages}"
                ];
           DJANGO_SETTINGS_MODULE = "graphite.settings";
           GRAPHITE_CONF_DIR = configDir;
@@ -496,7 +496,7 @@ in {
         };
         serviceConfig = {
           ExecStart = ''
-            ${pkgs.python27Packages.waitress-django}/bin/waitress-serve-django \
+            ${pythonPackages.waitress-django}/bin/waitress-serve-django \
               --host=${cfg.web.listenAddress} --port=${toString cfg.web.port}
           '';
           User = "graphite";
@@ -508,7 +508,7 @@ in {
             mkdir -p ${dataDir}/{whisper/,log/webapp/}
             chmod 0700 ${dataDir}/{whisper/,log/webapp/}
 
-            ${pkgs.pythonPackages.django_1_8}/bin/django-admin.py migrate --noinput
+            ${pythonPackages.django_2_0}/bin/django-admin.py migrate --noinput
 
             chown -R graphite:graphite ${dataDir}
 
@@ -518,7 +518,7 @@ in {
           # Only collect static files when graphite_web changes.
           if ! [ "${dataDir}/current_graphite_web" -ef "${pythonPackages.graphite-web}" ]; then
             mkdir -p ${staticDir}
-            ${pkgs.pythonPackages.django_1_8}/bin/django-admin.py collectstatic  --noinput --clear
+            ${pythonPackages.django_2_0}/bin/django-admin.py collectstatic  --noinput --clear
             chown -R graphite:graphite ${staticDir}
             ln -sfT "${pythonPackages.graphite-web}" "${dataDir}/current_graphite_web"
           fi
@@ -544,7 +544,7 @@ in {
         };
         serviceConfig = {
           ExecStart = ''
-            ${pkgs.python27Packages.waitress}/bin/waitress-serve \
+            ${pkgs.python3Packages.waitress}/bin/waitress-serve \
             --host=${cfg.api.listenAddress} --port=${toString cfg.api.port} \
             graphite_api.app:app
           '';
diff --git a/pkgs/development/python-modules/carbon/default.nix b/pkgs/development/python-modules/carbon/default.nix
index 0398782900d5..d5c754a4a0f1 100644
--- a/pkgs/development/python-modules/carbon/default.nix
+++ b/pkgs/development/python-modules/carbon/default.nix
@@ -4,13 +4,11 @@
 
 buildPythonPackage rec {
   pname = "carbon";
-  version = "1.1.4";
-
-  disabled = isPy3k;
+  version = "1.1.5";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1b70e34ac0f0bd32a03ee14eaf1ed2c857e208984fc9761f59a95c21c5264513";
+    sha256 = "0nyg9xmqbnyr35c1x0fcic2pwr9sv273ansbnzyji9ly79ar10x8";
   };
 
   propagatedBuildInputs = [ twisted whisper txamqp cachetools urllib3 ];
diff --git a/pkgs/development/python-modules/django/1_8.nix b/pkgs/development/python-modules/django/1_8.nix
deleted file mode 100644
index 30d75e73c68d..000000000000
--- a/pkgs/development/python-modules/django/1_8.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv
-, buildPythonPackage
-, fetchurl
-, pythonOlder
-}:
-
-buildPythonPackage rec {
-  name = "Django-${version}";
-  version = "1.8.19";
-
-  src = fetchurl {
-    url = "http://www.djangoproject.com/m/releases/1.8/${name}.tar.gz";
-    sha256 = "0iy0ni9j1rnx9b06ycgbg2dkrf3qid3y2jipk9x28cykz5f4mm1k";
-  };
-
-  # too complicated to setup
-  doCheck = false;
-
-  # patch only $out/bin to avoid problems with starter templates (see #3134)
-  postFixup = ''
-    wrapPythonProgramsIn $out/bin "$out $pythonPath"
-  '';
-
-  meta = with stdenv.lib; {
-    description = "A high-level Python Web framework";
-    homepage = https://www.djangoproject.com/;
-    license = licenses.bsd0;
-  };
-
-}
diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
index 229e35b6ca47..327b72c3a548 100644
--- a/pkgs/development/python-modules/graphite-web/default.nix
+++ b/pkgs/development/python-modules/graphite-web/default.nix
@@ -1,20 +1,23 @@
 { stdenv, buildPythonPackage, fetchPypi, isPy3k, which
 , django, django_tagging, whisper, pycairo, cairocffi, ldap, memcached, pytz, urllib3, scandir
 }:
-if django.version != "1.8.19"
-|| django_tagging.version != "0.4.3"
-then throw "graphite-web should be build with django_1_8 and django_tagging_0_4_3"
+if django.version != "2.0.9"
+|| django_tagging.version != "0.4.6"
+then throw "graphite-web should be build with django_2_0 and django_tagging_0_4_6"
 else buildPythonPackage rec {
   pname = "graphite-web";
-  version = "1.1.4";
-
-  disabled = isPy3k;
+  version = "1.1.5";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4430929f954998d77aa0a61246c62d64a00a2f9464320f9a462294dd3448e522";
+    sha256 = "17drhc445by2fb6m0gsrvj9mwsfk3fdcwsmaip8sdczjj38laffl";
   };
 
+  prePatch = ''
+    substituteInPlace setup.py \
+      --replace "django-tagging==0.4.3" "django-tagging==0.4.6"
+  '';
+
   propagatedBuildInputs = [
     django django_tagging whisper pycairo cairocffi
     ldap memcached pytz urllib3 scandir
diff --git a/pkgs/development/python-modules/waitress-django/default.nix b/pkgs/development/python-modules/waitress-django/default.nix
index c230cd9cfa6e..2e9adfc9e3f9 100644
--- a/pkgs/development/python-modules/waitress-django/default.nix
+++ b/pkgs/development/python-modules/waitress-django/default.nix
@@ -1,11 +1,11 @@
-{ buildPythonPackage, django_1_8, waitress }:
+{ buildPythonPackage, django_2_0, waitress }:
 
 buildPythonPackage rec {
   pname = "waitress-django";
   version = "0.0.0";
 
   src = ./.;
-  pythonPath = [ django_1_8 waitress ];
+  pythonPath = [ django_2_0 waitress ];
   doCheck = false;
   meta.description = "A waitress WSGI server serving django";
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b8fbcaa194c1..b95de000415c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2166,8 +2166,6 @@ in {
     gdal = self.gdal;
   };
 
-  django_1_8 = callPackage ../development/python-modules/django/1_8.nix { };
-
   django-allauth = callPackage ../development/python-modules/django-allauth { };
 
   django_appconf = callPackage ../development/python-modules/django_appconf { };
@@ -2214,16 +2212,16 @@ in {
 
   django_tagging = callPackage ../development/python-modules/django_tagging { };
 
-  django_tagging_0_4_3 = if
-       self.django.version != "1.8.19"
-  then throw "django_tagging_0_4_3 should be build with django_1_8"
+  django_tagging_0_4_6 = if
+       self.django.version != "2.0.9"
+  then throw "django_tagging_0_4_6 should be build with django_2_0"
   else (callPackage ../development/python-modules/django_tagging {}).overrideAttrs (attrs: rec {
     pname = "django-tagging";
-    version = "0.4.3";
+    version = "0.4.6";
 
     src = fetchPypi {
       inherit pname version;
-      sha256 = "0617azpmp6jpg3d88v2ir97qrc9aqcs2s9gyvv9bgf2cp55khxhs";
+      sha256 = "0s7b4v45j783yaxs7rni10k24san0ya77nqz4s7zdf3jhfpk42r1";
     };
     propagatedBuildInputs = with self; [ django ];
   });
