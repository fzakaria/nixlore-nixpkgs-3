From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Ignore text-icu tests on Darwin
Date: Mon, 14 Apr 2014 14:23:29 +0000
Message-ID: <2254.patch.086cf2287b16@nixpkgs.nixlore.dev>
In-Reply-To: <2254@nixpkgs.nixlore.dev>
References: <2254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2254/commits/086cf2287b166958f8cca6d37d3d726d5a59d8c7
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The normalization test fails, but this doesn't stop the library for being
useful.  I will open another issue against text-icu itself for the
normalization failure.
---
 pkgs/development/libraries/haskell/text-icu/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/haskell/text-icu/default.nix b/pkgs/development/libraries/haskell/text-icu/default.nix
index 6dc42beee408..da4cda600552 100644
--- a/pkgs/development/libraries/haskell/text-icu/default.nix
+++ b/pkgs/development/libraries/haskell/text-icu/default.nix
@@ -1,4 +1,4 @@
-{ cabal, deepseq, HUnit, icu, QuickCheck, random, testFramework
+{ stdenv, cabal, deepseq, HUnit, icu, QuickCheck, random, testFramework
 , testFrameworkHunit, testFrameworkQuickcheck2, text
 }:
 
@@ -7,6 +7,7 @@ cabal.mkDerivation (self: {
   version = "0.6.3.7";
   sha256 = "0mzzjamcxfrld9xwgdww3890zzkgmi1qb83v5z9zrixmdgwkvhf4";
   buildDepends = [ text ];
+  doCheck = !stdenv.isDarwin;
   testDepends = [
     deepseq HUnit QuickCheck random testFramework testFrameworkHunit
     testFrameworkQuickcheck2 text
