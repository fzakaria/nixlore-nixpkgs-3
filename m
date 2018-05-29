From: "Nick Novitski" <github@nicknovitski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn2nix: add yarnPostBuild hook
Date: Tue, 29 May 2018 02:49:15 +0000
Message-ID: <41191.patch.4d3d1c51ea9c@nixpkgs.nixlore.dev>
In-Reply-To: <41191@nixpkgs.nixlore.dev>
References: <41191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41191/commits/4d3d1c51ea9cc4628570c9520bdf4d4cc27e7069
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn2nix/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix/default.nix
index e86c0aac2c99..aa5405479220 100644
--- a/pkgs/development/tools/yarn2nix/default.nix
+++ b/pkgs/development/tools/yarn2nix/default.nix
@@ -56,6 +56,7 @@ let
     yarnFlags ? defaultYarnFlags,
     pkgConfig ? {},
     preBuild ? "",
+    postBuild ? "",
   }:
     let
       offlineCache = importOfflineCache yarnNix;
@@ -74,8 +75,8 @@ let
       ) (builtins.attrNames pkgConfig));
     in
     stdenv.mkDerivation {
-      inherit name preBuild;
-      phases = ["configurePhase" "buildPhase"];
+      inherit name preBuild postBuild;
+      phases = ["configurePhase" "buildPhase" "installPhase"];
       buildInputs = [ yarn nodejs ] ++ extraBuildInputs;
 
       configurePhase = ''
@@ -99,6 +100,10 @@ let
 
         ${lib.concatStringsSep "\n" postInstall}
 
+        runHook postBuild
+      '';
+
+      installPhase = ''
         mkdir $out
         mv node_modules $out/
         patchShebangs $out
@@ -124,6 +129,7 @@ let
     yarnNix ? mkYarnNix yarnLock,
     yarnFlags ? defaultYarnFlags,
     yarnPreBuild ? "",
+    yarnPostBuild ? "",
     pkgConfig ? {},
     extraBuildInputs ? [],
     publishBinsFor ? null,
@@ -136,6 +142,7 @@ let
       deps = mkYarnModules {
         name = "${pname}-modules-${version}";
         preBuild = yarnPreBuild;
+        postBuild = yarnPostBuild;
         inherit packageJSON yarnLock yarnNix yarnFlags pkgConfig;
       };
       publishBinsFor_ = unlessNull publishBinsFor [pname];
