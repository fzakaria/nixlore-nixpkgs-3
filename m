From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/24] flatten namespace
Date: Thu, 23 Apr 2020 00:09:23 +0000
Message-ID: <85827.patch.e9868c1ac77b@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/e9868c1ac77b9420b822a3df354023ffc3c47b7b
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/default.nix | 8 ++------
 pkgs/top-level/all-packages.nix            | 3 ++-
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
index 416d965d9b77..7b5a79dd221a 100644
--- a/pkgs/development/misc/resholve/default.nix
+++ b/pkgs/development/misc/resholve/default.nix
@@ -1,13 +1,9 @@
 { callPackage
 , doCheck ? true
 }:
-let
+
+rec {
   resholve = callPackage ./resholve.nix { inherit doCheck; };
   resholvePackage =
     callPackage ./resholve-package.nix { inherit resholve; };
-
-in
-{
-  inherit resholve;
-  inherit resholvePackage;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ef09f7fad10..827a1866cc0f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6971,7 +6971,8 @@ in
 
   rescuetime = libsForQt5.callPackage ../applications/misc/rescuetime { };
 
-  resholve = callPackage ../development/misc/resholve { };
+  inherit (callPackage ../development/misc/resholve { })
+    resholve resholvePackage;
 
   reuse = callPackage ../tools/package-management/reuse { };
 
