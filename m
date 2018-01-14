From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] linuxPackages.spl: eval, 84d8ef6e2fc869b5405a9a2590d848283a48a10b
Date: Sun, 14 Jan 2018 00:00:50 +0000
Message-ID: <33844.patch.247bc902c52b@nixpkgs.nixlore.dev>
In-Reply-To: <33844@nixpkgs.nixlore.dev>
References: <33844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33844/commits/247bc902c52bf1d6011d2f98b4ed799318734370
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Second attempt.

(cherry picked from commit 0d321897fb91ccf092e9c077b2e4007810e54f95)
---
 pkgs/os-specific/linux/zfs/default.nix | 2 +-
 pkgs/top-level/all-packages.nix        | 9 ++-------
 2 files changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 56cec0da0427..418b43cce688 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -39,7 +39,7 @@ let
       patches = extraPatches;
 
       nativeBuildInputs = [ autoreconfHook nukeReferences ]
-         ++ optional buildUser kernel.moduleBuildDependencies;
+         ++ optional buildKernel kernel.moduleBuildDependencies;
       buildInputs = [ autoreconfHook nukeReferences ]
         ++ optionals buildKernel [ spl ]
         ++ optionals buildUser [ zlib libuuid python attr ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aa18da07268e..09cd805a546a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12494,9 +12494,8 @@ with pkgs;
 
     sch_cake = callPackage ../os-specific/linux/sch_cake { };
 
-    inherit (callPackage ../os-specific/linux/spl {
-      inherit kernel;
-    }) splStable splUnstable;
+    inherit (callPackage ../os-specific/linux/spl {})
+      splStable splUnstable;
 
     spl = splStable;
 
@@ -12828,10 +12827,6 @@ with pkgs;
 
   statifier = callPackage ../os-specific/linux/statifier { };
 
-  inherit (callPackage ../os-specific/linux/spl {
-    configFile = "user";
-  }) splStable splUnstable;
-
   sysdig = callPackage ../os-specific/linux/sysdig {
     kernel = null;
   }; # pkgs.sysdig is a client, for a driver look at linuxPackagesFor
