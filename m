From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.alerta-server: refactor fix broken build
Date: Wed, 01 Jan 2020 17:51:43 +0000
Message-ID: <76789.patch.7acf55348816@nixpkgs.nixlore.dev>
In-Reply-To: <76789@nixpkgs.nixlore.dev>
References: <76789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76789/commits/7acf553488166b47df02dd002b4ebd813352260f
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alerta-server/default.nix  | 45 ++++++++++++++++---
 1 file changed, 39 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/alerta-server/default.nix b/pkgs/development/python-modules/alerta-server/default.nix
index 55674b660c04..0d678beb4775 100644
--- a/pkgs/development/python-modules/alerta-server/default.nix
+++ b/pkgs/development/python-modules/alerta-server/default.nix
@@ -1,26 +1,59 @@
-{ stdenv, buildPythonPackage, fetchPypi, pythonOlder, pyyaml
-, python-dateutil, requests, pymongo, raven, bcrypt, flask, pyjwt, flask-cors, psycopg2, pytz, flask-compress, jinja2
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, pyyaml
+, python-dateutil
+, requests
+, pymongo
+, raven
+, bcrypt
+, flask
+, pyjwt
+, flask-cors
+, psycopg2
+, pytz
+, flask-compress
+, jinja2
+, sentry-sdk
 }:
 
 buildPythonPackage rec {
   pname = "alerta-server";
   version = "7.4.1";
 
+  disabled = pythonOlder "3.5";
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "a6f7740c97f2ae552a4b50bfb709596eabb01bf73715685c9b93ea9fec1821f3";
   };
 
-  propagatedBuildInputs = [ python-dateutil requests pymongo raven bcrypt flask pyjwt flask-cors psycopg2 pytz flask-compress jinja2 pyyaml];
+  propagatedBuildInputs = [
+    bcrypt
+    flask
+    flask-compress
+    flask-cors
+    jinja2
+    psycopg2
+    pyjwt
+    pymongo
+    python-dateutil
+    pytz
+    pyyaml
+    raven
+    requests
+    sentry-sdk
+  ];
 
-  doCheck = false; # We can't run the tests from Nix, because they rely on the presence of a working MongoDB server
+  # We can't run the tests from Nix, because they rely on the presence
+  # of a working MongoDB server
+  doCheck = false;
 
   postInstall = ''
     wrapProgram $out/bin/alertad --prefix PYTHONPATH : "$PYTHONPATH"
   '';
 
-  disabled = pythonOlder "3.5";
-
   meta = with stdenv.lib; {
     homepage = https://alerta.io;
     description = "Alerta Monitoring System server";
