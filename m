From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] privacyidea service: init
Date: Fri, 07 Oct 2016 08:54:20 +0000
Message-ID: <19319.patch.a1540047eee4@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/a1540047eee4c61e6e83c7c9968d38ff388079d8
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/privacyidea.nix | 181 ++++++++++++++++++
 pkgs/servers/privacyidea/default.nix          |  33 ++++
 pkgs/top-level/all-packages.nix               |   1 +
 pkgs/top-level/python-packages.nix            |  43 ++++-
 5 files changed, 253 insertions(+), 6 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/privacyidea.nix
 create mode 100644 pkgs/servers/privacyidea/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2aaf92ee200c..51a52e4c394e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -475,6 +475,7 @@
   ./services/web-apps/atlassian/confluence.nix
   ./services/web-apps/atlassian/jira.nix
   ./services/web-apps/mattermost.nix
+  ./services/web-apps/privacyidea.nix
   ./services/web-apps/pump.io.nix
   ./services/web-apps/tt-rss.nix
   ./services/web-servers/apache-httpd/default.nix
diff --git a/nixos/modules/services/web-apps/privacyidea.nix b/nixos/modules/services/web-apps/privacyidea.nix
new file mode 100644
index 000000000000..24936562cc73
--- /dev/null
+++ b/nixos/modules/services/web-apps/privacyidea.nix
@@ -0,0 +1,181 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.privacyidea;
+
+  piCfgFile = pkgs.writeText "privacyidea.cfg" ''
+    SUPERUSER_REALM = [ '${concatStringsSep "', '" cfg.superuserRealm}' ]
+    SQLALCHEMY_DATABASE_URI = '${cfg.databaseURI}'
+    SECRET_KEY = '${cfg.secretKey}'
+    PI_PEPPER = '${cfg.pepper}'
+    PI_ENCFILE = '${cfg.encFile}'
+    PI_AUDIT_KEY_PRIVATE = '${cfg.auditKeyPrivate}'
+    PI_AUDIT_KEY_PUBLIC = '${cfg.auditKeyPublic}'
+    PI_LOGLEVEL = 20
+    ${cfg.extraConfig}
+  '';
+
+in
+
+{
+  options = {
+    services.privacyidea = {
+      enable = mkEnableOption "PrivacyIDEA";
+
+      stateDir = mkOption {
+        type = types.str;
+        default = "/var/lib/privacyidea";
+        description = ''
+          Directory where all PrivacyIDEA files will be placed by default.
+        '';
+      };
+
+      runDir = mkOption {
+        type = types.str;
+        default = "/run/privacyidea";
+        description = ''
+          Directory where all PrivacyIDEA files will be placed by default.
+        '';
+      };
+
+      superuserRealm = mkOption {
+        type = types.listOf types.str;
+        default = [ "super" "administrators" ];
+        description = ''
+          The realm where users are allowed to login as administrators.
+        '';
+      };
+
+      databaseURI = mkOption {
+        type = types.str;
+        default = "postgresql://privacyidea:privacyidea@localhost/privacyidea";
+        description = ''
+          Database as SQLAlchemy URI to use for PrivacyIDEA.
+        '';
+      };
+
+      secretKey = mkOption {
+        type = types.str;
+        example = "t0p s3cr3t";
+        description = ''
+          This is used to encrypt the auth_token.
+        '';
+      };
+
+      pepper = mkOption {
+        type = types.str;
+        example = "Never know...";
+        description = ''
+          This is used to encrypt the admin passwords.
+        '';
+      };
+
+      encFile = mkOption {
+        type = types.str;
+        default = "${cfg.stateDir}/enckey";
+        description = ''
+          This is used to encrypt the token data and token passwords
+        '';
+      };
+
+      auditKeyPrivate = mkOption {
+        type = types.str;
+        default = "${cfg.stateDir}/private.pem";
+        description = ''
+          Private Key for signing the audit log.
+        '';
+      };
+
+      auditKeyPublic = mkOption {
+        type = types.str;
+        default = "${cfg.stateDir}/public.pem";
+        description = ''
+          Public key for checking signatures of the audit log.
+        '';
+      };
+
+      extraConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = ''
+          Extra configuration options for pi.cfg.
+        '';
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "privacyidea";
+        description = "User account under which PrivacyIDEA runs.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "privacyidea";
+        description = "Group account under which PrivacyIDEA runs.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    environment.systemPackages = [ pkgs.privacyidea ];
+
+    systemd.services.privacyidea = let
+        uwsgi = pkgs.uwsgi.override { plugins = [ "python2" ]; };
+        penv = uwsgi.python2.buildEnv.override {
+          extraLibs = [ pkgs.privacyidea ];
+        };
+        piuwsgi = pkgs.writeText "uwsgi.json" (builtins.toJSON {
+          uwsgi = {
+            plugins = [ "python2" ];
+            pythonpath = "${penv}/${uwsgi.python2.sitePackages}";
+            socket = "${cfg.runDir}/socket";
+            chmod-socket = 770;
+            chown-socket = "${cfg.user}:nginx";
+            chdir = cfg.stateDir;
+            wsgi-file = "${pkgs.privacyidea}/etc/privacyidea/privacyideaapp.wsgi";
+            processes = 4;
+            harakiri = 60;
+            reload-mercy = 8;
+            stats = "${cfg.runDir}/stats.socket";
+            max-requests = 2000;
+            limit-as = 512;
+            reload-on-as = 256;
+            reload-on-rss = 192;
+            no-orphans = true;
+            vacuum = true;
+            pyargv = piCfgFile;
+          };
+        }); in {
+      wantedBy = [ "multi-user.target" ];
+      preStart = ''
+        mkdir -p ${cfg.stateDir} ${cfg.runDir}
+        chown ${cfg.user}:${cfg.group} -R ${cfg.stateDir} ${cfg.runDir}
+      '';
+      serviceConfig = {
+        Type = "notify";
+        ExecStart = "${uwsgi}/bin/uwsgi --uid ${cfg.user} --gid ${cfg.group} --json ${piuwsgi}";
+        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+        ExecStop = "${pkgs.coreutils}/bin/kill -INT $MAINPID";
+        NotifyAccess = "main";
+        KillSignal = "SIGQUIT";
+      };
+    };
+
+    users.extraUsers = optionalAttrs (cfg.user == "privacyidea") (singleton
+      { name = cfg.user;
+        group = cfg.group;
+        uid = config.ids.uids.uwsgi;
+      });
+
+    users.extraGroups = optionalAttrs (cfg.group == "privacyidea") (singleton
+      { name = cfg.group;
+        gid = config.ids.gids.uwsgi;
+      });
+
+  };
+
+}
+
diff --git a/pkgs/servers/privacyidea/default.nix b/pkgs/servers/privacyidea/default.nix
new file mode 100644
index 000000000000..cba436ccbe97
--- /dev/null
+++ b/pkgs/servers/privacyidea/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchgit, pythonPackages }:
+
+pythonPackages.buildPythonApplication rec {
+  name = "privacyidea-${version}";
+  version = "2.14";
+
+  src = fetchgit {
+    url = "https://github.com/privacyidea/privacyidea.git";
+    rev = "refs/tags/v${version}";
+    fetchSubmodules = true;
+    sha256 = "0aslidkf2q3hplypdf6abp4k8ln87db4xh47linx34bp0ygms57h";
+  };
+
+  postPatch = ''
+    substituteInPlace privacyidea/api/lib/utils.py \
+      --replace 'import pkg_resources' '# no pkg_resources' \
+      --replace 'pkg_resources.get_distribution("privacyidea").version' \
+                '"${version}"'
+  '';
+
+  postInstall = ''
+    substituteInPlace $out/etc/privacyidea/privacyideaapp.wsgi \
+      --replace '"/etc/privacyidea/pi.cfg"' 'sys.argv[1]'
+  '';
+
+  buildInputs = with pythonPackages; [ docutils ];
+  propagatedBuildInputs = with pythonPackages; [
+    pyusb pyasn1 pyyaml flask_sqlalchemy pillow flask_script python-gnupg
+    funcparserlib pyopenssl passlib beautifulsoup4 flask_migrate lxml
+    requests2 netaddr configobj pyjwt_1_3 ldap3 pygments pymysql sqlsoup
+    argparse bcrypt pyrad qrcode psycopg2 matplotlib
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af0f6f741578..e9f1bad4199b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17666,4 +17666,5 @@ in
 
   wo-istes-jetzt = callPackage ../tools/misc/wo-istes-jetzt { };
 
+  privacyidea = callPackage ../servers/privacyidea { };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 51e8e5ebb06a..7ba870bac19d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19308,6 +19308,21 @@ in modules // {
     };
   };
 
+  pyjwt_1_3 = buildPythonPackage rec {
+    version = "1.3.0";
+    name = "pyjwt-${version}";
+
+    src = pkgs.fetchurl {
+      url = "http://github.com/progrium/pyjwt/archive/${version}.tar.gz";
+      sha256 = "13189pxn588zgg07nr0bi2qs36i4wvf2k05hww2lxi9f6pbz32hb";
+    };
+
+    buildInputs = with self; [ pytestrunner pytestcov pytest coverage ];
+    propagatedBuildInputs = with self; [ pycrypto ecdsa ];
+
+    meta = self.pyjwt.meta;
+  };
+
   pykickstart = buildPythonPackage rec {
     name = "pykickstart-${version}";
     version = "1.99.39";
@@ -19337,6 +19352,26 @@ in modules // {
     };
   };
 
+  sqlsoup = buildPythonPackage rec {
+    name = "sqlsoup-0.9.1";
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/s/sqlsoup/${name}.tar.gz";
+      sha256 = "1mj00fhxj75ac3i8xk9jmm7hvcjz9p4x2r3yndcwsgb659rvgbrg";
+    };
+
+    buildInputs = with self; [ nose ];
+    propagatedBuildInputs = with self; [ sqlalchemy ];
+  };
+
+  pyrad = buildPythonPackage rec {
+    name = "pyrad-2.0";
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/p/pyrad/${name}.tar.gz";
+      sha256 = "16c9f4k3ar18zkp9bzf3aw0qi2mvnrb6761r7hwb9kla6apw3nkb";
+    };
+    buildInputs = with self; [ nose ];
+    propagatedBuildInputs = with self; [ six ];
+  };
 
   pyodbc = buildPythonPackage rec {
     name = "pyodbc-3.0.7";
@@ -23967,17 +24002,13 @@ in modules // {
 
   qrcode = buildPythonPackage rec {
     name = "qrcode-${version}";
-    version = "5.1";
+    version = "5.3";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/q/qrcode/${name}.tar.gz";
-      sha256 = "0skzrvhjnnacrz52jml4i050vdx5lfcd3np172srxjaghdgfxg9k";
+      sha256 = "0kljfrfq0c2rmxf8am57333ia41kd0snbm2rnqbdy816hgpcq5a1";
     };
 
-    # Errors in several tests:
-    # TypeError: must be str, not bytes
-    disabled = isPy3k;
-
     propagatedBuildInputs = with self; [ six pillow ];
 
     meta = {
