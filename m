From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/71] simplify expressions
Date: Sun, 26 Oct 2014 20:11:22 +0000
Message-ID: <4677.patch.9eedf0f2184f@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/9eedf0f2184f496cbf51a08e9fa0503c368522bd
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/fixes.nix | 14 ++++----------
 pkgs/development/interpreters/ruby/gem.nix   |  6 +-----
 2 files changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/fixes.nix b/pkgs/development/interpreters/ruby/fixes.nix
index ddd673004d36..7314bc2a0083 100644
--- a/pkgs/development/interpreters/ruby/fixes.nix
+++ b/pkgs/development/interpreters/ruby/fixes.nix
@@ -21,6 +21,7 @@
 , which, postgresql, v8_3_16_14, clang }:
 
 let
+  id = x: x;
   v8 = v8_3_16_14;
 
   gems = lib.mapAttrs (name: config:
@@ -31,17 +32,10 @@ let
   instantiate = (name: attrs:
     let
       # Turn dependency strings into actual derivations.
-      gemPath = map (name: builtins.getAttr name gems) (attrs.dependencies or []);
-      fix = if (builtins.hasAttr name fixes)
-            then (builtins.getAttr name fixes) attrs
-            else {};
+      gemPath = map (name: gems."${name}") (attrs.dependencies or []);
+      fixedAttrs = (fixes."${name}" or id) attrs;
     in
-      buildRubyGem (attrs // {
-        inherit gemPath;
-        # Disable the checkPhase as there no single way to run tests for a given
-        # gem: https://github.com/rubygems/rubygems/issues/730
-        checkPhase = ":";
-      } // fix)
+      buildRubyGem (fixedAttrs // { inherit gemPath; })
   );
 
   fixes = {
diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index 95246797a704..ce0b8e15fec2 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -48,11 +48,7 @@ in ruby.stdenv.mkDerivation (attrs // {
     fi
   '';
 
-  checkPhase = ''
-    runHook preCheck
-    ${attrs.checkPhase or "${rake}/bin/rake spec"}
-    runHook postCheck
-  '';
+  checkPhase = "true";
 
   buildPhase = ''
     runHook preBuild
