From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] seafile-server-installer: add seahub and seafile installer
Date: Fri, 19 Dec 2014 13:38:42 +0000
Message-ID: <5395.patch.75a561999bdd@nixpkgs.nixlore.dev>
In-Reply-To: <5395@nixpkgs.nixlore.dev>
References: <5395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5395/commits/75a561999bdd33c3fb44622dd06bd827ec31e75b
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/seafile/installer.nix | 60 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/servers/seafile/installer.nix

diff --git a/pkgs/servers/seafile/installer.nix b/pkgs/servers/seafile/installer.nix
new file mode 100644
index 000000000000..6dd8653e7726
--- /dev/null
+++ b/pkgs/servers/seafile/installer.nix
@@ -0,0 +1,60 @@
+{ stdenv, fetchurl, seafile-server, buildEnv, pythonPackages, python, ccnet4
+, libsearpc, writeScriptBin, procps, destination ? "/var/lib/seafile"
+, serverName ? "haiwen" }:
+let
+  helptxt = builtins.toFile "help.txt" ''
+    First time and on update:
+    $ nix-env -iA pkgs.seafile-server-installer
+    $ seafile-server-install
+    if updating, check which update scripts you will have to run:
+    http://manual.seafile.com/deploy/upgrade.html
+
+    First time only (interactive setup):
+    $ seafile-server-env seafile-admin setup
+
+    To run (you will need Nginx or something to serve, otherwise use without `--fastcgi`):
+    $ seafile-server-env seafile-admin start --fastcgi
+
+    First time, after starting server (interactive creation of admin user):
+    $ seafile-server-env seafile-admin create-admin
+  '';
+
+  seahubSrc = fetchurl {
+    url = https://github.com/haiwen/seahub/archive/v4.0.0-pro.tar.gz;
+    sha256 = "1m7xbnczvp1npykvcby3inkvl6vqalzcvj8ksymjqkkrxpi6cmda";
+  };
+
+  deps = buildEnv {
+    name = "deps";
+    paths = with pythonPackages; [ python.modules.sqlite3 pillow
+      django_1_5 djblets seafile-server ccnet4 libsearpc gunicorn
+      six flup chardet dateutil ];
+  };
+
+  install = writeScriptBin "seafile-server-install" ''
+    set -e
+    set -x
+    mkdir -p ${destination}/${serverName}/seafile-server
+    cd ${destination}/${serverName}/seafile-server
+    test -d ./seahub && rm -rf ./seahub
+    mkdir ./seahub
+    tar xf ${seahubSrc} -C ./seahub --strip-components=1;
+  '';
+
+  env = writeScriptBin "seafile-server-env" ''
+    cd ${destination}/${serverName}
+    export PATH="${procps}/bin:${deps}/bin:${python}/bin"
+    export PYTHONPATH="${deps}/${python.sitePackages}:${destination}/${serverName}/seafile-server/seahub:${destination}/${serverName}/seafile-server/seahub/thirdpart"
+    export SEAFILE_TOPDIR="${destination}/${serverName}"
+
+    "$@"
+  '';
+
+  help = writeScriptBin "seafile-server-help" ''
+    cat ${helptxt}
+  '';
+
+in buildEnv {
+  name = "seafile-server-installer";
+  paths = [ install env help ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b6b15bf8989..48a2796e9721 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2370,6 +2370,8 @@ let
 
   seafile-server = callPackage ../servers/seafile { };
 
+  seafile-server-installer = callPackage ../servers/seafile/installer.nix { };
+
   sec = callPackage ../tools/admin/sec { };
 
   seccure = callPackage ../tools/security/seccure { };
