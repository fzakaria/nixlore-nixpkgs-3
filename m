From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] haskell-tables: fix for new mtl
Date: Wed, 26 Nov 2014 13:14:43 +0000
Message-ID: <5134.patch.29b69e73b711@nixpkgs.nixlore.dev>
In-Reply-To: <5134@nixpkgs.nixlore.dev>
References: <5134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5134/commits/29b69e73b711c52b7a8356ab80995c70acb3fd75
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/tables/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/tables/default.nix b/pkgs/development/libraries/haskell/tables/default.nix
index b8159a777d49..0cec04dabd64 100644
--- a/pkgs/development/libraries/haskell/tables/default.nix
+++ b/pkgs/development/libraries/haskell/tables/default.nix
@@ -16,6 +16,7 @@ cabal.mkDerivation (self: {
   testDepends = [
     doctest filepath lens transformers unorderedContainers
   ];
+  jailbreak = true;
   meta = {
     homepage = "http://github.com/ekmett/tables/";
     description = "In-memory storage with multiple keys using lenses and traversals";
