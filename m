From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] haskell-wizards: fix for new mtl
Date: Wed, 26 Nov 2014 13:14:42 +0000
Message-ID: <5134.patch.35be63ca0c1b@nixpkgs.nixlore.dev>
In-Reply-To: <5134@nixpkgs.nixlore.dev>
References: <5134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5134/commits/35be63ca0c1bd2ab2556e13b2440bbbed0b2b7e5
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/wizards/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/wizards/default.nix b/pkgs/development/libraries/haskell/wizards/default.nix
index ce1dd5796973..6810dd4877f2 100644
--- a/pkgs/development/libraries/haskell/wizards/default.nix
+++ b/pkgs/development/libraries/haskell/wizards/default.nix
@@ -7,6 +7,7 @@ cabal.mkDerivation (self: {
   version = "1.0.1";
   sha256 = "08dn24injfzvhs34yw39y336pyi6p98bdrafx3lhd6lcbp531sca";
   buildDepends = [ controlMonadFree haskeline mtl transformers ];
+  jailbreak = true;
   meta = {
     description = "High level, generic library for interrogative user interfaces";
     license = self.stdenv.lib.licenses.bsd3;
