From: "Nick Novitski" <nick@expo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn2nix: successfully build scoped packages
Date: Wed, 23 May 2018 20:46:18 +0000
Message-ID: <41001.patch.7ac07dd5ad6b@nixpkgs.nixlore.dev>
In-Reply-To: <41001@nixpkgs.nixlore.dev>
References: <41001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41001/commits/7ac07dd5ad6b9f91767cffd168d72cf98c769a1d
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn2nix/default.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix/default.nix
index e86c0aac2c99..217daaaf5518 100644
--- a/pkgs/development/tools/yarn2nix/default.nix
+++ b/pkgs/development/tools/yarn2nix/default.nix
@@ -28,6 +28,17 @@ let
     };
   };
 
+  reformatPackageName = pname:
+    let
+      # regex adapted from `validate-npm-package-name`
+      # will produce 3 parts e.g.
+      # "@someorg/somepackage" -> [ "@someorg/" "someorg" "somepackage" ]
+      # "somepackage" -> [ null null "somepackage" ]
+      parts = builtins.tail (builtins.match "(@([^/]*)/)?([^/]*)" pname);
+      # if there is no organisation we need to filter out null values.
+      non-null = builtins.filter (x: x != null) parts;
+    in builtins.concatStringsSep "-" non-null;
+
   # Generates the yarn.nix from the yarn.lock file
   mkYarnNix = yarnLock:
     runCommand "yarn.nix" {}
@@ -132,9 +143,10 @@ let
     let
       package = lib.importJSON packageJSON;
       pname = package.name;
+      safeName = reformatPackageName pname;
       version = package.version;
       deps = mkYarnModules {
-        name = "${pname}-modules-${version}";
+        name = "${safeName}-modules-${version}";
         preBuild = yarnPreBuild;
         inherit packageJSON yarnLock yarnNix yarnFlags pkgConfig;
       };
@@ -142,7 +154,7 @@ let
     in stdenv.mkDerivation (builtins.removeAttrs attrs ["pkgConfig"] // {
       inherit src;
 
-      name = unlessNull name "${pname}-${version}";
+      name = unlessNull name "${safeName}-${version}";
 
       buildInputs = [ yarn nodejs ] ++ extraBuildInputs;
 
