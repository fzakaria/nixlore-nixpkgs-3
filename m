From: "Greyson Fischer" <greyson@foosoft.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heist haskell package: fixed missing test dependency
Date: Thu, 01 Dec 2016 11:37:25 +0000
Message-ID: <20832.patch.a95341d42312@nixpkgs.nixlore.dev>
In-Reply-To: <20832@nixpkgs.nixlore.dev>
References: <20832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20832/commits/a95341d42312abef3bc5fa65a2853099e273517e
X-GitHub-Login: greyson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index e585dd64a3d0..420d8738741b 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -85609,7 +85609,7 @@ self: {
     ({ mkDerivation, aeson, attoparsec, base, bifunctors, blaze-builder
      , blaze-html, bytestring, containers, directory, directory-tree
      , dlist, filepath, hashable, HUnit, lens, lifted-base, map-syntax
-     , monad-control, mtl, process, QuickCheck, random, test-framework
+     , monad-control, mtl, pandoc, process, QuickCheck, random, test-framework
      , test-framework-hunit, test-framework-quickcheck2, text, time
      , transformers, transformers-base, unordered-containers, vector
      , xmlhtml
@@ -85634,6 +85634,9 @@ self: {
          test-framework-quickcheck2 text time transformers transformers-base
          unordered-containers vector xmlhtml
        ];
+       testToolDepends = [
+         pandoc
+       ];
        homepage = "http://snapframework.com/";
        description = "An Haskell template system supporting both HTML5 and XML";
        license = stdenv.lib.licenses.bsd3;
