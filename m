From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/68] Make the version number match the cabal file's version number.
Date: Thu, 25 Dec 2014 03:05:35 +0000
Message-ID: <5463.patch.50275ff2ee25@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/50275ff2ee25dd9e9fda2cb472f6a72a97410975
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary because otherwise the linker flags given at pkgs/build-support/cabal/default.nix:201-203 are ineffective, which causes the built binary to be unable to find its .so file at runtime.  This appears to only affect executables that are built in the same cabal package as the library they require.
---
 pkgs/development/tools/haskell/ghcjs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/haskell/ghcjs/default.nix b/pkgs/development/tools/haskell/ghcjs/default.nix
index be12c31b91d3..65d68a5089fb 100644
--- a/pkgs/development/tools/haskell/ghcjs/default.nix
+++ b/pkgs/development/tools/haskell/ghcjs/default.nix
@@ -11,7 +11,7 @@
 
 cabal.mkDerivation (self: rec {
   pname = "ghcjs";
-  version = "c9ce6b9d";
+  version = "0.1.0";
   src = fetchgit {
     url = git://github.com/ghcjs/ghcjs.git;
     rev = "c9ce6b9d87296b1236d5ef0f7d5236b2cedcff84";
