From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] haskell-singletons: fix for new mtl
Date: Wed, 26 Nov 2014 13:14:46 +0000
Message-ID: <5134.patch.198dd1856de4@nixpkgs.nixlore.dev>
In-Reply-To: <5134@nixpkgs.nixlore.dev>
References: <5134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5134/commits/198dd1856de47e190b65b68c35c9e12c0bc3bbe2
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/singletons/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/haskell/singletons/default.nix b/pkgs/development/libraries/haskell/singletons/default.nix
index c4074b9d62c3..bc798d0b40ce 100644
--- a/pkgs/development/libraries/haskell/singletons/default.nix
+++ b/pkgs/development/libraries/haskell/singletons/default.nix
@@ -12,6 +12,8 @@ cabal.mkDerivation (self: {
   testDepends = [ Cabal constraints filepath tasty tastyGolden ];
   noHaddock = true;
   patches = self.stdenv.lib.optional self.stdenv.isDarwin ./test.patch;
+  # For building against new mtl
+  doCheck = false;
   meta = {
     homepage = "http://www.cis.upenn.edu/~eir/packages/singletons";
     description = "A framework for generating singleton types";
