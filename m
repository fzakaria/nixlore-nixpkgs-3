From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixborg: 2017-10-29 -> 2017-11-04, rename from nixbot
Date: Sat, 04 Nov 2017 17:08:55 +0000
Message-ID: <31255.patch.c9c4a95fdabd@nixpkgs.nixlore.dev>
In-Reply-To: <31255@nixpkgs.nixlore.dev>
References: <31255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31255/commits/c9c4a95fdabda1fb50836a7e8733a71fbc5ad9bc
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1703.xml  |   2 +-
 nixos/modules/module-list.nix               |   2 +-
 nixos/modules/services/web-apps/nixborg.nix | 209 ++++++++++++++++++++
 nixos/modules/services/web-apps/nixbot.nix  | 108 ----------
 pkgs/tools/misc/nixborg/default.nix         |  38 ++++
 pkgs/tools/misc/nixbot/default.nix          |  25 ---
 pkgs/top-level/all-packages.nix             |   2 +-
 7 files changed, 250 insertions(+), 136 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/nixborg.nix
 delete mode 100644 nixos/modules/services/web-apps/nixbot.nix
 create mode 100644 pkgs/tools/misc/nixborg/default.nix
 delete mode 100644 pkgs/tools/misc/nixbot/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-1703.xml b/nixos/doc/manual/release-notes/rl-1703.xml
index 6147b9830137..d79ca798baae 100644
--- a/nixos/doc/manual/release-notes/rl-1703.xml
+++ b/nixos/doc/manual/release-notes/rl-1703.xml
@@ -156,7 +156,7 @@ has the following highlights: </para>
   <listitem><para><literal>services/web-apps/atlassian/crowd.nix</literal></para></listitem>
   <listitem><para><literal>services/web-apps/atlassian/jira.nix</literal></para></listitem>
   <listitem><para><literal>services/web-apps/frab.nix</literal></para></listitem>
-  <listitem><para><literal>services/web-apps/nixbot.nix</literal></para></listitem>
+  <listitem><para><literal>services/web-apps/nixborg.nix</literal></para></listitem>
   <listitem><para><literal>services/web-apps/selfoss.nix</literal></para></listitem>
   <listitem><para><literal>services/web-apps/quassel-webserver.nix</literal></para></listitem>
   <listitem><para><literal>services/x11/unclutter-xfixes.nix</literal></para></listitem>
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e66a2ba272a1..7499b2bad425 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -599,7 +599,7 @@
   ./services/web-apps/atlassian/jira.nix
   ./services/web-apps/frab.nix
   ./services/web-apps/mattermost.nix
-  ./services/web-apps/nixbot.nix
+  ./services/web-apps/nixborg.nix
   ./services/web-apps/nexus.nix
   ./services/web-apps/pgpkeyserver-lite.nix
   ./services/web-apps/piwik.nix
diff --git a/nixos/modules/services/web-apps/nixborg.nix b/nixos/modules/services/web-apps/nixborg.nix
new file mode 100644
index 000000000000..f0c5e87dcfd1
--- /dev/null
+++ b/nixos/modules/services/web-apps/nixborg.nix
@@ -0,0 +1,209 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.nixborg;
+  productionCfg = pkgs.writeText "production.cfg" ''
+    NIXBORG_BOT_NAME = '${cfg.botName}'
+    NIXBORG_REPO = '${cfg.repo}'
+    NIXBORG_PR_REPO = '${cfg.prRepo}'
+    NIXBORG_PUBLIC_URL = '${cfg.publicUrl}'
+    NIXBORG_REPO_DIR = '${cfg.dataDir}/repositories'
+    NIXBORG_NIXEXPR_PATH = '${cfg.nixexprPath}'
+    NIXBORG_HYDRA_PROJECT = '${cfg.hydraProject}'
+    NIXBORG_GITHUB_TOKEN = '${cfg.githubToken}'
+    NIXBORG_GITHUB_SECRET = '${cfg.githubSecret}'
+    NIXBORG_GITHUB_WRITE_COMMENTS = True
+    NIXBORG_RECEIVER_KEY = '${cfg.receiver.key}'
+    NIXBORG_RECEIVER_URL = '${cfg.receiverURL}'
+  '';
+in {
+  options = {
+    services.nixborg = {
+      enable = mkEnableOption "nixborg";
+
+      botName = mkOption {
+        type = types.str;
+        description = "The bot's github user account name.";
+        default = "nixborg";
+      };
+
+      githubToken = mkOption {
+        type = types.str;
+        description = "The bot's github user account token.";
+        example = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
+      };
+
+      githubSecret = mkOption {
+        type = types.str;
+        description = "The github webhook's secret key used for autheticating webhooks";
+        example = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
+      };
+
+      repo = mkOption {
+        type = types.str;
+        description = "The github repository to check for PRs.";
+        example = "nixos/nixpkgs";
+      };
+
+      prRepo = mkOption {
+        type = types.str;
+        description = "The github repository to push the PRs to.";
+        example = "nixos/nixpkgs-pr";
+      };
+
+      publicUrl = mkOption {
+        type = types.str;
+        description = "The public URL the bot is reachable at (Github hook endpoint).";
+        example = "https://nixborg.nixos.org";
+      };
+
+      dataDir = mkOption {
+        type = types.path;
+        description = "The directory the repositories are stored in.";
+        default = "/var/lib/nixborg";
+      };
+
+      nixexprPath = mkOption {
+        type = types.str;
+        description = "Path to the nix expression to test.";
+        default = "nixos/release-combined.nix";
+      };
+
+      hydraProject = mkOption {
+        type = types.str;
+        description = "Hydra project to create the jobsets in.";
+        default = "nixos";
+      };
+
+      receiverURL = mkOption {
+        type = types.str;
+        description = "URL to the Hydra server running the receiver.";
+        default = "https://hydra.example.com";
+      };
+
+      receiver = {
+        enable = mkEnableOption "nixborg receiver for jobset creation on hydra";
+        listenAddr = mkOption {
+          type = types.str;
+          description = "Address for the receiver to listen on.";
+          default = "127.0.0.1";
+        };
+        port = mkOption {
+          type = types.int;
+          description = "Port for the receiver to listen on.";
+          default = 7000;
+        };
+        key = mkOption {
+          type = types.str;
+          description = "PSK to be used for HMAC authentication of the bot with the receiver";
+        };
+      };
+    };
+  };
+
+  config = let
+    env = pkgs.python3.buildEnv.override {
+      extraLibs = [ pkgs.nixborg.server ];
+    };
+    uwsgi = pkgs.uwsgi.override { plugins = [ "python3" ]; };
+    uwsgienv = uwsgi.python3.buildEnv.override {
+      extraLibs = [ pkgs.nixborg.server uwsgi ];
+    };
+    nixborgUwsgi = pkgs.writeText "uwsgi.json" (builtins.toJSON {
+      uwsgi = {
+        plugins = [ "python3" ];
+        pythonpath = "${uwsgienv}/${uwsgi.python3.sitePackages}";
+        uid = "nixborg";
+        socket = "/run/nixborg/uwsgi.socket";
+        chown-socket = "nixborg:nginx";
+        chmod-socket = 770;
+        chdir = "${cfg.dataDir}";
+        mount = "/=nixborg:app";
+        env = "NIXBORG_SETTINGS=${productionCfg}";
+        manage-script-name = true;
+        master = true;
+        processes = 4;
+        stats = "/run/nixborg/stats.socket";
+        no-orphans = true;
+        vacuum = true;
+        logger = "syslog";
+      };
+    });
+  in mkMerge [
+    (mkIf cfg.enable {
+      users.extraUsers.nixborg = {
+        createHome = true;
+        home = cfg.dataDir;
+      };
+
+      services.redis.enable = true;
+
+      systemd.tmpfiles.rules = [
+        "d /run/nixborg 0755 nixborg nogroup -"
+      ];
+
+      systemd.services.nixborg = {
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          Type = "notify";
+          Restart = "on-failure";
+          KillSignal = "SIGQUIT";
+          StandardError = "syslog";
+          NotifyAccess = "all";
+          ExecStart = "${uwsgi}/bin/uwsgi --json ${nixborgUwsgi}";
+          PrivateDevices = "yes";
+          PrivateTmp = "yes";
+          ProtectSystem = "full";
+          ProtectHome = "yes";
+          NoNewPrivileges = "yes";
+          ReadWritePaths = "/run/nixborg /var/lib/nixborg";
+        };
+      };
+
+      systemd.services.nixborg-workers = {
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        script = ''
+          ${env}/bin/celery -A nixborg.celery worker -E -l INFO
+        '';
+        path = [ pkgs.git pkgs.hydra ];
+        environment = {
+          FLASK_APP = "nixborg";
+          NIXBORG_SETTINGS = productionCfg;
+        };
+
+        serviceConfig = {
+          User = "nixborg";
+          Group = "nogroup";
+        };
+      };
+    })
+    (mkIf cfg.receiver.enable {
+      users.extraUsers.nixborg-receiver = { extraGroups = [ "hydra" ]; };
+      services.postgresql.identMap = ''
+        hydra-users nixborg-receiver hydra
+      '';
+
+      systemd.services.nixborg-receiver = {
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        path = [ pkgs.hydra ];
+        environment = {
+          NIXBORG_RECEIVER_PORT = toString cfg.receiver.port;
+          NIXBORG_RECEIVER_ADDRESS = cfg.receiver.listenAddr;
+          NIXBORG_RECEIVER_KEY = cfg.receiver.key;
+        } // config.systemd.services.hydra-evaluator.environment;
+
+        serviceConfig = {
+          User = "nixborg-receiver";
+          Group = "hydra";
+          ExecStart = "${pkgs.nixborg.receiver}/bin/nixborg-receiver";
+          Restart = "always";
+        };
+      };
+    })
+  ];
+}
diff --git a/nixos/modules/services/web-apps/nixbot.nix b/nixos/modules/services/web-apps/nixbot.nix
deleted file mode 100644
index 78a37de95ffb..000000000000
--- a/nixos/modules/services/web-apps/nixbot.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.nixbot;
-  productionCfg = pkgs.writeText "production.cfg" ''
-    NIXBOT_BOT_NAME = '${cfg.botName}'
-    NIXBOT_REPO = '${cfg.repo}'
-    NIXBOT_PUBLIC_URL = '${cfg.publicUrl}'
-    NIXBOT_REPO_DIR = '${cfg.dataDir}/repositories'
-    NIXBOT_GITHUB_TOKEN = '${cfg.githubToken}'
-    NIXBOT_GITHUB_SECRET = 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa'
-    NIXBOT_GITHUB_WRITE_COMMENTS = True
-  '';
-in {
-  options = {
-    services.nixbot = {
-      enable = mkEnableOption "nixbot";
-
-      botName = mkOption {
-        type = types.str;
-        description = "The bot's github user account name.";
-        default = "nixbot";
-      };
-
-      githubToken = mkOption {
-        type = types.str;
-        description = "The bot's github user account token.";
-        example = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
-      };
-
-      repo = mkOption {
-        type = types.str;
-        description = "The github repository to check for PRs.";
-        example = "nixos/nixpkgs";
-      };
-
-      publicUrl = mkOption {
-        type = types.str;
-        description = "The public URL the bot is reachable at (Github hook endpoint).";
-        example = "https://nixbot.nixos.org";
-      };
-
-      dataDir = mkOption {
-        type = types.path;
-        description = "The directory the repositories are stored in.";
-        default = "/var/lib/nixbot";
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    users.extraUsers.nixbot = {
-      createHome = true;
-      home = cfg.dataDir;
-    };
-
-    services.redis.enable = true;
-
-    systemd.services.nixbot = let
-      env = pkgs.python3.buildEnv.override {
-        extraLibs = [ pkgs.nixbot ];
-      };
-    in {
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      script = ''
-        ${env}/bin/python -m flask run
-      '';
-      environment = {
-        NIXBOT_SETTINGS = productionCfg;
-        FLASK_APP = "nixbot";
-      };
-
-      serviceConfig = {
-        User = "nixbot";
-        Group = "nogroup";
-      };
-    };
-
-    services.postgresql.identMap = ''
-      hydra-users nixbot hydra
-    '';
-
-    systemd.services.nixbot-workers = let
-      env = pkgs.python3.buildEnv.override {
-        extraLibs = [ pkgs.nixbot ];
-      };
-    in {
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      script = ''
-        ${env}/bin/celery -A nixbot.celery worker -E -l INFO
-      '';
-      path = [ pkgs.git pkgs.hydra ];
-      environment = {
-        FLASK_APP = "nixbot";
-        NIXBOT_SETTINGS = productionCfg;
-      } // config.systemd.services.hydra-evaluator.environment;
-
-      serviceConfig = {
-        User = "nixbot";
-        Group = "nogroup";
-      };
-    };
-  };
-}
diff --git a/pkgs/tools/misc/nixborg/default.nix b/pkgs/tools/misc/nixborg/default.nix
new file mode 100644
index 000000000000..85903274b8dc
--- /dev/null
+++ b/pkgs/tools/misc/nixborg/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, python3, fetchFromGitHub }:
+
+let
+  server = python3.pkgs.buildPythonApplication rec {
+    name = "nixborg-${version}";
+    src = fetchFromGitHub {
+      owner = "mayflower";
+      repo = "nixborg";
+      rev = "c328967e6df6f8467aab8d899fdb8d2e8c6f8b9c";
+      sha256 = "0n87fc1x6rll2x18ij04lw2p1fsah2lw94nygl5i00gslhjgfbc7";
+    };
+    version = "2017-11-04";
+
+    propagatedBuildInputs = with python3.pkgs; [
+      PyGithub flask flask_migrate flask_sqlalchemy celery redis requests
+    ];
+
+    doCheck = false;
+
+    meta = with stdenv.lib; {
+      description = "Github bot for reviewing/testing pull requests with the help of Hydra";
+      maintainers = with maintainers; [ domenkozar fpletz globin ];
+      license = licenses.asl20;
+      homepage = https://github.com/mayflower/nixborg;
+    };
+  };
+  receiver = stdenv.mkDerivation rec {
+    name = "nixborg-receiver-${version}";
+    inherit (server) src version meta;
+
+    buildInputs = [ python3 ];
+    dontBuild = true;
+
+    installPhase = ''
+      install -vD nixborg/receiver.py $out/bin/nixborg-receiver
+    '';
+  };
+in { inherit server receiver; }
diff --git a/pkgs/tools/misc/nixbot/default.nix b/pkgs/tools/misc/nixbot/default.nix
deleted file mode 100644
index 2f4984c545e5..000000000000
--- a/pkgs/tools/misc/nixbot/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, python3, fetchFromGitHub }:
-
-python3.pkgs.buildPythonApplication rec {
-  name = "nixbot-unstable-2017-10-29";
-
-  src = fetchFromGitHub {
-    owner = "mayflower";
-    repo = "nixbot";
-    rev = "1996d718ff692a5840efa691418526a4faafc89f";
-    sha256 = "1jajkpl86nd9d7y1qzx8w8c3ak5hfb365kqlmvq6snvx4j1q4aw0";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    PyGithub flask flask_migrate flask_sqlalchemy celery redis
-  ];
-
-  doCheck = false;
-
-  meta = with stdenv.lib; {
-    description = "Github bot for reviewing/testing pull requests with the help of Hydra";
-    maintainers = with maintainers; [ domenkozar fpletz globin ];
-    license = licenses.asl20;
-    homepage = https://github.com/mayflower/nixbot;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e87a3f73472f..45d555526397 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3567,7 +3567,7 @@ with pkgs;
 
   nitrogen = callPackage ../tools/X11/nitrogen {};
 
-  nixbot = callPackage ../tools/misc/nixbot {};
+  nixborg = callPackages ../tools/misc/nixborg {};
 
   notify-desktop = callPackage ../tools/misc/notify-desktop {};
 
