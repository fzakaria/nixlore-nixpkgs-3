From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] options: revise based on code review
Date: Thu, 26 Apr 2018 22:58:22 +0000
Message-ID: <39580.patch.3f8943f38e3d@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580/commits/3f8943f38e3d0f55ea9f24b32fc228cbad177f15
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/options.nix | 23 ++++++++++++-----------
 pkgs/top-level/stage.nix   |  7 +------
 2 files changed, 13 insertions(+), 17 deletions(-)

diff --git a/pkgs/top-level/options.nix b/pkgs/top-level/options.nix
index 3edca63c30be..defe881c30bc 100644
--- a/pkgs/top-level/options.nix
+++ b/pkgs/top-level/options.nix
@@ -1,10 +1,11 @@
-{lib, stdenv}:
+{lib, targetPlatform}:
 
 with lib;
 
-# Define some user flags. Note that none of these should be mutually
-# exclusive. For instance enabling X11 should not imply that Wayland
-# is disabled.
+# Define some user flags. Each one will be passed as an argument to
+# callPackage and can be used directly by packages to configure
+# themselves. Note that none of these should be mutually exclusive.
+# For instance enabling X11 should not imply that Wayland is disabled.
 
 {
 
@@ -19,7 +20,7 @@ with lib;
   };
 
   withX11 = mkOption {
-    default = stdenv.isLinux; # also BSDs?
+    default = targetPlatform.isLinux; # also BSDs?
     type = types.bool;
     description = ''
 
@@ -29,7 +30,7 @@ with lib;
   };
 
   withWayland = mkOption {
-    default = stdenv.isLinux; # also BSDs?
+    default = targetPlatform.isLinux; # also BSDs?
     type = types.bool;
     description = ''
 
@@ -39,7 +40,7 @@ with lib;
   };
 
   withAlsa = mkOption {
-    default = stdenv.isLinux;
+    default = targetPlatform.isLinux;
     type = types.bool;
     description = ''
 
@@ -49,7 +50,7 @@ with lib;
   };
 
   withPulseAudio = mkOption {
-    default = stdenv.isLinux;
+    default = targetPlatform.isLinux;
     type = types.bool;
     description = ''
 
@@ -78,7 +79,7 @@ with lib;
     '';
   };
 
-  withGTK = mkOption {
+  withGtk = mkOption {
     default = false;
     type = types.bool;
     description = ''
@@ -89,7 +90,7 @@ with lib;
   };
 
   withApple = mkOption {
-    default = stdenv.isDarwin;
+    default = targetPlatform.isDarwin;
     type = types.bool;
     description = ''
 
@@ -101,7 +102,7 @@ with lib;
   };
 
   withSystemd = mkOption {
-    default = stdenv.isLinux;
+    default = targetPlatform.isLinux;
     type = types.bool;
     description = ''
 
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index b84fbaa7ab5f..92d7ee43d838 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -119,12 +119,7 @@ let
   # Allow users to specify global use flags that are applied in all
   # packages.
   options = self: super:
-    let config' = (config // (if (config.headless or false)
-                              then { withGTK = false; withX11 = false;
-                                     withAlsa = false; withPulseAudio = false;
-                                     withJack = false; withWayland = false; }
-                              else {}));
-    in lib.mapAttrs (name: option: config'.${name} or option.default)
+    lib.mapAttrs (name: option: config.${name} or option.default)
               (import ./options.nix { inherit (self) lib stdenv; });
 
   # The complete chain of package set builders, applied from top to bottom.
