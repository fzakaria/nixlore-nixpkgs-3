From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] options: enableDynamic -> enableShared
Date: Thu, 26 Apr 2018 22:58:26 +0000
Message-ID: <39580.patch.0da616891874@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580/commits/0da616891874ac93a5fcb4d37e079fb970c29c29
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a better name
---
 pkgs/top-level/options.nix         | 8 ++++----
 pkgs/top-level/release-options.nix | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/options.nix b/pkgs/top-level/options.nix
index b74b05415cd6..fe7291e84363 100644
--- a/pkgs/top-level/options.nix
+++ b/pkgs/top-level/options.nix
@@ -126,12 +126,12 @@ with lib;
     '';
   };
 
-  enableDynamic = mkOption {
+  enableShared = mkOption {
     default = true;
     type = types.bool;
     description = ''
 
-      Whether to build packages with dynamic linking. This has
+      Whether to build packages with shared linking. This has
       historically been the default everywhere in Nixpkgs.
 
     '';
@@ -145,8 +145,8 @@ with lib;
       Whether to build packages with static linking if available. Note
       that not all packages support this.
 
-      Packages using this option may or may not also build dynamic
-      libraries. Set enableDynamic to disable those.
+      Packages using this option may or may not also build shared
+      libraries. Set enableShare to disable those.
 
     '';
   };
diff --git a/pkgs/top-level/release-options.nix b/pkgs/top-level/release-options.nix
index 2d76b66fbd65..8c94b8a2d108 100644
--- a/pkgs/top-level/release-options.nix
+++ b/pkgs/top-level/release-options.nix
@@ -31,14 +31,14 @@ lib.mapAttrs (n: v: pkgs v) {
   staticLinux = {
     config = {
       enableStatic = true;
-      enableDynamic = false;
+      enableShared = false;
     };
     localSystem = { system = "x86_64-linux"; };
   };
   staticDarwin = {
     config = {
       enableStatic = true;
-      enableDynamic = false;
+      enableShared = false;
     };
     localSystem = { system = "x86_64-darwin"; };
   };
