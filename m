From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/71] include patches
Date: Sun, 26 Oct 2014 20:10:54 +0000
Message-ID: <4677.patch.1edaff1a2a7b@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/1edaff1a2a7b789ce528d5b07f091f9ce2dbceab
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gems.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/gems.nix b/pkgs/development/interpreters/ruby/gems.nix
index cd5ba0b32130..2ef43dbd6589 100644
--- a/pkgs/development/interpreters/ruby/gems.nix
+++ b/pkgs/development/interpreters/ruby/gems.nix
@@ -14,12 +14,21 @@
 
 let
   buildRubyGem = callPackage ./gem.nix {};
+  patches = callPackage ./patches.nix { gems = self; };
+  lib = ruby.stdenv.lib;
 self = rec {
   inherit buildRubyGem;
 
   # import an attrset full of gems, then override badly behaved ones
   importGems = file: args:
-    (callPackage file ({ inherit buildRubyGem; rubyLibs = self; } // args));
+    let
+      builtGems = callPackage file ({ inherit buildRubyGem; rubyLibs = self; } // args);
+    in lib.mapAttrs (gem: deriv:
+      if patches ? "${gem}"
+        then lib.overrideDerivation deriv (oldAttrs:
+          if oldAttrs ? dontPatch && oldAttrs.dontPatch == 1 then {}
+          else patches."${gem}")
+      else deriv) builtGems;
 
   ##################################################################
   # stuff EVERYONE needs
