From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/68] Add ssl support to snapServer package.
Date: Thu, 25 Dec 2014 03:05:29 +0000
Message-ID: <5463.patch.2f4517697eb0@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/2f4517697eb0882a5047faad3f8f42483f4d417e
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/snap/server.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/snap/server.nix b/pkgs/development/libraries/haskell/snap/server.nix
index 4dca1dea2843..e5835948d9e3 100644
--- a/pkgs/development/libraries/haskell/snap/server.nix
+++ b/pkgs/development/libraries/haskell/snap/server.nix
@@ -1,7 +1,7 @@
 { cabal, attoparsec, attoparsecEnumerator, blazeBuilder
 , blazeBuilderEnumerator, caseInsensitive, enumerator
 , MonadCatchIOTransformers, mtl, network, snapCore, text, time
-, unixCompat
+, unixCompat, HsOpenSSL, useOpenssl ? false
 }:
 
 cabal.mkDerivation (self: {
@@ -12,7 +12,8 @@ cabal.mkDerivation (self: {
     attoparsec attoparsecEnumerator blazeBuilder blazeBuilderEnumerator
     caseInsensitive enumerator MonadCatchIOTransformers mtl network
     snapCore text time unixCompat
-  ];
+  ] ++ self.stdenv.lib.optional useOpenssl HsOpenSSL;
+  configureFlags = [ ] ++ self.stdenv.lib.optional useOpenssl "-fopenssl";
   meta = {
     homepage = "http://snapframework.com/";
     description = "A fast, iteratee-based, epoll-enabled web server for the Snap Framework";
