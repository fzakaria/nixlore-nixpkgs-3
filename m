From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] include patches
Date: Fri, 08 Aug 2014 03:25:52 +0000
Message-ID: <3491.patch.5719ccb651e5@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491/commits/5719ccb651e5271b35a601baddf12a9fdc942b42
X-GitHub-Login: pikajude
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
