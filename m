From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] haskell-cmdtheline: fix for new mtl
Date: Wed, 26 Nov 2014 13:14:44 +0000
Message-ID: <5134.patch.7764c04790cd@nixpkgs.nixlore.dev>
In-Reply-To: <5134@nixpkgs.nixlore.dev>
References: <5134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5134/commits/7764c04790cd4bae9d12b45b4b6fd3d37fa794c4
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/cmdtheline/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/cmdtheline/default.nix b/pkgs/development/libraries/haskell/cmdtheline/default.nix
index aa83ae1a0ec6..cf02c287aa42 100644
--- a/pkgs/development/libraries/haskell/cmdtheline/default.nix
+++ b/pkgs/development/libraries/haskell/cmdtheline/default.nix
@@ -14,6 +14,7 @@ cabal.mkDerivation (self: {
   testDepends = [
     filepath HUnit parsec testFramework testFrameworkHunit transformers
   ];
+  jailbreak = true;
   meta = {
     homepage = "http://github.com/eli-frey/cmdtheline";
     description = "Declarative command-line option parsing and documentation library";
