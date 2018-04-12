From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level: apply platform config to cross system
Date: Thu, 12 Apr 2018 01:55:51 +0000
Message-ID: <38818.patch.80f76cebd25b@nixpkgs.nixlore.dev>
In-Reply-To: <38818@nixpkgs.nixlore.dev>
References: <38818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38818/commits/80f76cebd25bf9732c41c8a206e8dc89e27ac502
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index da7fc1bed34c..645f9218254a 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -53,15 +53,15 @@ in let
     then configExpr { inherit pkgs; }
     else configExpr;
 
+  # Allow setting the platform in the config file. This take precedence over
+  # the inferred platform, but not over an explicitly passed-in one.
+  configPlatform = builtins.intersectAttrs { platform = null; } config;
+
   # From a minimum of `system` or `config` (actually a target triple, *not*
   # nixpkgs configuration), infer the other one and platform as needed.
-  localSystem = lib.systems.elaborate (
-    # Allow setting the platform in the config file. This take precedence over
-    # the inferred platform, but not over an explicitly passed-in one.
-    builtins.intersectAttrs { platform = null; } config
-    // args.localSystem);
+  localSystem = lib.systems.elaborate ((if crossSystem0 == null then configPlatform else {}) // args.localSystem);
 
-  crossSystem = lib.mapNullable lib.systems.elaborate crossSystem0;
+  crossSystem = lib.mapNullable lib.systems.elaborate (if crossSystem0 != null then crossSystem0 // configPlatform else null);
 
   # A few packages make a new package set to draw their dependencies from.
   # (Currently to get a cross tool chain, or forced-i686 package.) Rather than
