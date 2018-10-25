From: "Arian van Putten" <aeroboy94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] yarn2nix: Remove lib.importJSON from yarn2nix
Date: Thu, 25 Oct 2018 00:38:24 +0000
Message-ID: <49082.patch.64dc38870477@nixpkgs.nixlore.dev>
In-Reply-To: <49082@nixpkgs.nixlore.dev>
References: <49082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49082/commits/64dc3887047708d02f96b201a595c5e168d96471
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This method isn't allowed on Hydra. It was only used to
extract metadata from package.json

We remove it, so that the build is pure again.
We should probably upstream this to the yarn2nix repo
as well
---
 pkgs/development/tools/yarn2nix/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix/default.nix
index e86c0aac2c99..7760fd774dbd 100644
--- a/pkgs/development/tools/yarn2nix/default.nix
+++ b/pkgs/development/tools/yarn2nix/default.nix
@@ -6,6 +6,8 @@ let
 
   yarn2nix = mkYarnPackage {
     src = ./.;
+    pname = "yarn2nix";
+    version = "0.1.0";
     yarnNix = ./yarn.nix;
 
     passthru = {
@@ -120,6 +122,8 @@ let
     name ? null,
     src,
     packageJSON ? src + "/package.json",
+    pname,
+    version,
     yarnLock ? src + "/yarn.lock",
     yarnNix ? mkYarnNix yarnLock,
     yarnFlags ? defaultYarnFlags,
@@ -130,9 +134,6 @@ let
     ...
   }@attrs:
     let
-      package = lib.importJSON packageJSON;
-      pname = package.name;
-      version = package.version;
       deps = mkYarnModules {
         name = "${pname}-modules-${version}";
         preBuild = yarnPreBuild;
@@ -190,7 +191,7 @@ let
       '';
 
       passthru = {
-        inherit package deps;
+        inherit deps;
       } // (attrs.passthru or {});
 
       # TODO: populate meta automatically
