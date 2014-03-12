From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages: shellHook, globally override prefix, so development of other packages is possible
Date: Wed, 12 Mar 2014 20:56:07 +0000
Message-ID: <1934.patch.c46c19f15b5e@nixpkgs.nixlore.dev>
In-Reply-To: <1934@nixpkgs.nixlore.dev>
References: <1934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1934/commits/c46c19f15b5e6dbf9cd1db3889f0a5a004a024e1
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/distutils-cfg/default.nix         |  7 ++++---
 pkgs/development/python-modules/generic/default.nix  | 12 ++++++++++--
 2 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/distutils-cfg/default.nix b/pkgs/development/python-modules/distutils-cfg/default.nix
index 190c663b471a..204f4de5456a 100644
--- a/pkgs/development/python-modules/distutils-cfg/default.nix
+++ b/pkgs/development/python-modules/distutils-cfg/default.nix
@@ -1,10 +1,11 @@
 # global distutils configuration, see http://docs.python.org/2/install/index.html#distutils-configuration-files
 
-{ stdenv, python, writeText, extraCfg ? "" }:
+{ stdenv, python, writeText, extraCfg ? "", overrideCfg ? "" }:
 
 
 let
-  distutilsCfg = writeText "distutils.cfg" ''
+  distutilsCfg = writeText "distutils.cfg" (
+  if overrideCfg != "" then overrideCfg else ''
     [easy_install]
 
     # don't allow network connections during build to ensure purity
@@ -14,7 +15,7 @@ let
     zip_ok = 0
 
     ${extraCfg}
-  '';
+  '');
 in stdenv.mkDerivation {
   name = "${python.libPrefix}-distutils.cfg";
 
diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
index d0234c29ed9a..66845ad6f481 100644
--- a/pkgs/development/python-modules/generic/default.nix
+++ b/pkgs/development/python-modules/generic/default.nix
@@ -156,11 +156,19 @@ python.stdenv.mkDerivation (attrs // {
       done
     '';
 
-  shellHook = attrs.shellHook or ''
+  shellHook = let
+    # Globablly override prefix, so development of other packages is possible
+    _distutils-cfg = distutils-cfg.override {
+      overrideCfg = ''
+        [easy_install]
+        prefix = /tmp/${namePrefix + name}
+      '' + distutilsExtraCfg;
+    };
+  in attrs.shellHook or ''
     mkdir -p /tmp/$name/lib/${python.libPrefix}/site-packages
     ${preShellHook}
     export PATH="/tmp/$name/bin:$PATH"
-    export PYTHONPATH="/tmp/$name/lib/${python.libPrefix}/site-packages:$PYTHONPATH"
+    export PYTHONPATH="${_distutils-cfg}/lib/${python.libPrefix}/site-packages:/tmp/$name/lib/${python.libPrefix}/site-packages:$PYTHONPATH"
     python setup.py develop --prefix /tmp/$name
     ${postShellHook}
     return
