From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell-modules/tensorflow: tensorflow-mnist should not be packaged
Date: Mon, 02 Sep 2019 15:23:15 +0000
Message-ID: <67952.patch.5133e63b057c@nixpkgs.nixlore.dev>
In-Reply-To: <67952@nixpkgs.nixlore.dev>
References: <67952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67952/commits/5133e63b057c3942c45d92c7ceaa9e7c3cb54526
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/tensorflow-packages.nix   | 91 +------------------
 1 file changed, 1 insertion(+), 90 deletions(-)

diff --git a/pkgs/development/haskell-modules/tensorflow-packages.nix b/pkgs/development/haskell-modules/tensorflow-packages.nix
index eab4229fc63c..7aeb2a13def4 100644
--- a/pkgs/development/haskell-modules/tensorflow-packages.nix
+++ b/pkgs/development/haskell-modules/tensorflow-packages.nix
@@ -13,7 +13,7 @@ let
 in
 /*
 (echo {
-  for f in tensorflow{,-*}; do
+  for f in tensorflow{,-core-ops,-logging,-opgen,-ops,-proto,-records{,-conduit},-test}; do
     echo $f '= super.callPackage ('
     cabal2nix . --subpath $f
     echo ') {};'
@@ -158,95 +158,6 @@ echo }) | sed 's1src = ./.;1src = tensorflow-haskell-src;1' | nixfmt
       description = "TensorBoard related functionality";
       license = stdenv.lib.licenses.asl20;
     }) { };
-  tensorflow-mnist = super.callPackage ({ mkDerivation, base, binary, bytestring
-    , containers, filepath, HUnit, lens-family, proto-lens, split, stdenv
-    , tensorflow, tensorflow-core-ops, tensorflow-mnist-input-data
-    , tensorflow-ops, tensorflow-proto, test-framework, test-framework-hunit
-    , text, transformers, vector, zlib }:
-    mkDerivation {
-      pname = "tensorflow-mnist";
-      version = "0.1.0.0";
-      src = tensorflow-haskell-src;
-      postUnpack =
-        "sourceRoot+=/tensorflow-mnist; echo source root reset to $sourceRoot";
-      isLibrary = true;
-      isExecutable = true;
-      enableSeparateDataOutput = true;
-      libraryHaskellDepends = [
-        base
-        binary
-        bytestring
-        containers
-        filepath
-        lens-family
-        proto-lens
-        split
-        tensorflow
-        tensorflow-core-ops
-        tensorflow-proto
-        text
-        vector
-        zlib
-      ];
-      executableHaskellDepends = [
-        base
-        bytestring
-        filepath
-        lens-family
-        proto-lens
-        tensorflow
-        tensorflow-mnist-input-data
-        tensorflow-ops
-        tensorflow-proto
-        text
-        transformers
-        vector
-      ];
-      testHaskellDepends = [
-        base
-        bytestring
-        HUnit
-        lens-family
-        proto-lens
-        tensorflow
-        tensorflow-mnist-input-data
-        tensorflow-ops
-        tensorflow-proto
-        test-framework
-        test-framework-hunit
-        text
-        transformers
-        vector
-      ];
-      homepage = "https://github.com/tensorflow/haskell#readme";
-      description = "TensorFlow demo application for learning MNIST model";
-      license = stdenv.lib.licenses.asl20;
-    }) { };
-  tensorflow-mnist-input-data = super.callPackage ({ mkDerivation, base
-    , bytestring, Cabal, cryptonite, directory, filepath, HTTP, network-uri
-    , stdenv }:
-    mkDerivation {
-      pname = "tensorflow-mnist-input-data";
-      version = "0.1.0.0";
-      src = tensorflow-haskell-src;
-      postUnpack =
-        "sourceRoot+=/tensorflow-mnist-input-data; echo source root reset to $sourceRoot";
-      enableSeparateDataOutput = true;
-      setupHaskellDepends = [
-        base
-        bytestring
-        Cabal
-        cryptonite
-        directory
-        filepath
-        HTTP
-        network-uri
-      ];
-      libraryHaskellDepends = [ base ];
-      homepage = "https://github.com/tensorflow/haskell#readme";
-      description = "Downloader of input data for training MNIST";
-      license = stdenv.lib.licenses.asl20;
-    }) { };
   tensorflow-opgen = super.callPackage ({ mkDerivation, base, bytestring
     , containers, filepath, lens-family, mainland-pretty, optparse-applicative
     , proto-lens, semigroups, stdenv, tensorflow-proto, text }:
