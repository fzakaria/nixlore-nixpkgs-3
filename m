From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pkgsMusl.haskell.compiler.ghc984Binary: remove musl specific configure flag
Date: Fri, 25 Dec 2026 13:37:37 +0000
Message-ID: <607219.patch.af8377317130@nixpkgs.nixlore.dev>
In-Reply-To: <607219@nixpkgs.nixlore.dev>
References: <607219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607219/commits/af83773171300e8d21e959fe839161fc83a048be
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was introduced for GHC 8.2 in 2018 - but running the build without
it succeeds today.
---
 pkgs/development/compilers/ghc/9.8.4-binary.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/ghc/9.8.4-binary.nix b/pkgs/development/compilers/ghc/9.8.4-binary.nix
index ad87c8962881..6a3dda384c8b 100644
--- a/pkgs/development/compilers/ghc/9.8.4-binary.nix
+++ b/pkgs/development/compilers/ghc/9.8.4-binary.nix
@@ -305,10 +305,7 @@ stdenv.mkDerivation {
   dontUpdateAutotoolsGnuConfigScripts = true;
 
   configurePlatforms = [ ];
-  configureFlags =
-    lib.optional stdenv.hostPlatform.isDarwin "--with-gcc=${./gcc-clang-wrapper.sh}"
-    # From: https://github.com/NixOS/nixpkgs/pull/43369/commits
-    ++ lib.optional stdenv.hostPlatform.isMusl "--disable-ld-override";
+  configureFlags = lib.optional stdenv.hostPlatform.isDarwin "--with-gcc=${./gcc-clang-wrapper.sh}";
 
   # No building is necessary, but calling make without flags ironically
   # calls install-strip ...
