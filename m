From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] isso: module & init at 0.9.10
Date: Tue, 01 Mar 2016 01:22:21 +0000
Message-ID: <13587.patch.dd2a015d2749@nixpkgs.nixlore.dev>
In-Reply-To: <13587@nixpkgs.nixlore.dev>
References: <13587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13587/commits/dd2a015d27499937eeb141e593e8e0c31e9c5991
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix               |  2 +
 nixos/modules/module-list.nix            |  1 +
 nixos/modules/services/web-apps/isso.nix | 89 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 pkgs/top-level/python-packages.nix       | 59 ++++++++++++++++
 5 files changed, 153 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/isso.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 6ae37f273df0..a1f4fdb19360 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -253,6 +253,7 @@
       pdnsd = 229;
       octoprint = 230;
       avahi-autoipd = 231;
+      isso = 232;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -481,6 +482,7 @@
       cfdyndns = 227;
       pdnsd = 229;
       octoprint = 230;
+      isso = 232;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 88e01069b264..e55a51844b9d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -423,6 +423,7 @@
   ./services/ttys/agetty.nix
   ./services/ttys/gpm.nix
   ./services/ttys/kmscon.nix
+  ./services/web-apps/isso.nix
   ./services/web-apps/pump.io.nix
   ./services/web-servers/apache-httpd/default.nix
   ./services/web-servers/fcgiwrap.nix
diff --git a/nixos/modules/services/web-apps/isso.nix b/nixos/modules/services/web-apps/isso.nix
new file mode 100644
index 000000000000..dadd459c0ee0
--- /dev/null
+++ b/nixos/modules/services/web-apps/isso.nix
@@ -0,0 +1,89 @@
+{ lib, config, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.isso;
+
+  user = "isso";
+  desc = "Isso commenting server";
+  home = "/var/lib/isso";
+  db = "${home}/comments.db";
+
+  config' = pkgs.runCommand "isso.cfg" {} (''
+    echo '[general]' >> $out
+    echo 'dbpath = ${db}' >> $out
+  ''
+  + optionalString (cfg.hosts != []) ''
+    echo 'host = ${concatMapStrings (h: "\n  " + h) cfg.hosts}' >> $out
+  '' + ''
+    echo '${cfg.configGeneral}' | sed '/dbpath.*=/d' >> $out
+    echo
+    echo '${cfg.config}' >> $out
+  '');
+
+in
+{
+  options = {
+
+    services.isso = {
+      enable = mkEnableOption "isso";
+
+      hosts = mkOption {
+        type = with types; listOf string;
+        description = ''
+          List of websites Isso should run on (from [general] config).
+        '';
+        default = [];
+      };
+
+      config = mkOption {
+        type = types.lines;
+        description = ''
+          INI-style isso config, without the [general] section.
+        '';
+      };
+
+      configGeneral = mkOption {
+        type = types.lines;
+        default = "";
+        description = ''
+          The content of [general], dbpath is overwritten to ${db}.
+        '';
+      };
+    };
+
+  };
+
+  config =
+   mkIf cfg.enable {
+
+    systemd.services.isso = {
+      description = desc;
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      restartIfChanged = true;
+
+      serviceConfig = {
+        # TODO: wsgi support
+        ExecStart = ''
+          ${pkgs.pythonPackages.isso}/bin/isso -c "${config'}" run
+        '';
+        User = user;
+        Group = user;
+        PrivateTmp = true;
+      };
+    };
+
+    users.users.isso = {
+     description = desc;
+     group = user;
+     uid = config.ids.uids.isso;
+     home = home;
+     createHome = true;
+    };
+    users.groups.isso.gid = config.ids.gids.isso;
+
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0e9b022f462..5ed6cd5e7b3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9550,6 +9550,8 @@ let
 
   ircdHybrid = callPackage ../servers/irc/ircd-hybrid { };
 
+  isso = pythonPackages.isso;
+
   jboss = callPackage ../servers/http/jboss { };
 
   jboss_mysql_jdbc = callPackage ../servers/http/jboss/jdbc/mysql { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ff2fe1e840af..aa72c7edeb1f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5945,6 +5945,34 @@ in modules // {
     };
   };
 
+  isso = buildPythonPackage rec {
+    name = "isso-${meta.version}";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/i/isso/isso-${meta.version}.tar.gz";
+      sha256 = "1dyz4745fn4vrpl3brsvvq9lv0ikr6lippz31yzpmlr2ndjx231w";
+    };
+
+    outputs = [ "out" "js" ];
+
+    preInstall = ''
+      mkdir -p $js
+      mv ./isso/js/* $js
+      rmdir ./isso/js
+    '';
+
+    propagatedBuildInputs = with self; [ html5lib itsdangerous misaka1 configparser ipaddr werkzeug sqlite3 ];
+
+
+    meta = {
+      description = "Lightweight Disqus alternative";
+      homepage = "https://posativ.org/isso/";
+      version = "0.9.10";
+      maintainers = with maintainers; [ profpatsch ];
+      license = licenses.mit;
+    };
+  };
+
   itsdangerous = buildPythonPackage rec {
     name = "itsdangerous-0.24";
 
@@ -11573,6 +11601,37 @@ in modules // {
     };
   };
 
+  misaka =
+    let misakaPkg = version: sha:
+      buildPythonPackage rec {
+      name = "misaka-${meta.version}";
+
+      src = pkgs.fetchFromGitHub {
+        owner = "FSX";
+        repo = "misaka";
+        rev = "v${version}";
+        sha256 = sha;
+      };
+
+      propagatedBuildInputs = with self; [ cffi ];
+
+      doCheck = false;
+
+      meta = {
+        description = "A Python binding for Hoedown";
+        homepage = "http://misaka.61924.nl/";
+        version = version;
+        maintainer = with maintainers; [ profpatsch ];
+        license = licenses.mit;
+      };
+    };
+  in {
+    misaka1 = misakaPkg "1.0.2" "15w3l3k6fpyg7vpijwrbjya18g4a72xc9i26ghll7pv7pdklaxfs";
+    misaka2 = misakaPkg "2.0.0" "01fhj8bvbics2hanagyk7n95fhmw9cawhb92x0jc0sqp8nvm9cbv";
+  };
+
+  inherit (self.misaka) misaka1 misaka2;
+
   munch = buildPythonPackage rec {
     name = "munch-${version}";
     version = "2.0.4";
