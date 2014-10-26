From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/71] don't forget: patch gems in gems.nix too!
Date: Sun, 26 Oct 2014 20:11:08 +0000
Message-ID: <4677.patch.e5783d017d2d@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/e5783d017d2db818c970bd4affe9d121b1370123
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gems.nix   | 24 +++++++++++++------
 .../development/interpreters/ruby/patches.nix |  2 +-
 2 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/gems.nix b/pkgs/development/interpreters/ruby/gems.nix
index 3eed57d7d5ec..f9ebab243f0b 100644
--- a/pkgs/development/interpreters/ruby/gems.nix
+++ b/pkgs/development/interpreters/ruby/gems.nix
@@ -11,6 +11,13 @@
 
 let
   lib = ruby.stdenv.lib;
+  patchGemsWith = gems: patches:
+    lib.mapAttrs (gem: drv:
+      if patches ? "${gem}"
+        then lib.overrideDerivation drv (oldAttrs:
+          if oldAttrs ? dontPatch && !(oldAttrs.dontPatch == false || oldAttrs.dontPatch == null) then {}
+          else patches."${gem}")
+        else drv) gems;
 self = rec {
   buildRubyGem = callPackage ./gem.nix { inherit ruby rake; };
 
@@ -19,12 +26,7 @@ self = rec {
     let
       patches = callPackage ./patches.nix { inherit ruby; gems = builtGems; };
       preBuilt = callPackage file ({ inherit buildRubyGem; self = builtGems; } // args);
-      builtGems = self // (lib.mapAttrs (gem: deriv:
-        if patches ? "${gem}"
-          then lib.overrideDerivation deriv (oldAttrs:
-              if oldAttrs ? dontPatch && !(oldAttrs.dontPatch == false || oldAttrs.dontPatch == null) then {}
-              else patches."${gem}")
-        else deriv) preBuilt);
+      builtGems = self // patchGemsWith preBuilt patches;
     in builtGems;
 
   ##################################################################
@@ -112,4 +114,12 @@ self = rec {
     gemPath = [ dotenv_deployment ];
     sha256 = "09z0y0d6bks7i0sqvd8szfqj9i1kkj01anzly7shi83b3gxhrq9m";
   };
-}; in self
+
+  pg = buildRubyGem {
+    name = "pg-0.17.1";
+    sha256 = "19hhlq5cp0cgm9b8daxjn8rkk8fq7bxxv1gd43l2hk0qgy7kx4z7";
+  };
+};
+  boringPatches = callPackage ./patches.nix { inherit ruby; gems = self; };
+  patchedSelf = patchGemsWith self boringPatches;
+in patchedSelf
diff --git a/pkgs/development/interpreters/ruby/patches.nix b/pkgs/development/interpreters/ruby/patches.nix
index 763c61fa55b1..5fb5432834f8 100644
--- a/pkgs/development/interpreters/ruby/patches.nix
+++ b/pkgs/development/interpreters/ruby/patches.nix
@@ -27,7 +27,7 @@ in
   rbtrace = { dontBuild = 1; };
   method_source = { dontBuild = 1; };
 
-  pg = { buildInputs = [ postgresql ]; };
+  pg = { buildFlags = ["--with-pg-config=${postgresql}/bin/pg_config"]; };
 
   nokogiri = {
     buildInputs = [ libxml2 ];
