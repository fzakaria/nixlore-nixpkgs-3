From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] peertube: Hardcode Immae's lib functions
Date: Fri, 03 Apr 2020 13:52:30 +0000
Message-ID: <84189.patch.38e7e0ddb9b8@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189/commits/38e7e0ddb9b8c7828eed6fac1f15cbabeefeadc0
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/servers/peertube/default.nix | 33 ++++++++++++++++++++++++-------
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 28 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
index 115fb0b8a8cb..8d09df8e7ce3 100644
--- a/pkgs/servers/peertube/default.nix
+++ b/pkgs/servers/peertube/default.nix
@@ -1,9 +1,10 @@
 { lib
+, callPackage
 , stdenv
 , fetchzip
 , youtube-dl
 , fetchurl
-, mylibs
+, fetchFromGitHub
 , python
 , nodejs
 , nodePackages
@@ -12,12 +13,30 @@
 }:
 
 let
+  fetchedGithub = path:
+    let
+      json = lib.importJSON path;
+    in rec {
+      version = json.tag;
+      name = "${json.meta.name}-${version}";
+      src = fetchFromGitHub json.github;
+    };
+
+  yarn2nixPackage = let
+    src = builtins.fetchGit {
+      url = "git://github.com/moretea/yarn2nix.git";
+      ref = "master";
+      rev = "780e33a07fd821e09ab5b05223ddb4ca15ac663f";
+    };
+  in
+    (callPackage src {}) // { inherit src; };
+
   nodeHeaders = fetchurl {
     url = "https://nodejs.org/download/release/v${nodejs.version}/node-v${nodejs.version}-headers.tar.gz";
     sha256 = "16f20ya3ys6w5w6y6l4536f7jrgk4gz46bf71w1r1xxb26a54m32";
   };
 
-  patchedPackages = stdenv.mkDerivation (mylibs.fetchedGithub ./peertube.json // rec {
+  patchedPackages = stdenv.mkDerivation (fetchedGithub ./peertube.json // rec {
     patches = if ldap then [ ./ldap.patch ././yarn_fix_bluebird_ldap.patch ] else [ ./yarn_fix_bluebird.patch ];
     installPhase = ''
       mkdir $out
@@ -40,7 +59,7 @@ let
     yarnNix     = ./yarn-packages.nix;
 
     pkgConfig = {
-      all.buildInputs = [ mylibs.yarn2nixPackage.src ];
+      all.buildInputs = [ yarn2nixPackage.src ];
 
       bcrypt = {
         buildInputs = [ nodePackages.node-pre-gyp ];
@@ -105,15 +124,15 @@ let
     };
   };
 
-  yarnModules = mylibs.yarn2nixPackage.mkYarnModules yarnModulesArg;
+  yarnModules = yarn2nixPackage.mkYarnModules yarnModulesArg;
 
-  yarnModulesProd = mylibs.yarn2nixPackage.mkYarnModules (
+  yarnModulesProd = yarn2nixPackage.mkYarnModules (
     yarnModulesArg // {
-      yarnFlags = mylibs.yarn2nixPackage.defaultYarnFlags ++ [ "--production" ];
+      yarnFlags = yarn2nixPackage.defaultYarnFlags ++ [ "--production" ];
     }
   );
 
-  patchedServer = stdenv.mkDerivation (mylibs.fetchedGithub ./peertube.json // rec {
+  patchedServer = stdenv.mkDerivation (fetchedGithub ./peertube.json // rec {
     patches = lib.optionals ldap [ ./ldap.patch ] ++ [ ./sendmail.patch ];
 
     buildPhase = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f3d85ddd23e..891de43f940c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22374,6 +22374,8 @@ in
 
   peek = callPackage ../applications/video/peek { };
 
+  peertube = callPackage ../servers/peertube { };
+
   pflask = callPackage ../os-specific/linux/pflask {};
 
   photoqt = libsForQt5.callPackage ../applications/graphics/photoqt { };
