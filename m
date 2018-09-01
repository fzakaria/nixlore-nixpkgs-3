From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] buildbot: 1.2.0 -> 1.4.0
Date: Sat, 01 Sep 2018 01:48:05 +0000
Message-ID: <45890.patch.71c42462ab71@nixpkgs.nixlore.dev>
In-Reply-To: <45890@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890/commits/71c42462ab71811bfacb65e89541846fe8c97e0a
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/buildbot/default.nix     |  5 ++---
 .../tools/build-managers/buildbot/pkg.nix         |  7 ++-----
 .../tools/build-managers/buildbot/plugins.nix     | 15 +++++----------
 .../tools/build-managers/buildbot/worker.nix      |  1 -
 4 files changed, 9 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/tools/build-managers/buildbot/default.nix b/pkgs/development/tools/build-managers/buildbot/default.nix
index adb279cdea68..7e89fdc348eb 100644
--- a/pkgs/development/tools/build-managers/buildbot/default.nix
+++ b/pkgs/development/tools/build-managers/buildbot/default.nix
@@ -12,13 +12,12 @@ let
   '';
 
   package = pythonPackages.buildPythonApplication rec {
-    name = "${pname}-${version}";
     pname = "buildbot";
-    version = "1.2.0";
+    version = "1.4.0";
 
     src = pythonPackages.fetchPypi {
       inherit pname version;
-      sha256 = "02gwmls8kgm6scy36hdy0bg645zs1pxlrgwkcn79wrl7cfmabcbv";
+      sha256 = "0dfa926nh642i3bnpzlz0q347zicyx6wswjfqbniri59ya64fncx";
     };
 
     buildInputs = with pythonPackages; [
diff --git a/pkgs/development/tools/build-managers/buildbot/pkg.nix b/pkgs/development/tools/build-managers/buildbot/pkg.nix
index 11f5be4e98e9..452c2ffea04a 100644
--- a/pkgs/development/tools/build-managers/buildbot/pkg.nix
+++ b/pkgs/development/tools/build-managers/buildbot/pkg.nix
@@ -1,17 +1,14 @@
 { stdenv, buildPythonPackage, fetchPypi, setuptools }:
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
   pname = "buildbot-pkg";
-  version = "1.2.0";
+  version = "1.4.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "70f429311c5812ffd334f023f4f50b904be5c672c8674ee6d28a11a7c096f18a";
+    sha256 = "06f4jvczbg9km0gfmcd1ljplf5w8za27i9ap9jnyqgh3j77smd7a";
   };
 
-  propagatedBuildInputs = [ setuptools ];
-
   postPatch = ''
     # Their listdir function filters out `node_modules` folders.
     # Do we have to care about that with Nix...?
diff --git a/pkgs/development/tools/build-managers/buildbot/plugins.nix b/pkgs/development/tools/build-managers/buildbot/plugins.nix
index 430cdee3ca8c..91499b6e755c 100644
--- a/pkgs/development/tools/build-managers/buildbot/plugins.nix
+++ b/pkgs/development/tools/build-managers/buildbot/plugins.nix
@@ -2,7 +2,6 @@
 
 {
   www = pythonPackages.buildPythonPackage rec {
-    name = "${pname}-${version}";
     pname = "buildbot_www";
     version = buildbot-pkg.version;
 
@@ -11,7 +10,7 @@
 
     src = pythonPackages.fetchPypi {
       inherit pname version format;
-      sha256 = "001kxjcyn5sxiq7m1izy4djj7alw6qpgaid4f518s9xgm4a8hwcb";
+      sha256 = "1m5dsp1gn9m5vfh5hnqp8g6hmhw1f1ydnassd33nhk521f2akz0v";
     };
 
     meta = with stdenv.lib; {
@@ -23,13 +22,12 @@
   };
 
   console-view = pythonPackages.buildPythonPackage rec {
-    name = "${pname}-${version}";
     pname = "buildbot-console-view";
     version = buildbot-pkg.version;
 
     src = pythonPackages.fetchPypi {
       inherit pname version;
-      sha256 = "11p9l9r9rh8cq0ihzjcdxfbi55n7inbsz45zqq67rkvqn5nhj5b6";
+      sha256 = "0vblaxmihgb4w9aa5q0wcgvxs7qzajql8s22w0pl9qs494g05s9r";
     };
 
     propagatedBuildInputs = with pythonPackages; [ buildbot-pkg ];
@@ -43,13 +41,12 @@
   };
 
   waterfall-view = pythonPackages.buildPythonPackage rec {
-    name = "${pname}-${version}";
     pname = "buildbot-waterfall-view";
     version = buildbot-pkg.version;
 
     src = pythonPackages.fetchPypi {
       inherit pname version;
-      sha256 = "1yx63frfpbvwy4hfib1psyq5ad0wysyzfrla8d7lgbdaip021wzw";
+      sha256 = "18v1a6dapwjc2s9hi0cv3ry3s048w84md908zwaa3033gz3zwzy7";
     };
 
     propagatedBuildInputs = with pythonPackages; [ buildbot-pkg ];
@@ -63,13 +60,12 @@
   };
 
   grid-view = pythonPackages.buildPythonPackage rec {
-    name = "${pname}-${version}";
     pname = "buildbot-grid-view";
     version = buildbot-pkg.version;
 
     src = pythonPackages.fetchPypi {
       inherit pname version;
-      sha256 = "06my75hli3w1skdkx1qz6zqw2wckanhrcvlqm4inylj9v9pcrgv6";
+      sha256 = "0iawsy892v6rn88hsgiiwaf689jqzhnb2wbxh6zkz3c0hvq4g0qd";
     };
 
     propagatedBuildInputs = with pythonPackages; [ buildbot-pkg ];
@@ -83,13 +79,12 @@
   };
 
   wsgi-dashboards = pythonPackages.buildPythonPackage rec {
-    name = "${pname}-${version}";
     pname = "buildbot-wsgi-dashboards";
     version = buildbot-pkg.version;
 
     src = pythonPackages.fetchPypi {
       inherit pname version;
-      sha256 = "073gz44fa5k1p8k46k0ld9gg16j8zdj6sc297qfyqpiw28ybhc5s";
+      sha256 = "00cpjna3bffh1qbq6a3sqffd1g7qhbrmn9gpzxf9k38jam6jgfpz";
     };
 
     propagatedBuildInputs = with pythonPackages; [ buildbot-pkg ];
diff --git a/pkgs/development/tools/build-managers/buildbot/worker.nix b/pkgs/development/tools/build-managers/buildbot/worker.nix
index 4fabad9d3701..02beb686399d 100644
--- a/pkgs/development/tools/build-managers/buildbot/worker.nix
+++ b/pkgs/development/tools/build-managers/buildbot/worker.nix
@@ -1,7 +1,6 @@
 { stdenv, pythonPackages }:
 
 pythonPackages.buildPythonApplication (rec {
-  name = "${pname}-${version}";
   pname = "buildbot-worker";
   version = "1.4.0";
 
