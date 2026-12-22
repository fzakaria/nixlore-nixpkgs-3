From: "DarshanCode2005" <darshanthakaregsoc2023@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calibre-web: 0.6.27 -> 0.6.28
Date: Tue, 22 Dec 2026 10:56:20 +0000
Message-ID: <605945.patch.8d09cbac812f@nixpkgs.nixlore.dev>
In-Reply-To: <605945@nixpkgs.nixlore.dev>
References: <605945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605945/commits/8d09cbac812fce6336bf46721a9a1f8ead95d591
X-GitHub-Login: DarshanCode2005
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre-web/db-migrations.patch        | 10 +++++-----
 pkgs/by-name/ca/calibre-web/default-logger.patch       |  6 +++---
 pkgs/by-name/ca/calibre-web/package.nix                | 10 ++++++----
 .../python-modules/flask-themes2/default.nix           |  2 +-
 pkgs/top-level/python-packages.nix                     |  2 +-
 5 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ca/calibre-web/db-migrations.patch b/pkgs/by-name/ca/calibre-web/db-migrations.patch
index 2e865db68da3..fa57cd5059b8 100644
--- a/pkgs/by-name/ca/calibre-web/db-migrations.patch
+++ b/pkgs/by-name/ca/calibre-web/db-migrations.patch
@@ -1,14 +1,14 @@
 diff --git a/cps/__init__.py b/cps/__init__.py
-index 1ba1f778..fd5dc2f1 100644
+index a51c555..7a18f14 100644
 --- a/cps/__init__.py
 +++ b/cps/__init__.py
-@@ -116,6 +116,9 @@ def create_app():
-     db.CalibreDB.setup_db(config.config_calibre_dir, cli_param.settings_path)
-     calibre_db.init_db()
+@@ -159,6 +159,9 @@ def create_app():
+
+     db.CalibreDB.update_config(config, config.config_calibre_dir, cli_param.settings_path)
 
 +    if os.environ.get('__RUN_MIGRATIONS_AND_EXIT'):
 +        sys.exit(0)
 +
      updater_thread.init_updater(config, web_server)
-     # Perform dry run of updater and exit afterwards
+     # Perform dry run of updater and exit afterward
      if cli_param.dry_run:
diff --git a/pkgs/by-name/ca/calibre-web/default-logger.patch b/pkgs/by-name/ca/calibre-web/default-logger.patch
index c5aecbd3d10c..9593ad4f28a7 100644
--- a/pkgs/by-name/ca/calibre-web/default-logger.patch
+++ b/pkgs/by-name/ca/calibre-web/default-logger.patch
@@ -1,10 +1,10 @@
 diff --git a/cps/logger.py b/cps/logger.py
-index b204de31..3206e2bf 100644
+index b37962a..b8140a2 100644
 --- a/cps/logger.py
 +++ b/cps/logger.py
-@@ -32,10 +32,10 @@ ACCESS_FORMATTER_TORNADO = Formatter("[%(asctime)s] %(message)s")
+@@ -31,10 +31,10 @@ ACCESS_FORMATTER_TORNADO = Formatter("[%(asctime)s] %(message)s")
  
- FORMATTER           = Formatter("[%(asctime)s] %(levelname)5s {%(name)s:%(lineno)d} %(message)s")
+ FORMATTER           = Formatter("[%(asctime)s] %(levelname)5s {%(filename)s:%(lineno)d} %(message)s")
  DEFAULT_LOG_LEVEL   = logging.INFO
 -DEFAULT_LOG_FILE    = os.path.join(_CONFIG_DIR, "calibre-web.log")
 -DEFAULT_ACCESS_LOG  = os.path.join(_CONFIG_DIR, "access.log")
diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
index 38de4cb7665a..9007ec2b7c14 100644
--- a/pkgs/by-name/ca/calibre-web/package.nix
+++ b/pkgs/by-name/ca/calibre-web/package.nix
@@ -8,14 +8,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "calibre-web";
-  version = "0.6.27";
+  version = "0.6.28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "janeczku";
     repo = "calibre-web";
     tag = finalAttrs.version;
-    hash = "sha256-ULUEQ35R+jI0nCrwYkTvmaUqpi1a/Sjvs5kWHYfTTWY=";
+    hash = "sha256-OMn2DejOvx2Mf4j+U33DG5YdkL0irUpEcJ8VTTEk+dY=";
   };
 
   patches = [
@@ -51,10 +51,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     flask-httpauth
     flask-limiter
     flask-principal
+    flask-themes2
     flask-wtf
     lxml
-    netifaces-plus
     nh3
+    psutil
     pycountry
     pypdf
     python-magic
@@ -105,6 +106,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ];
 
     metadata = with python3Packages; [
+      beautifulsoup4
       faust-cchardet
       html2text
       markdown2
@@ -124,7 +126,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "apscheduler"
-    "bleach"
     "certifi"
     "chardet"
     "cryptography"
@@ -136,6 +137,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "requests"
     "tornado"
     "unidecode"
+    "urllib3"
     "wand"
   ];
 
diff --git a/pkgs/development/python-modules/flask-themes2/default.nix b/pkgs/development/python-modules/flask-themes2/default.nix
index 779c3aad561b..4fb4aba8c807 100644
--- a/pkgs/development/python-modules/flask-themes2/default.nix
+++ b/pkgs/development/python-modules/flask-themes2/default.nix
@@ -34,4 +34,4 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ darshancode2005 ];
   };
-})
\ No newline at end of file
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 107a4acfe4fe..7e40c93614ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6500,7 +6500,7 @@ self: super: with self; {
   flask-testing = callPackage ../development/python-modules/flask-testing { };
 
   flask-themer = callPackage ../development/python-modules/flask-themer { };
-  
+
   flask-themes2 = callPackage ../development/python-modules/flask-themes2 { };
 
   flask-unsign = callPackage ../development/python-modules/flask-unsign { };
