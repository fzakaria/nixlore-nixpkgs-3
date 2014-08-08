From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] correctly implement patching
Date: Fri, 08 Aug 2014 03:25:53 +0000
Message-ID: <3491.patch.1553ae9524a9@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491/commits/1553ae9524a9252d49686d5fa2c05d53c40afd03
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gems.nix    | 15 ++++++++-------
 pkgs/development/interpreters/ruby/patches.nix |  4 ++++
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/gems.nix b/pkgs/development/interpreters/ruby/gems.nix
index 2ef43dbd6589..db1bdc357b3e 100644
--- a/pkgs/development/interpreters/ruby/gems.nix
+++ b/pkgs/development/interpreters/ruby/gems.nix
@@ -22,13 +22,14 @@ self = rec {
   # import an attrset full of gems, then override badly behaved ones
   importGems = file: args:
     let
-      builtGems = callPackage file ({ inherit buildRubyGem; rubyLibs = self; } // args);
-    in lib.mapAttrs (gem: deriv:
-      if patches ? "${gem}"
-        then lib.overrideDerivation deriv (oldAttrs:
-          if oldAttrs ? dontPatch && oldAttrs.dontPatch == 1 then {}
-          else patches."${gem}")
-      else deriv) builtGems;
+      preBuilt = callPackage file ({ inherit buildRubyGem; self = builtGems; } // args);
+      builtGems = self // (lib.mapAttrs (gem: deriv:
+        if patches ? "${gem}"
+          then lib.overrideDerivation deriv (oldAttrs:
+              if oldAttrs ? dontPatch && oldAttrs.dontPatch == 1 then {}
+              else patches."${gem}")
+        else deriv) preBuilt);
+    in builtGems;
 
   ##################################################################
   # stuff EVERYONE needs
diff --git a/pkgs/development/interpreters/ruby/patches.nix b/pkgs/development/interpreters/ruby/patches.nix
index 9d694eac1e42..3350a7866b3c 100644
--- a/pkgs/development/interpreters/ruby/patches.nix
+++ b/pkgs/development/interpreters/ruby/patches.nix
@@ -20,6 +20,10 @@ in
     extraWrapperFlags = "--prefix RUBYLIB : .";
   };
 
+  barber = { gemFlags = "--ignore-dependencies"; };
+  ember_data_source = { gemFlags = "--ignore-dependencies"; };
+  ember_rails = { gemFlags = "--ignore-dependencies"; };
+
   fakes3 = {
     postInstall = ''
       cd $out/${ruby.gemPath}/gems/*
