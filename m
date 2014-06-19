From: =?utf-8?q?S=C3=B6nke_Hahn?= <soenkehahn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-digestive-functors-aeson: fix compilation
Date: Thu, 19 Jun 2014 08:39:01 +0000
Message-ID: <3013.patch.5df2bcb895ac@nixpkgs.nixlore.dev>
In-Reply-To: <3013@nixpkgs.nixlore.dev>
References: <3013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3013/commits/5df2bcb895ac59e94630b2edc72b16efc747e9c6
X-GitHub-Login: soenkehahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an upper bound in the cabal build-depends (lens <4.2). Added
'jailbreak = true'.
---
 .../libraries/haskell/digestive-functors-aeson/default.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/digestive-functors-aeson/default.nix b/pkgs/development/libraries/haskell/digestive-functors-aeson/default.nix
index b6a5ae78f825..ec33290360ef 100644
--- a/pkgs/development/libraries/haskell/digestive-functors-aeson/default.nix
+++ b/pkgs/development/libraries/haskell/digestive-functors-aeson/default.nix
@@ -7,6 +7,7 @@ cabal.mkDerivation (self: {
   version = "1.1.8";
   sha256 = "0qvzr9s0vzgzh7mix6ncjn731krln9w47zrqb5jkj92rv7mf5sgz";
   buildDepends = [ aeson digestiveFunctors lens safe text vector ];
+  jailbreak = true;
   testDepends = [
     aeson digestiveFunctors HUnit mtl scientific tasty tastyHunit text
   ];
