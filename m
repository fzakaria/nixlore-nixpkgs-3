From: "Nick Novitski" <nick@expo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] yarn2nix: successfully build scoped packages
Date: Sat, 05 May 2018 00:13:02 +0000
Message-ID: <39992.patch.083641139c8a@nixpkgs.nixlore.dev>
In-Reply-To: <39992@nixpkgs.nixlore.dev>
References: <39992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39992/commits/083641139c8a009469ab8a7716413f4447b89fd1
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn2nix/default.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix/default.nix
index e86c0aac2c99..7d042ee7940f 100644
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
@@ -131,10 +142,11 @@ let
   }@attrs:
     let
       package = lib.importJSON packageJSON;
-      pname = package.name;
+      pname = package.name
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
 
