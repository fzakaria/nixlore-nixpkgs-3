From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python: remove 'name' attributes for modules touched in previous commits
Date: Mon, 08 Jan 2018 15:36:57 +0000
Message-ID: <33615.patch.c88d74b2f00d@nixpkgs.nixlore.dev>
In-Reply-To: <33615@nixpkgs.nixlore.dev>
References: <33615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33615/commits/c88d74b2f00d52f8769a7c43b730a4dcb7aa36dc
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor cleanup as well.
---
 pkgs/development/python-modules/crayons/default.nix        | 3 +--
 pkgs/development/python-modules/flask-common/default.nix   | 3 +--
 pkgs/development/python-modules/flask-limiter/default.nix  | 3 +--
 pkgs/development/python-modules/httpbin/default.nix        | 1 -
 pkgs/development/python-modules/limits/default.nix         | 1 -
 pkgs/development/python-modules/maya/default.nix           | 3 +--
 pkgs/development/python-modules/meinheld/default.nix       | 3 +--
 pkgs/development/python-modules/pendulum/default.nix       | 3 +--
 pkgs/development/python-modules/pytest-httpbin/default.nix | 2 --
 pkgs/development/python-modules/pytzdata/default.nix       | 3 +--
 pkgs/development/python-modules/raven/default.nix          | 7 +++----
 pkgs/development/python-modules/whitenoise/default.nix     | 3 +--
 12 files changed, 11 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/crayons/default.nix b/pkgs/development/python-modules/crayons/default.nix
index 63c61d9d4f33..16b3998eb856 100644
--- a/pkgs/development/python-modules/crayons/default.nix
+++ b/pkgs/development/python-modules/crayons/default.nix
@@ -1,9 +1,8 @@
 { stdenv, fetchPypi, buildPythonPackage, colorama }:
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
-  version = "0.1.2";
   pname = "crayons";
+  version = "0.1.2";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/flask-common/default.nix b/pkgs/development/python-modules/flask-common/default.nix
index 14e946844d0b..31fe2a677c39 100644
--- a/pkgs/development/python-modules/flask-common/default.nix
+++ b/pkgs/development/python-modules/flask-common/default.nix
@@ -2,9 +2,8 @@
 , crayons, flask, flask_cache, gunicorn, maya, meinheld, whitenoise }:
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
-  version = "0.2.0";
   pname = "Flask-Common";
+  version = "0.2.0";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/flask-limiter/default.nix b/pkgs/development/python-modules/flask-limiter/default.nix
index 5abe2b339473..a60c5a993ea3 100644
--- a/pkgs/development/python-modules/flask-limiter/default.nix
+++ b/pkgs/development/python-modules/flask-limiter/default.nix
@@ -1,9 +1,8 @@
 { stdenv, fetchPypi, buildPythonPackage, flask, limits }:
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
-  version = "1.0.1";
   pname = "Flask-Limiter";
+  version = "1.0.1";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/httpbin/default.nix b/pkgs/development/python-modules/httpbin/default.nix
index 9d13f315432b..233add295e24 100644
--- a/pkgs/development/python-modules/httpbin/default.nix
+++ b/pkgs/development/python-modules/httpbin/default.nix
@@ -16,7 +16,6 @@
 buildPythonPackage rec {
   pname = "httpbin";
   version = "0.6.2";
-  name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/limits/default.nix b/pkgs/development/python-modules/limits/default.nix
index 8b5ebafcedae..672cad5bfe17 100644
--- a/pkgs/development/python-modules/limits/default.nix
+++ b/pkgs/development/python-modules/limits/default.nix
@@ -3,7 +3,6 @@
 buildPythonPackage rec {
   pname = "limits";
   version = "1.2.1";
-  name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/maya/default.nix b/pkgs/development/python-modules/maya/default.nix
index 9fd23904a507..9c6cb241fea5 100644
--- a/pkgs/development/python-modules/maya/default.nix
+++ b/pkgs/development/python-modules/maya/default.nix
@@ -2,9 +2,8 @@
 , dateparser, humanize, pendulum, ruamel_yaml, tzlocal }:
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
-  version = "0.3.3";
   pname = "maya";
+  version = "0.3.3";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/meinheld/default.nix b/pkgs/development/python-modules/meinheld/default.nix
index be3cddf8d71d..526cd3ed4eec 100644
--- a/pkgs/development/python-modules/meinheld/default.nix
+++ b/pkgs/development/python-modules/meinheld/default.nix
@@ -1,9 +1,8 @@
 { stdenv, fetchPypi, buildPythonPackage, greenlet }:
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
-  version = "0.6.1";
   pname = "meinheld";
+  version = "0.6.1";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pendulum/default.nix b/pkgs/development/python-modules/pendulum/default.nix
index f912da251111..e75a264de3db 100644
--- a/pkgs/development/python-modules/pendulum/default.nix
+++ b/pkgs/development/python-modules/pendulum/default.nix
@@ -1,9 +1,8 @@
 { stdenv, fetchPypi, buildPythonPackage, dateutil, pytzdata, tzlocal }:
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
-  version = "1.3.2";
   pname = "pendulum";
+  version = "1.3.2";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pytest-httpbin/default.nix b/pkgs/development/python-modules/pytest-httpbin/default.nix
index 9be7d422e74d..caa2c27e3f85 100644
--- a/pkgs/development/python-modules/pytest-httpbin/default.nix
+++ b/pkgs/development/python-modules/pytest-httpbin/default.nix
@@ -11,7 +11,6 @@
 
 buildPythonPackage rec {
   pname = "pytest-httpbin";
-  name = "${pname}-${version}";
   version = "0.3.0";
 
   src = fetchFromGitHub {
@@ -22,7 +21,6 @@ buildPythonPackage rec {
   };
 
   checkInputs = [ pytest ];
-  checkPhase = "py.test";
 
   propagatedBuildInputs = [ flask decorator httpbin six requests ];
 
diff --git a/pkgs/development/python-modules/pytzdata/default.nix b/pkgs/development/python-modules/pytzdata/default.nix
index 99f976c93b6a..3655defa6d64 100644
--- a/pkgs/development/python-modules/pytzdata/default.nix
+++ b/pkgs/development/python-modules/pytzdata/default.nix
@@ -1,9 +1,8 @@
 { stdenv, fetchPypi, buildPythonPackage }:
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
-  version = "2017.3.1";
   pname = "pytzdata";
+  version = "2017.3.1";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/raven/default.nix b/pkgs/development/python-modules/raven/default.nix
index 4ec6a25bd09e..c13f08da7bab 100644
--- a/pkgs/development/python-modules/raven/default.nix
+++ b/pkgs/development/python-modules/raven/default.nix
@@ -1,12 +1,11 @@
-{ lib, buildPythonPackage, fetchurl, isPy3k, contextlib2, blinker }:
+{ lib, buildPythonPackage, fetchPypi, isPy3k, contextlib2, blinker }:
 
 buildPythonPackage rec {
   pname = "raven";
   version = "6.4.0";
-  name = pname + "-" + version;
 
-  src = fetchurl {
-    url = "mirror://pypi/r/raven/${name}.tar.gz";
+  src = fetchPypi {
+    inherit pname version;
     sha256 = "00m985w9fja2jf8dpvdhygcr26rwabxkgvcc2v5j6v7d6lrvpvdq";
   };
 
diff --git a/pkgs/development/python-modules/whitenoise/default.nix b/pkgs/development/python-modules/whitenoise/default.nix
index f92eb0d600bd..d2359b2195f0 100644
--- a/pkgs/development/python-modules/whitenoise/default.nix
+++ b/pkgs/development/python-modules/whitenoise/default.nix
@@ -1,9 +1,8 @@
 { stdenv, fetchPypi, buildPythonPackage }:
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
-  version = "4.0b4";
   pname = "whitenoise";
+  version = "4.0b4";
 
   src = fetchPypi {
     inherit pname version;
