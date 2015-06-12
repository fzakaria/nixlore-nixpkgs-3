From: "Eric Merritt" <eric@afiniate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awscli: upgrade to 1.7.32
Date: Fri, 12 Jun 2015 21:08:25 +0000
Message-ID: <8314.patch.608035d44f60@nixpkgs.nixlore.dev>
In-Reply-To: <8314@nixpkgs.nixlore.dev>
References: <8314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8314/commits/608035d44f608cc8159d8a399947562c02db237b
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a consequence this also upgrades bcdoc to 0.15.0 (single point
upgrade) and botocore to 1.0.0b1.
---
 pkgs/tools/admin/awscli/default.nix |  4 ++--
 pkgs/top-level/python-packages.nix  | 36 +++++++++++++++--------------
 2 files changed, 21 insertions(+), 19 deletions(-)

diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
index c846de708525..74a9ea40b0cc 100644
--- a/pkgs/tools/admin/awscli/default.nix
+++ b/pkgs/tools/admin/awscli/default.nix
@@ -2,12 +2,12 @@
 
 pythonPackages.buildPythonPackage rec {
   name = "awscli-${version}";
-  version = "1.7.29";
+  version = "1.7.32";
   namePrefix = "";
 
   src = fetchzip {
     url = "https://github.com/aws/aws-cli/archive/${version}.tar.gz";
-    sha256 = "0r0w5qldimdp2d2ykw7pmppn8chbhh6cm48famhldqnyrh3vrf02";
+    sha256 = "0qly1bcfpzj19vw20qwfp9dxc12l829qi5qj9zik0nkcr3gf02d6";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 703560b77588..34d0ddcf5771 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -868,11 +868,11 @@ let
   };
 
   bcdoc = buildPythonPackage rec {
-    name = "bcdoc-0.14.0";
+    name = "bcdoc-0.15.0";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/b/bcdoc/${name}.tar.gz";
-      sha256 = "1s2kdqs1n2mj7wq3w0pq30zs7vxq0l3abik2clqnc4hm2j7crbk8";
+      sha256 = "0ahpi5zj9cz4hiq4n7f0y8s8qbk2v1pm2jscclgryg5lzz757yf8";
     };
 
     buildInputs = with self; [ docutils six ];
@@ -1101,7 +1101,7 @@ let
       sha256 = "0y0rdxbiwm03zv6vpvapqilrird3h8ijz7xmb0j7ds5j4p6q3g24";
     };
 
-    disabled = pythonOlder "3.3";	# Library does not support versions older than 3.3
+    disabled = pythonOlder "3.3";       # Library does not support versions older than 3.3
   };
 
   iowait = buildPythonPackage rec {
@@ -1386,16 +1386,18 @@ let
   };
 
   botocore = buildPythonPackage rec {
-    version = "1.0.0a1";
+    version = "1.0.0b1";
     name = "botocore-${version}";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/b/botocore/${name}.tar.gz";
-      sha256 = "0fybr48l0fvpc57n71khynpb4j0ibzn35bzybw6g1q9063xfwnxm";
+      sha256 = "1ss13gx8ckwn38k02gq41i1r3crvp7bwmy9dl3yzv2ynv805lrn4";
     };
 
     propagatedBuildInputs =
-      [ self.dateutil
+      [ self.docutils
+        self.bcdoc
+        self.dateutil
         self.requests
         self.jmespath
       ];
@@ -5264,14 +5266,14 @@ let
 
     buildInputs = with self; [ nose ];
     propagatedBuildInputs = with self; [ paver feedparser sqlalchemy9 pyyaml rpyc
-	    beautifulsoup4 html5lib pyrss2gen pynzb progressbar jinja2 flask
-	    cherrypy requests dateutil_2_1 jsonschema python_tvrage tmdb3
+            beautifulsoup4 html5lib pyrss2gen pynzb progressbar jinja2 flask
+            cherrypy requests dateutil_2_1 jsonschema python_tvrage tmdb3
       guessit pathpy apscheduler ]
-	# enable deluge and transmission plugin support, if they're installed
-	++ stdenv.lib.optional (pkgs.config.pythonPackages.deluge or false)
-	    pythonpackages.deluge
-	++ stdenv.lib.optional (pkgs.transmission != null)
-	    self.transmissionrpc;
+        # enable deluge and transmission plugin support, if they're installed
+        ++ stdenv.lib.optional (pkgs.config.pythonPackages.deluge or false)
+            pythonpackages.deluge
+        ++ stdenv.lib.optional (pkgs.transmission != null)
+            self.transmissionrpc;
 
     meta = {
       homepage = http://flexget.com/;
@@ -13210,10 +13212,10 @@ let
         mv "$wrapper" "$wrapped"
 
         cat > "$wrapper" <<- EOF
-	export PATH="$PATH:\$PATH"
-	export VIRTUALENVWRAPPER_PYTHONPATH="$PYTHONPATH:$(toPythonPath $out)"
-	source "$wrapped"
-	EOF
+        export PATH="$PATH:\$PATH"
+        export VIRTUALENVWRAPPER_PYTHONPATH="$PYTHONPATH:$(toPythonPath $out)"
+        source "$wrapped"
+        EOF
 
         chmod -x "$wrapped"
         chmod +x "$wrapper"
