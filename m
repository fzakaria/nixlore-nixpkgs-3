From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] options: use splicing
Date: Thu, 26 Apr 2018 22:58:23 +0000
Message-ID: <39580.patch.b985ab664884@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580/commits/b985ab664884ae253e20a2c4cc4828c03485c0b7
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not sure how well this works- but POC for putting the options in splice.nix.
---
 pkgs/top-level/options.nix | 14 +++++++-------
 pkgs/top-level/splice.nix  |  8 +++++++-
 pkgs/top-level/stage.nix   |  7 -------
 3 files changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/top-level/options.nix b/pkgs/top-level/options.nix
index defe881c30bc..9f9293025c22 100644
--- a/pkgs/top-level/options.nix
+++ b/pkgs/top-level/options.nix
@@ -1,4 +1,4 @@
-{lib, targetPlatform}:
+{lib, hostPlatform}:
 
 with lib;
 
@@ -20,7 +20,7 @@ with lib;
   };
 
   withX11 = mkOption {
-    default = targetPlatform.isLinux; # also BSDs?
+    default = hostPlatform.isLinux; # also BSDs?
     type = types.bool;
     description = ''
 
@@ -30,7 +30,7 @@ with lib;
   };
 
   withWayland = mkOption {
-    default = targetPlatform.isLinux; # also BSDs?
+    default = hostPlatform.isLinux; # also BSDs?
     type = types.bool;
     description = ''
 
@@ -40,7 +40,7 @@ with lib;
   };
 
   withAlsa = mkOption {
-    default = targetPlatform.isLinux;
+    default = hostPlatform.isLinux;
     type = types.bool;
     description = ''
 
@@ -50,7 +50,7 @@ with lib;
   };
 
   withPulseAudio = mkOption {
-    default = targetPlatform.isLinux;
+    default = hostPlatform.isLinux;
     type = types.bool;
     description = ''
 
@@ -90,7 +90,7 @@ with lib;
   };
 
   withApple = mkOption {
-    default = targetPlatform.isDarwin;
+    default = hostPlatform.isDarwin;
     type = types.bool;
     description = ''
 
@@ -102,7 +102,7 @@ with lib;
   };
 
   withSystemd = mkOption {
-    default = targetPlatform.isLinux;
+    default = hostPlatform.isLinux;
     type = types.bool;
     description = ''
 
diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index 1fde08d1d48b..f1bcca137cb4 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -36,7 +36,13 @@ let
   # whether `nativeDrv` or `crossDrv` is the default in `defaultScope`.
   pkgsWithoutFetchers = lib.filterAttrs (n: _: !lib.hasPrefix "fetch" n) pkgs;
   targetPkgsWithoutFetchers = lib.filterAttrs (n: _: !lib.hasPrefix "fetch" n) pkgs.targetPackages;
-  defaultHostTargetScope = pkgsWithoutFetchers // pkgs.xorg;
+
+  # Allow users to specify global use flags that are applied in all
+  # packages.
+  options = lib.mapAttrs (name: option: pkgs.config.${name} or option.default)
+              (import ./options.nix { inherit lib; inherit (pkgs) hostPlatform; });
+
+  defaultHostTargetScope = pkgsWithoutFetchers // pkgs.xorg // options;
   defaultTargetTargetScope = targetPkgsWithoutFetchers // targetPkgsWithoutFetchers.xorg or {};
 
   splicer = pkgsBuildBuild: pkgsBuildHost: pkgsBuildTarget:
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 92d7ee43d838..de676c5a4210 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -116,12 +116,6 @@ let
     lib.optionalAttrs allowCustomOverrides
       ((config.packageOverrides or (super: {})) super);
 
-  # Allow users to specify global use flags that are applied in all
-  # packages.
-  options = self: super:
-    lib.mapAttrs (name: option: config.${name} or option.default)
-              (import ./options.nix { inherit (self) lib stdenv; });
-
   # The complete chain of package set builders, applied from top to bottom.
   # stdenvOverlays must be last as it brings package forward from the
   # previous bootstrapping phases which have already been overlayed.
@@ -131,7 +125,6 @@ let
     stdenvAdapters
     trivialBuilders
     splice
-    options
     allPackages
     aliases
     configOverrides
