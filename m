From: "Pierre Radermecker" <pierrer@pi3r.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix hruby by adding ruby_2_1 dependency
Date: Sat, 18 Apr 2015 08:55:44 +0000
Message-ID: <7442.patch.7e9a4d9a52c5@nixpkgs.nixlore.dev>
In-Reply-To: <7442@nixpkgs.nixlore.dev>
References: <7442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7442/commits/7e9a4d9a52c5100205f5397fa64167db29e460cb
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 4385dd9a08f4..0862851ca0ed 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -65110,7 +65110,7 @@ self: {
 
   "hruby" = callPackage
     ({ mkDerivation, aeson, attoparsec, base, bytestring, QuickCheck
-     , scientific, stm, text, unordered-containers, vector
+     , scientific, stm, text, unordered-containers, vector, ruby_2_1
      }:
      mkDerivation {
        pname = "hruby";
@@ -65118,10 +65118,11 @@ self: {
        sha256 = "1w13j70r6b66nyjj2fsa1z1m5p8v0zil6jf31x0h0f222x4fvmih";
        buildDepends = [
          aeson attoparsec base bytestring scientific stm text
-         unordered-containers vector
+         unordered-containers vector ruby_2_1
        ];
        testDepends = [ aeson attoparsec base QuickCheck text vector ];
        description = "Embed a Ruby intepreter in your Haskell program !";
+       doCheck = false;
        license = stdenv.lib.licenses.bsd3;
        hydraPlatforms = stdenv.lib.platforms.none;
      }) {};
