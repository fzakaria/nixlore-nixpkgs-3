From: "Maciek Starzyk" <mstarzyk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] purescript: added dependency on nodejs
Date: Mon, 10 Nov 2014 22:25:14 +0000
Message-ID: <4926.patch.01b37f2cedd2@nixpkgs.nixlore.dev>
In-Reply-To: <4926@nixpkgs.nixlore.dev>
References: <4926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4926/commits/01b37f2cedd25c13e0f84b610d0d25a7dab43d8c
X-GitHub-Login: mstarzyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/purescript/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/purescript/default.nix b/pkgs/development/libraries/haskell/purescript/default.nix
index 08572a3e6100..59283d071e3f 100644
--- a/pkgs/development/libraries/haskell/purescript/default.nix
+++ b/pkgs/development/libraries/haskell/purescript/default.nix
@@ -2,7 +2,7 @@
 
 { cabal, cmdtheline, fileEmbed, filepath, haskeline, monadUnify
 , mtl, parsec, patternArrows, time, transformers
-, unorderedContainers, utf8String
+, unorderedContainers, utf8String, nodejs
 }:
 
 cabal.mkDerivation (self: {
@@ -15,7 +15,7 @@ cabal.mkDerivation (self: {
     cmdtheline fileEmbed filepath haskeline monadUnify mtl parsec
     patternArrows time transformers unorderedContainers utf8String
   ];
-  testDepends = [ filepath mtl parsec transformers utf8String ];
+  testDepends = [ filepath mtl parsec transformers utf8String nodejs ];
   meta = {
     homepage = "http://www.purescript.org/";
     description = "PureScript Programming Language Compiler";
