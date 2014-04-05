From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] criterion needs hastache 0.5
Date: Sat, 05 Apr 2014 19:48:42 +0000
Message-ID: <2133.patch.6617530d3e36@nixpkgs.nixlore.dev>
In-Reply-To: <2133@nixpkgs.nixlore.dev>
References: <2133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2133/commits/6617530d3e36db244c9a6d37be30aacf0736f27a
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/hastache/0.5.nix        | 20 +++++++++++++++++++
 pkgs/top-level/haskell-packages.nix           |  3 ++-
 2 files changed, 22 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/haskell/hastache/0.5.nix

diff --git a/pkgs/development/libraries/haskell/hastache/0.5.nix b/pkgs/development/libraries/haskell/hastache/0.5.nix
new file mode 100644
index 000000000000..c864c7e0a5ff
--- /dev/null
+++ b/pkgs/development/libraries/haskell/hastache/0.5.nix
@@ -0,0 +1,20 @@
+{ cabal, blazeBuilder, filepath, HUnit, ieee754, mtl, syb, text
+, transformers, utf8String
+}:
+
+cabal.mkDerivation (self: {
+  pname = "hastache";
+  version = "0.5.1";
+  sha256 = "05lm7mjzc1hamxcj8akq06081bhp907hrjdkhas3wzm6ran6rwn3";
+  buildDepends = [
+    blazeBuilder filepath ieee754 mtl syb text transformers utf8String
+  ];
+  testDepends = [ HUnit mtl syb text ];
+  meta = {
+    homepage = "http://github.com/lymar/hastache";
+    description = "Haskell implementation of Mustache templates";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+    maintainers = [ self.stdenv.lib.maintainers.andres ];
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 522baf33ff2c..612e18af3268 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -847,7 +847,7 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
 
   cprngAes = callPackage ../development/libraries/haskell/cprng-aes {};
 
-  criterion = callPackage ../development/libraries/haskell/criterion {};
+  criterion = callPackage ../development/libraries/haskell/criterion { hastache = self.hastache_0_5; };
 
   Crypto = callPackage ../development/libraries/haskell/Crypto {};
 
@@ -1317,6 +1317,7 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
   haskore = callPackage ../development/libraries/haskell/haskore {};
 
   hastache = callPackage ../development/libraries/haskell/hastache {};
+  hastache_0_5 = callPackage ../development/libraries/haskell/hastache/0.5.nix {};
 
   heredoc = callPackage ../development/libraries/haskell/heredoc {};
 
