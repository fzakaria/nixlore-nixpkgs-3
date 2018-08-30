From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildbot: use python3Packages
Date: Thu, 30 Aug 2018 15:00:43 +0000
Message-ID: <45789.patch.745717fa90bc@nixpkgs.nixlore.dev>
In-Reply-To: <45789@nixpkgs.nixlore.dev>
References: <45789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45789/commits/745717fa90bc3dc503ca69f2d1fb128e7fd48d77
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/buildbot/default.nix | 11 +++---
 .../tools/build-managers/buildbot/pkg.nix     |  9 +++--
 .../tools/build-managers/buildbot/plugins.nix | 34 ++++++++-----------
 .../tools/build-managers/buildbot/worker.nix  | 11 +++---
 pkgs/top-level/all-packages.nix               | 16 +++------
 5 files changed, 33 insertions(+), 48 deletions(-)

diff --git a/pkgs/development/tools/build-managers/buildbot/default.nix b/pkgs/development/tools/build-managers/buildbot/default.nix
index adb279cdea68..e4a9dd1c98c1 100644
--- a/pkgs/development/tools/build-managers/buildbot/default.nix
+++ b/pkgs/development/tools/build-managers/buildbot/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, openssh, buildbot-worker, buildbot-pkg, pythonPackages, runCommand, makeWrapper }:
+{ stdenv, openssh, buildbot-worker, buildbot-pkg, python3Packages, runCommand, makeWrapper }:
 
 let
   withPlugins = plugins: runCommand "wrapped-${package.name}" {
@@ -11,17 +11,16 @@ let
     ln -sfv ${package}/lib $out/lib
   '';
 
-  package = pythonPackages.buildPythonApplication rec {
-    name = "${pname}-${version}";
+  package = python3Packages.buildPythonApplication rec {
     pname = "buildbot";
     version = "1.2.0";
 
-    src = pythonPackages.fetchPypi {
+    src = python3Packages.fetchPypi {
       inherit pname version;
       sha256 = "02gwmls8kgm6scy36hdy0bg645zs1pxlrgwkcn79wrl7cfmabcbv";
     };
 
-    buildInputs = with pythonPackages; [
+    buildInputs = with python3Packages; [
       lz4
       txrequests
       pyjade
@@ -40,7 +39,7 @@ let
       treq
     ];
 
-    propagatedBuildInputs = with pythonPackages; [
+    propagatedBuildInputs = with python3Packages; [
       # core
       twisted
       jinja2
diff --git a/pkgs/development/tools/build-managers/buildbot/pkg.nix b/pkgs/development/tools/build-managers/buildbot/pkg.nix
index 11f5be4e98e9..e87da5deeb8f 100644
--- a/pkgs/development/tools/build-managers/buildbot/pkg.nix
+++ b/pkgs/development/tools/build-managers/buildbot/pkg.nix
@@ -1,16 +1,15 @@
-{ stdenv, buildPythonPackage, fetchPypi, setuptools }:
+{ stdenv, python3Packages }:
 
-buildPythonPackage rec {
-  name = "${pname}-${version}";
+python3Packages.buildPythonPackage rec {
   pname = "buildbot-pkg";
   version = "1.2.0";
 
-  src = fetchPypi {
+  src = python3Packages.fetchPypi {
     inherit pname version;
     sha256 = "70f429311c5812ffd334f023f4f50b904be5c672c8674ee6d28a11a7c096f18a";
   };
 
-  propagatedBuildInputs = [ setuptools ];
+  propagatedBuildInputs = with python3Packages; [ setuptools ];
 
   postPatch = ''
     # Their listdir function filters out `node_modules` folders.
diff --git a/pkgs/development/tools/build-managers/buildbot/plugins.nix b/pkgs/development/tools/build-managers/buildbot/plugins.nix
index 430cdee3ca8c..830e066a46c3 100644
--- a/pkgs/development/tools/build-managers/buildbot/plugins.nix
+++ b/pkgs/development/tools/build-managers/buildbot/plugins.nix
@@ -1,15 +1,14 @@
-{ stdenv, pythonPackages, buildbot-pkg }:
+{ stdenv, python3Packages, buildbot-pkg }:
 
 {
-  www = pythonPackages.buildPythonPackage rec {
-    name = "${pname}-${version}";
+  www = python3Packages.buildPythonPackage rec {
     pname = "buildbot_www";
     version = buildbot-pkg.version;
 
     # NOTE: wheel is used due to buildbot circular dependency
     format = "wheel";
 
-    src = pythonPackages.fetchPypi {
+    src = python3Packages.fetchPypi {
       inherit pname version format;
       sha256 = "001kxjcyn5sxiq7m1izy4djj7alw6qpgaid4f518s9xgm4a8hwcb";
     };
@@ -22,17 +21,16 @@
     };
   };
 
-  console-view = pythonPackages.buildPythonPackage rec {
-    name = "${pname}-${version}";
+  console-view = python3Packages.buildPythonPackage rec {
     pname = "buildbot-console-view";
     version = buildbot-pkg.version;
 
-    src = pythonPackages.fetchPypi {
+    src = python3Packages.fetchPypi {
       inherit pname version;
       sha256 = "11p9l9r9rh8cq0ihzjcdxfbi55n7inbsz45zqq67rkvqn5nhj5b6";
     };
 
-    propagatedBuildInputs = with pythonPackages; [ buildbot-pkg ];
+    propagatedBuildInputs = with python3Packages; [ buildbot-pkg ];
 
     meta = with stdenv.lib; {
       homepage = http://buildbot.net/;
@@ -42,17 +40,16 @@
     };
   };
 
-  waterfall-view = pythonPackages.buildPythonPackage rec {
-    name = "${pname}-${version}";
+  waterfall-view = python3Packages.buildPythonPackage rec {
     pname = "buildbot-waterfall-view";
     version = buildbot-pkg.version;
 
-    src = pythonPackages.fetchPypi {
+    src = python3Packages.fetchPypi {
       inherit pname version;
       sha256 = "1yx63frfpbvwy4hfib1psyq5ad0wysyzfrla8d7lgbdaip021wzw";
     };
 
-    propagatedBuildInputs = with pythonPackages; [ buildbot-pkg ];
+    propagatedBuildInputs = with python3Packages; [ buildbot-pkg ];
 
     meta = with stdenv.lib; {
       homepage = http://buildbot.net/;
@@ -62,17 +59,16 @@
     };
   };
 
-  grid-view = pythonPackages.buildPythonPackage rec {
-    name = "${pname}-${version}";
+  grid-view = python3Packages.buildPythonPackage rec {
     pname = "buildbot-grid-view";
     version = buildbot-pkg.version;
 
-    src = pythonPackages.fetchPypi {
+    src = python3Packages.fetchPypi {
       inherit pname version;
       sha256 = "06my75hli3w1skdkx1qz6zqw2wckanhrcvlqm4inylj9v9pcrgv6";
     };
 
-    propagatedBuildInputs = with pythonPackages; [ buildbot-pkg ];
+    propagatedBuildInputs = with python3Packages; [ buildbot-pkg ];
 
     meta = with stdenv.lib; {
       homepage = http://buildbot.net/;
@@ -82,17 +78,17 @@
     };
   };
 
-  wsgi-dashboards = pythonPackages.buildPythonPackage rec {
+  wsgi-dashboards = python3Packages.buildPythonPackage rec {
     name = "${pname}-${version}";
     pname = "buildbot-wsgi-dashboards";
     version = buildbot-pkg.version;
 
-    src = pythonPackages.fetchPypi {
+    src = python3Packages.fetchPypi {
       inherit pname version;
       sha256 = "073gz44fa5k1p8k46k0ld9gg16j8zdj6sc297qfyqpiw28ybhc5s";
     };
 
-    propagatedBuildInputs = with pythonPackages; [ buildbot-pkg ];
+    propagatedBuildInputs = with python3Packages; [ buildbot-pkg ];
 
     meta = with stdenv.lib; {
       homepage = http://buildbot.net/;
diff --git a/pkgs/development/tools/build-managers/buildbot/worker.nix b/pkgs/development/tools/build-managers/buildbot/worker.nix
index cffcb594a0d2..2fd93b1bc264 100644
--- a/pkgs/development/tools/build-managers/buildbot/worker.nix
+++ b/pkgs/development/tools/build-managers/buildbot/worker.nix
@@ -1,17 +1,16 @@
-{ stdenv, pythonPackages }:
+{ stdenv, python3Packages }:
 
-pythonPackages.buildPythonApplication (rec {
-  name = "${pname}-${version}";
+python3Packages.buildPythonApplication (rec {
   pname = "buildbot-worker";
   version = "1.3.0";
 
-  src = pythonPackages.fetchPypi {
+  src = python3Packages.fetchPypi {
     inherit pname version;
     sha256 = "1l9iqyqn9yln6ln6dhfkngzx92a61v1cf5ahqj4ax663i02yq7fh";
   };
 
-  buildInputs = with pythonPackages; [ setuptoolsTrial mock ];
-  propagatedBuildInputs = with pythonPackages; [ twisted future ];
+  buildInputs = with python3Packages; [ setuptoolsTrial mock ];
+  propagatedBuildInputs = with python3Packages; [ twisted future ];
 
   postPatch = ''
     substituteInPlace buildbot_worker/scripts/logwatcher.py --replace '/usr/bin/tail' "$(type -P tail)"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0877bcf66ad..9f5b75077450 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7974,18 +7974,10 @@ with pkgs;
 
   buck = callPackage ../development/tools/build-managers/buck { };
 
-  buildbot = callPackage ../development/tools/build-managers/buildbot {
-    pythonPackages = python2Packages;
-  };
-  buildbot-worker = callPackage ../development/tools/build-managers/buildbot/worker.nix {
-    pythonPackages = python2Packages;
-  };
-  buildbot-pkg = callPackage ../development/tools/build-managers/buildbot/pkg.nix {
-    inherit (python2Packages) buildPythonPackage fetchPypi setuptools;
-  };
-  buildbot-plugins = callPackages ../development/tools/build-managers/buildbot/plugins.nix {
-    pythonPackages = python2Packages;
-  };
+  buildbot = callPackage ../development/tools/build-managers/buildbot { };
+  buildbot-worker = callPackage ../development/tools/build-managers/buildbot/worker.nix { };
+  buildbot-pkg = callPackage ../development/tools/build-managers/buildbot/pkg.nix { };
+  buildbot-plugins = callPackages ../development/tools/build-managers/buildbot/plugins.nix { };
   buildbot-ui = buildbot.withPlugins (with self.buildbot-plugins; [ www ]);
   buildbot-full = buildbot.withPlugins (with self.buildbot-plugins; [ www console-view waterfall-view grid-view wsgi-dashboards ]);
 
