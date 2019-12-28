From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] pythonPackages.mysql-connector: init at 2.2.9
Date: Sat, 28 Dec 2019 09:25:27 +0000
Message-ID: <76597.patch.76db3ad0cdd1@nixpkgs.nixlore.dev>
In-Reply-To: <76597@nixpkgs.nixlore.dev>
References: <76597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76597/commits/76db3ad0cdd159bff1e9b7cbb73f1d716c4854a7
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- There was another packages called mysql-connector-python that
  was using the name 'mysql-connector', which is the package that
  I'm adding.
- I renamed the old mysql-connector to mysql-connector-python (real
  name)
- And I created a new mysql-connector (real name on PyPi)
- Adjusted references accordingly
---
 .../mysql-connector-python/default.nix        | 33 ++++++++++++++++++
 .../mysql-connector/default.nix               | 34 +++++++------------
 .../python-modules/peewee/default.nix         |  4 +--
 pkgs/tools/networking/s3cmd/default.nix       |  2 +-
 4 files changed, 49 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/python-modules/mysql-connector-python/default.nix

diff --git a/pkgs/development/python-modules/mysql-connector-python/default.nix b/pkgs/development/python-modules/mysql-connector-python/default.nix
new file mode 100644
index 000000000000..72c26844a887
--- /dev/null
+++ b/pkgs/development/python-modules/mysql-connector-python/default.nix
@@ -0,0 +1,33 @@
+{ lib, buildPythonPackage, fetchFromGitHub
+, protobuf
+}:
+
+buildPythonPackage rec {
+  pname = "mysql-connector-python";
+  version = "8.0.18";
+
+  src = fetchFromGitHub {
+    owner = "mysql";
+    repo = "mysql-connector-python";
+    rev = version;
+    sha256 = "0pf91vbjigjv621dar47r741yvmdmapxh60wp20nzvlx0xchbmcm";
+  };
+
+  propagatedBuildInputs = [ protobuf ];
+
+  # Tests are failing (TODO: unknown reason)
+  # TypeError: __init__() missing 1 required positional argument: 'string'
+  # But the library should be working as expected.
+  doCheck = false;
+
+  meta = {
+    description = "A MySQL driver";
+    longDescription = ''
+      A MySQL driver that does not depend on MySQL C client libraries and
+      implements the DB API v2.0 specification.
+    '';
+    homepage = https://github.com/mysql/mysql-connector-python;
+    license = [ lib.licenses.gpl2 ];
+    maintainers = with lib.maintainers; [ primeos ];
+  };
+}
diff --git a/pkgs/development/python-modules/mysql-connector/default.nix b/pkgs/development/python-modules/mysql-connector/default.nix
index 00d869cb3913..c3c5eb80110a 100644
--- a/pkgs/development/python-modules/mysql-connector/default.nix
+++ b/pkgs/development/python-modules/mysql-connector/default.nix
@@ -1,33 +1,25 @@
-{ lib, buildPythonPackage, fetchFromGitHub
-, protobuf
+{ buildPythonPackage
+, fetchPypi
+, lib
 }:
 
 buildPythonPackage rec {
   pname = "mysql-connector";
-  version = "8.0.18";
+  version = "2.2.9";
 
-  src = fetchFromGitHub {
-    owner = "mysql";
-    repo = "mysql-connector-python";
-    rev = version;
-    sha256 = "0pf91vbjigjv621dar47r741yvmdmapxh60wp20nzvlx0xchbmcm";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0cnzxy2r4648p8wxfjlc8lswnlm84ay1ykr6wcyj8jd0ab7fccqp";
   };
 
-  propagatedBuildInputs = [ protobuf ];
-
-  # Tests are failing (TODO: unknown reason)
-  # TypeError: __init__() missing 1 required positional argument: 'string'
-  # But the library should be working as expected.
   doCheck = false;
 
   meta = {
-    description = "A MySQL driver";
-    longDescription = ''
-      A MySQL driver that does not depend on MySQL C client libraries and
-      implements the DB API v2.0 specification.
-    '';
-    homepage = https://github.com/mysql/mysql-connector-python;
-    license = [ lib.licenses.gpl2 ];
-    maintainers = with lib.maintainers; [ primeos ];
+    description = "MySQL driver written in Python";
+    homepage = "https://dev.mysql.com/doc/connector-python/en/";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [
+      kamadorueda
+    ];
   };
 }
diff --git a/pkgs/development/python-modules/peewee/default.nix b/pkgs/development/python-modules/peewee/default.nix
index 2c7832f6ab4b..25744f3686a7 100644
--- a/pkgs/development/python-modules/peewee/default.nix
+++ b/pkgs/development/python-modules/peewee/default.nix
@@ -4,7 +4,7 @@
 , apsw
 , flask
 , withPostgres ? false, psycopg2
-, withMysql ? false, mysql-connector
+, withMysql ? false, mysql-connector-python
 }:
 
 buildPythonPackage rec {
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     apsw # sqlite performance improvement
   ] ++ (lib.optional withPostgres psycopg2)
-    ++ (lib.optional withMysql mysql-connector);
+    ++ (lib.optional withMysql mysql-connector-python);
 
   meta = with stdenv.lib;{
     description = "a small, expressive orm";
diff --git a/pkgs/tools/networking/s3cmd/default.nix b/pkgs/tools/networking/s3cmd/default.nix
index 31b111f2b83d..875afcb962bb 100644
--- a/pkgs/tools/networking/s3cmd/default.nix
+++ b/pkgs/tools/networking/s3cmd/default.nix
@@ -3,7 +3,7 @@
 python2Packages.buildPythonApplication rec {
   pname = "s3cmd";
   version = "2.0.2";
-  
+
   src = fetchFromGitHub {
     owner  = "s3tools";
     repo   = "s3cmd";
