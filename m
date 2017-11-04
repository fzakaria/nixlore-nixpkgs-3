From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixbot: 2016-10-09 -> 2017-10-29
Date: Sat, 04 Nov 2017 17:08:54 +0000
Message-ID: <31255.patch.7a2c044de141@nixpkgs.nixlore.dev>
In-Reply-To: <31255@nixpkgs.nixlore.dev>
References: <31255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31255/commits/7a2c044de14156d26997bcf29dc7aaba7d69ed95
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nixbot.nix | 127 +++++++--------------
 pkgs/tools/misc/nixbot/default.nix         |  18 +--
 2 files changed, 52 insertions(+), 93 deletions(-)

diff --git a/nixos/modules/services/web-apps/nixbot.nix b/nixos/modules/services/web-apps/nixbot.nix
index 0592d01bf369..78a37de95ffb 100644
--- a/nixos/modules/services/web-apps/nixbot.nix
+++ b/nixos/modules/services/web-apps/nixbot.nix
@@ -4,74 +4,14 @@ with lib;
 
 let
   cfg = config.services.nixbot;
-  pyramidIni = ''
-    ###
-    # app configuration
-    # http://docs.pylonsproject.org/projects/pyramid/en/1.7-branch/narr/environment.html
-    ###
-
-    [app:main]
-    use = egg:nixbot
-
-    nixbot.github_token = ${cfg.githubToken}
-    nixbot.bot_name = ${cfg.botName}
-    nixbot.repo = ${cfg.repo}
-    nixbot.pr_repo = ${cfg.prRepo}
-    nixbot.hydra_jobsets_repo = ${cfg.hydraJobsetsRepo}
-    nixbot.github_secret = justnotsorandom
-    nixbot.public_url = ${cfg.publicUrl}
-    nixbot.repo_dir = ${cfg.repoDir}
-
-    pyramid.reload_templates = false
-    pyramid.debug_authorization = false
-    pyramid.debug_notfound = false
-    pyramid.debug_routematch = false
-    pyramid.default_locale_name = en
-
-    # By default, the toolbar only appears for clients from IP addresses
-    # '127.0.0.1' and '::1'.
-    # debugtoolbar.hosts = 127.0.0.1 ::1
-
-    ###
-    # wsgi server configuration
-    ###
-
-    [server:main]
-    use = egg:waitress#main
-    host = 0.0.0.0
-    port = 6543
-
-    ###
-    # logging configuration
-    # http://docs.pylonsproject.org/projects/pyramid/en/1.7-branch/narr/logging.html
-    ###
-
-    [loggers]
-    keys = root, nixbot
-
-    [handlers]
-    keys = console
-
-    [formatters]
-    keys = generic
-
-    [logger_root]
-    level = INFO
-    handlers = console
-
-    [logger_nixbot]
-    level = INFO
-    handlers =
-    qualname = nixbot
-
-    [handler_console]
-    class = StreamHandler
-    args = (sys.stderr,)
-    level = NOTSET
-    formatter = generic
-
-    [formatter_generic]
-    format = %(asctime)s %(levelname)-5.5s [%(name)s:%(lineno)s][%(threadName)s] %(message)s
+  productionCfg = pkgs.writeText "production.cfg" ''
+    NIXBOT_BOT_NAME = '${cfg.botName}'
+    NIXBOT_REPO = '${cfg.repo}'
+    NIXBOT_PUBLIC_URL = '${cfg.publicUrl}'
+    NIXBOT_REPO_DIR = '${cfg.dataDir}/repositories'
+    NIXBOT_GITHUB_TOKEN = '${cfg.githubToken}'
+    NIXBOT_GITHUB_SECRET = 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa'
+    NIXBOT_GITHUB_WRITE_COMMENTS = True
   '';
 in {
   options = {
@@ -96,25 +36,13 @@ in {
         example = "nixos/nixpkgs";
       };
 
-      prRepo = mkOption {
-        type = types.str;
-        description = "The github repository to push the testing branches to.";
-        example = "nixos/nixpkgs-pr";
-      };
-
-      hydraJobsetsRepo = mkOption {
-        type = types.str;
-        description = "The github repository to push the hydra jobset definitions to.";
-        example = "nixos/hydra-jobsets";
-      };
-
       publicUrl = mkOption {
         type = types.str;
         description = "The public URL the bot is reachable at (Github hook endpoint).";
         example = "https://nixbot.nixos.org";
       };
 
-      repoDir = mkOption {
+      dataDir = mkOption {
         type = types.path;
         description = "The directory the repositories are stored in.";
         default = "/var/lib/nixbot";
@@ -125,9 +53,11 @@ in {
   config = mkIf cfg.enable {
     users.extraUsers.nixbot = {
       createHome = true;
-      home = cfg.repoDir;
+      home = cfg.dataDir;
     };
 
+    services.redis.enable = true;
+
     systemd.services.nixbot = let
       env = pkgs.python3.buildEnv.override {
         extraLibs = [ pkgs.nixbot ];
@@ -136,13 +66,42 @@ in {
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       script = ''
-        ${env}/bin/pserve ${pkgs.writeText "production.ini" pyramidIni}
+        ${env}/bin/python -m flask run
+      '';
+      environment = {
+        NIXBOT_SETTINGS = productionCfg;
+        FLASK_APP = "nixbot";
+      };
+
+      serviceConfig = {
+        User = "nixbot";
+        Group = "nogroup";
+      };
+    };
+
+    services.postgresql.identMap = ''
+      hydra-users nixbot hydra
+    '';
+
+    systemd.services.nixbot-workers = let
+      env = pkgs.python3.buildEnv.override {
+        extraLibs = [ pkgs.nixbot ];
+      };
+    in {
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      script = ''
+        ${env}/bin/celery -A nixbot.celery worker -E -l INFO
       '';
+      path = [ pkgs.git pkgs.hydra ];
+      environment = {
+        FLASK_APP = "nixbot";
+        NIXBOT_SETTINGS = productionCfg;
+      } // config.systemd.services.hydra-evaluator.environment;
 
       serviceConfig = {
         User = "nixbot";
         Group = "nogroup";
-        PermissionsStartOnly = true;
       };
     };
   };
diff --git a/pkgs/tools/misc/nixbot/default.nix b/pkgs/tools/misc/nixbot/default.nix
index 554aa0bccee2..2f4984c545e5 100644
--- a/pkgs/tools/misc/nixbot/default.nix
+++ b/pkgs/tools/misc/nixbot/default.nix
@@ -1,17 +1,17 @@
-{ stdenv, python3Packages, fetchFromGitHub }:
+{ stdenv, python3, fetchFromGitHub }:
 
-python3Packages.buildPythonApplication rec {
-  name = "nixbot-unstable-2016-10-09";
+python3.pkgs.buildPythonApplication rec {
+  name = "nixbot-unstable-2017-10-29";
 
   src = fetchFromGitHub {
-    owner = "domenkozar";
+    owner = "mayflower";
     repo = "nixbot";
-    rev = "dc490e4954cb08f0eff97f74ad39dedb54670aa9";
-    sha256 = "1l8rlhd2b7x5m79vb2vgszachygasv0pk8drnwgxyvsn0k88xcan";
+    rev = "1996d718ff692a5840efa691418526a4faafc89f";
+    sha256 = "1jajkpl86nd9d7y1qzx8w8c3ak5hfb365kqlmvq6snvx4j1q4aw0";
   };
 
-  propagatedBuildInputs = with python3Packages; [
-    pygit2 pyramid waitress github3_py
+  propagatedBuildInputs = with python3.pkgs; [
+    PyGithub flask flask_migrate flask_sqlalchemy celery redis
   ];
 
   doCheck = false;
@@ -20,6 +20,6 @@ python3Packages.buildPythonApplication rec {
     description = "Github bot for reviewing/testing pull requests with the help of Hydra";
     maintainers = with maintainers; [ domenkozar fpletz globin ];
     license = licenses.asl20;
-    homepage = https://github.com/domenkozar/nixbot;
+    homepage = https://github.com/mayflower/nixbot;
   };
 }
