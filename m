From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell-modules: update tensorflow for 1.14
Date: Mon, 02 Sep 2019 15:23:14 +0000
Message-ID: <67952.patch.74e0148fa560@nixpkgs.nixlore.dev>
In-Reply-To: <67952@nixpkgs.nixlore.dev>
References: <67952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67952/commits/74e0148fa5608e96efae8a8ff07fe02cfca2f726
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |   4 +-
 .../configuration-hackage2nix.yaml            |   3 -
 .../configuration-tensorflow.nix              | 105 -----
 pkgs/development/haskell-modules/default.nix  |   7 +-
 .../haskell-modules/tensorflow-packages.nix   | 399 ++++++++++++++++++
 5 files changed, 407 insertions(+), 111 deletions(-)
 delete mode 100644 pkgs/development/haskell-modules/configuration-tensorflow.nix
 create mode 100644 pkgs/development/haskell-modules/tensorflow-packages.nix

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1fc8d68164b0..86e460c43021 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1218,4 +1218,6 @@ self: super: {
   # https://github.com/elliottt/hsopenid/issues/15
   openid = markBroken super.openid;
 
-} // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
+  tensorflow-proto = super.tensorflow-proto.override { inherit (pkgs) protobuf; };
+  tensorflow = super.tensorflow.override { libtensorflow = pkgs.libtensorflow-bin; };
+}
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 8817b6558e07..02c5696d9a02 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2515,9 +2515,6 @@ extra-packages:
   - persistent >=2.5 && <2.8            # pre-lts-11.x versions neeed by git-annex 6.20180227
   - persistent-sqlite < 2.7             # pre-lts-11.x versions neeed by git-annex 6.20180227
   - primitive == 0.5.1.*                # required to build alex with GHC 6.12.3
-  - proto-lens == 0.2.*                 # required for tensorflow-proto-0.1.x on GHC 8.2.x
-  - proto-lens-protobuf-types == 0.2.*  # required for tensorflow-proto-0.1.x on GHC 8.2.x
-  - proto-lens-protoc == 0.2.*          # required for tensorflow-proto-0.1.x on GHC 8.2.x
   - QuickCheck < 2                      # required by test-framework-quickcheck and its users
   - resolv == 0.1.1.2                   # required to build cabal-install-3.0.0.0 with pre ghc-8.8.x
   - resourcet ==1.1.*                   # pre-lts-11.x versions neeed by git-annex 6.20180227
diff --git a/pkgs/development/haskell-modules/configuration-tensorflow.nix b/pkgs/development/haskell-modules/configuration-tensorflow.nix
deleted file mode 100644
index 43a3b82923ba..000000000000
--- a/pkgs/development/haskell-modules/configuration-tensorflow.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{ pkgs, haskellLib }:
-
-with haskellLib;
-
-self: super:
-let
-  tensorflow-haskell = pkgs.fetchFromGitHub {
-    owner = "tensorflow";
-    repo = "haskell";
-    rev = "85bf0bb12cecfcdfcf31dea43b67cbe44576f685";
-    sha256 = "1xbwc8y4a7n2163g746dpyh1q86rbxaw3d41kcy1mbhvmfqq56x7";
-    fetchSubmodules = true;
-  };
-
-  setSourceRoot = dir: drv: drv.overrideAttrs (_oldAttrs: {sourceRoot = "source/${dir}";});
-
-  proto-lens = self.proto-lens_0_2_2_0;
-  proto-lens-protoc = self.proto-lens-protoc_0_2_2_3;
-  proto-lens-protobuf-types = self.proto-lens-protobuf-types_0_2_2_0;
-  mainland-pretty = self.mainland-pretty_0_6_2;
-in
-{
-  proto-lens_0_2_2_0 = appendPatch super.proto-lens_0_2_2_0 ./patches/proto-lens-0.2.2.0.patch;
-  proto-lens-descriptors = doJailbreak (super.proto-lens-descriptors.override {
-    inherit proto-lens;
-    lens-labels = self.lens-labels_0_1_0_2;
-  });
-  proto-lens-protoc_0_2_2_3 = appendPatch (addBuildDepend (super.proto-lens-protoc_0_2_2_3.override {
-    inherit proto-lens;
-    haskell-src-exts = self.haskell-src-exts_1_19_1;
-  }) self.semigroups) ./patches/proto-lens-protoc-0.2.2.3.patch;
-  proto-lens-protobuf-types_0_2_2_0 = doJailbreak (super.proto-lens-protobuf-types_0_2_2_0.override {
-    inherit proto-lens proto-lens-protoc;
-  });
-
-  lens-labels_0_1_0_2 = doJailbreak super.lens-labels_0_1_0_2;
-
-  haskell-src-exts_1_19_1 = appendPatch (doJailbreak super.haskell-src-exts_1_19_1) (
-    # Adapt to the Semigroup–Monoid Proposal (enables building on GHC >= 8.4)
-    pkgs.fetchpatch {
-      url = https://github.com/haskell-suite/haskell-src-exts/commit/258e072fe9e37f94360b7488b58ea2832843bbb8.patch;
-      sha256 = "0ja6ai41v9plinlhjwja282m6ahn6mw4xi79np0jxqk83cg0z1ff";
-    }
-  );
-
-  tensorflow-proto = super.tensorflow-proto.override {
-    inherit proto-lens proto-lens-protoc proto-lens-protobuf-types;
-  };
-  tensorflow = super.tensorflow.override {
-    inherit mainland-pretty proto-lens;
-  };
-  tensorflow-core-ops = super.tensorflow-core-ops.override {
-    inherit mainland-pretty proto-lens;
-  };
-  tensorflow-logging = super.tensorflow-logging.override {
-    inherit proto-lens;
-  };
-  tensorflow-mnist = overrideCabal (super.tensorflow-mnist.override {
-    inherit proto-lens;
-    # https://github.com/tensorflow/haskell/issues/215
-    tensorflow-mnist-input-data = self.tensorflow-mnist-input-data;
-  }) (_drv: { broken = false; });
-  tensorflow-mnist-input-data = setSourceRoot "tensorflow-mnist-input-data" (super.callPackage (
-    { mkDerivation, base, bytestring, Cabal, cryptonite, directory
-    , filepath, HTTP, network-uri, stdenv
-    }:
-
-    let
-      fileInfos = {
-        "train-images-idx3-ubyte.gz" = "440fcabf73cc546fa21475e81ea370265605f56be210a4024d2ca8f203523609";
-        "train-labels-idx1-ubyte.gz" = "3552534a0a558bbed6aed32b30c495cca23d567ec52cac8be1a0730e8010255c";
-        "t10k-images-idx3-ubyte.gz"  = "8d422c7b0a1c1c79245a5bcf07fe86e33eeafee792b84584aec276f5a2dbc4e6";
-        "t10k-labels-idx1-ubyte.gz"  = "f7ae60f92e00ec6debd23a6088c31dbd2371eca3ffa0defaefb259924204aec6";
-      };
-      downloads = with pkgs.lib; flip mapAttrsToList fileInfos (name: sha256:
-                    pkgs.fetchurl {
-                      url = "http://yann.lecun.com/exdb/mnist/${name}";
-                      inherit sha256;
-                    });
-    in
-    mkDerivation {
-      pname = "tensorflow-mnist-input-data";
-      version = "0.1.0.0";
-      src = tensorflow-haskell;
-      enableSeparateDataOutput = true;
-      setupHaskellDepends = [
-        base bytestring Cabal cryptonite directory filepath HTTP
-        network-uri
-      ];
-      preConfigure = pkgs.lib.strings.concatStringsSep "\n" (
-          map (x: "ln -s ${x} data/$(stripHash ${x})") downloads
-        );
-      libraryHaskellDepends = [ base ];
-      homepage = "https://github.com/tensorflow/haskell#readme";
-      description = "Downloader of input data for training MNIST";
-      license = stdenv.lib.licenses.asl20;
-    }
-  ) {});
-  tensorflow-opgen = super.tensorflow-opgen.override {
-    inherit mainland-pretty proto-lens;
-  };
-  tensorflow-ops = super.tensorflow-ops.override {
-    inherit proto-lens;
-  };
-}
diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index a4f0399cf3c6..d72704c023ed 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -5,6 +5,7 @@
 , overrides ? (self: super: {})
 , initialPackages ? import ./initial-packages.nix
 , nonHackagePackages ? import ./non-hackage-packages.nix
+, packagesTensorflow ? import ./tensorflow-packages.nix
 , configurationCommon ? import ./configuration-common.nix
 , configurationNix ? import ./configuration-nix.nix
 }:
@@ -21,6 +22,7 @@ let
 
   commonConfiguration = configurationCommon { inherit pkgs haskellLib; };
   nixConfiguration = configurationNix { inherit pkgs haskellLib; };
+  tensorflowPackages = packagesTensorflow { inherit (pkgs) fetchFromGitHub; };
 
   extensible-self = makeExtensible
     (extends overrides
@@ -28,8 +30,9 @@ let
         (extends compilerConfig
           (extends commonConfiguration
             (extends nixConfiguration
-              (extends nonHackagePackages
-                haskellPackages))))));
+              (extends tensorflowPackages
+                (extends nonHackagePackages
+                  haskellPackages)))))));
 
 in
 
diff --git a/pkgs/development/haskell-modules/tensorflow-packages.nix b/pkgs/development/haskell-modules/tensorflow-packages.nix
new file mode 100644
index 000000000000..eab4229fc63c
--- /dev/null
+++ b/pkgs/development/haskell-modules/tensorflow-packages.nix
@@ -0,0 +1,399 @@
+{ fetchFromGitHub }:
+
+self: super:
+let
+  # https://github.com/tensorflow/haskell/pull/247
+  tensorflow-haskell-src = fetchFromGitHub {
+    owner = "yorickvP";
+    repo = "haskell";
+    rev = "0dba27f38c983de52d8160221665bbc513f7313b";
+    sha256 = "1yflcwi8pxraiidjsg07flw9rdplqxr4x75sc88yd9x3zj5hwpa7";
+    fetchSubmodules = true;
+  };
+in
+/*
+(echo {
+  for f in tensorflow{,-*}; do
+    echo $f '= super.callPackage ('
+    cabal2nix . --subpath $f
+    echo ') {};'
+  done
+echo }) | sed 's1src = ./.;1src = tensorflow-haskell-src;1' | nixfmt
+*/
+{
+  tensorflow = super.callPackage ({ mkDerivation, async, attoparsec, base
+    , bytestring, c2hs, containers, data-default, exceptions, fgl, HUnit
+    , lens-family, libtensorflow, mainland-pretty, mtl, proto-lens, semigroups
+    , split, stdenv, temporary, tensorflow-proto, test-framework
+    , test-framework-hunit, test-framework-quickcheck2, text, transformers
+    , vector }:
+    mkDerivation {
+      pname = "tensorflow";
+      version = "0.2.0.0";
+      src = tensorflow-haskell-src;
+      postUnpack =
+        "sourceRoot+=/tensorflow; echo source root reset to $sourceRoot";
+      libraryHaskellDepends = [
+        async
+        attoparsec
+        base
+        bytestring
+        containers
+        data-default
+        exceptions
+        fgl
+        lens-family
+        mainland-pretty
+        mtl
+        proto-lens
+        semigroups
+        split
+        temporary
+        tensorflow-proto
+        text
+        transformers
+        vector
+      ];
+      librarySystemDepends = [ libtensorflow ];
+      libraryToolDepends = [ c2hs ];
+      testHaskellDepends = [
+        attoparsec
+        base
+        bytestring
+        HUnit
+        lens-family
+        proto-lens
+        tensorflow-proto
+        test-framework
+        test-framework-hunit
+        test-framework-quickcheck2
+      ];
+      homepage = "https://github.com/tensorflow/haskell#readme";
+      description = "TensorFlow bindings";
+      license = stdenv.lib.licenses.asl20;
+    }) { };
+  tensorflow-core-ops = super.callPackage ({ mkDerivation, base, bytestring
+    , Cabal, directory, filepath, lens-family, mainland-pretty, proto-lens
+    , stdenv, tensorflow, tensorflow-opgen, text }:
+    mkDerivation {
+      pname = "tensorflow-core-ops";
+      version = "0.2.0.0";
+      src = tensorflow-haskell-src;
+      postUnpack =
+        "sourceRoot+=/tensorflow-core-ops; echo source root reset to $sourceRoot";
+      setupHaskellDepends = [
+        base
+        bytestring
+        Cabal
+        directory
+        filepath
+        mainland-pretty
+        proto-lens
+        tensorflow
+        tensorflow-opgen
+        text
+      ];
+      libraryHaskellDepends =
+        [ base bytestring lens-family proto-lens tensorflow text ];
+      homepage = "https://github.com/tensorflow/haskell#readme";
+      description = "Haskell wrappers for Core Tensorflow Ops";
+      license = stdenv.lib.licenses.asl20;
+    }) { };
+  tensorflow-logging = super.callPackage ({ mkDerivation, base, bytestring
+    , conduit, data-default, directory, exceptions, filepath, hostname, HUnit
+    , lens-family, proto-lens, resourcet, stdenv, stm, stm-chans, stm-conduit
+    , temporary, tensorflow, tensorflow-core-ops, tensorflow-ops
+    , tensorflow-proto, tensorflow-records-conduit, test-framework
+    , test-framework-hunit, text, time, transformers }:
+    mkDerivation {
+      pname = "tensorflow-logging";
+      version = "0.2.0.0";
+      src = tensorflow-haskell-src;
+      postUnpack =
+        "sourceRoot+=/tensorflow-logging; echo source root reset to $sourceRoot";
+      libraryHaskellDepends = [
+        base
+        bytestring
+        conduit
+        data-default
+        directory
+        exceptions
+        filepath
+        hostname
+        lens-family
+        proto-lens
+        resourcet
+        stm
+        stm-chans
+        stm-conduit
+        tensorflow
+        tensorflow-core-ops
+        tensorflow-ops
+        tensorflow-proto
+        tensorflow-records-conduit
+        text
+        time
+        transformers
+      ];
+      testHaskellDepends = [
+        base
+        bytestring
+        conduit
+        data-default
+        directory
+        filepath
+        HUnit
+        lens-family
+        proto-lens
+        resourcet
+        temporary
+        tensorflow
+        tensorflow-proto
+        tensorflow-records-conduit
+        test-framework
+        test-framework-hunit
+        text
+      ];
+      homepage = "https://github.com/tensorflow/haskell#readme";
+      description = "TensorBoard related functionality";
+      license = stdenv.lib.licenses.asl20;
+    }) { };
+  tensorflow-mnist = super.callPackage ({ mkDerivation, base, binary, bytestring
+    , containers, filepath, HUnit, lens-family, proto-lens, split, stdenv
+    , tensorflow, tensorflow-core-ops, tensorflow-mnist-input-data
+    , tensorflow-ops, tensorflow-proto, test-framework, test-framework-hunit
+    , text, transformers, vector, zlib }:
+    mkDerivation {
+      pname = "tensorflow-mnist";
+      version = "0.1.0.0";
+      src = tensorflow-haskell-src;
+      postUnpack =
+        "sourceRoot+=/tensorflow-mnist; echo source root reset to $sourceRoot";
+      isLibrary = true;
+      isExecutable = true;
+      enableSeparateDataOutput = true;
+      libraryHaskellDepends = [
+        base
+        binary
+        bytestring
+        containers
+        filepath
+        lens-family
+        proto-lens
+        split
+        tensorflow
+        tensorflow-core-ops
+        tensorflow-proto
+        text
+        vector
+        zlib
+      ];
+      executableHaskellDepends = [
+        base
+        bytestring
+        filepath
+        lens-family
+        proto-lens
+        tensorflow
+        tensorflow-mnist-input-data
+        tensorflow-ops
+        tensorflow-proto
+        text
+        transformers
+        vector
+      ];
+      testHaskellDepends = [
+        base
+        bytestring
+        HUnit
+        lens-family
+        proto-lens
+        tensorflow
+        tensorflow-mnist-input-data
+        tensorflow-ops
+        tensorflow-proto
+        test-framework
+        test-framework-hunit
+        text
+        transformers
+        vector
+      ];
+      homepage = "https://github.com/tensorflow/haskell#readme";
+      description = "TensorFlow demo application for learning MNIST model";
+      license = stdenv.lib.licenses.asl20;
+    }) { };
+  tensorflow-mnist-input-data = super.callPackage ({ mkDerivation, base
+    , bytestring, Cabal, cryptonite, directory, filepath, HTTP, network-uri
+    , stdenv }:
+    mkDerivation {
+      pname = "tensorflow-mnist-input-data";
+      version = "0.1.0.0";
+      src = tensorflow-haskell-src;
+      postUnpack =
+        "sourceRoot+=/tensorflow-mnist-input-data; echo source root reset to $sourceRoot";
+      enableSeparateDataOutput = true;
+      setupHaskellDepends = [
+        base
+        bytestring
+        Cabal
+        cryptonite
+        directory
+        filepath
+        HTTP
+        network-uri
+      ];
+      libraryHaskellDepends = [ base ];
+      homepage = "https://github.com/tensorflow/haskell#readme";
+      description = "Downloader of input data for training MNIST";
+      license = stdenv.lib.licenses.asl20;
+    }) { };
+  tensorflow-opgen = super.callPackage ({ mkDerivation, base, bytestring
+    , containers, filepath, lens-family, mainland-pretty, optparse-applicative
+    , proto-lens, semigroups, stdenv, tensorflow-proto, text }:
+    mkDerivation {
+      pname = "tensorflow-opgen";
+      version = "0.2.0.0";
+      src = tensorflow-haskell-src;
+      postUnpack =
+        "sourceRoot+=/tensorflow-opgen; echo source root reset to $sourceRoot";
+      libraryHaskellDepends = [
+        base
+        bytestring
+        containers
+        filepath
+        lens-family
+        mainland-pretty
+        optparse-applicative
+        proto-lens
+        semigroups
+        tensorflow-proto
+        text
+      ];
+      homepage = "https://github.com/tensorflow/haskell#readme";
+      description = "Code generation for TensorFlow operations";
+      license = stdenv.lib.licenses.asl20;
+    }) { };
+  tensorflow-ops = super.callPackage ({ mkDerivation, base, bytestring
+    , containers, criterion, data-default, deepseq, fgl, HUnit, lens-family, mtl
+    , proto-lens, QuickCheck, random, stdenv, temporary, tensorflow
+    , tensorflow-core-ops, tensorflow-proto, tensorflow-test, test-framework
+    , test-framework-hunit, test-framework-quickcheck2, text, transformers
+    , vector }:
+    mkDerivation {
+      pname = "tensorflow-ops";
+      version = "0.2.0.0";
+      src = tensorflow-haskell-src;
+      postUnpack =
+        "sourceRoot+=/tensorflow-ops; echo source root reset to $sourceRoot";
+      libraryHaskellDepends = [
+        base
+        bytestring
+        containers
+        data-default
+        fgl
+        lens-family
+        mtl
+        proto-lens
+        tensorflow
+        tensorflow-core-ops
+        tensorflow-proto
+        text
+      ];
+      testHaskellDepends = [
+        base
+        bytestring
+        data-default
+        HUnit
+        lens-family
+        proto-lens
+        QuickCheck
+        random
+        temporary
+        tensorflow
+        tensorflow-core-ops
+        tensorflow-proto
+        tensorflow-test
+        test-framework
+        test-framework-hunit
+        test-framework-quickcheck2
+        transformers
+        vector
+      ];
+      benchmarkHaskellDepends =
+        [ base criterion deepseq tensorflow transformers vector ];
+      homepage = "https://github.com/tensorflow/haskell#readme";
+      description = "Friendly layer around TensorFlow bindings";
+      license = stdenv.lib.licenses.asl20;
+    }) { };
+  tensorflow-proto = super.callPackage ({ mkDerivation, base, Cabal, proto-lens
+    , proto-lens-protobuf-types, proto-lens-runtime, proto-lens-setup, protobuf
+    , stdenv }:
+    mkDerivation {
+      pname = "tensorflow-proto";
+      version = "0.2.0.0";
+      src = tensorflow-haskell-src;
+      postUnpack =
+        "sourceRoot+=/tensorflow-proto; echo source root reset to $sourceRoot";
+      setupHaskellDepends = [ base Cabal proto-lens-setup ];
+      libraryHaskellDepends =
+        [ base proto-lens proto-lens-protobuf-types proto-lens-runtime ];
+      libraryToolDepends = [ protobuf ];
+      homepage = "https://github.com/tensorflow/haskell#readme";
+      description = "TensorFlow protocol buffers";
+      license = stdenv.lib.licenses.asl20;
+    }) { };
+  tensorflow-records = super.callPackage ({ mkDerivation, base, bytestring
+    , cereal, snappy-framing, stdenv, test-framework, test-framework-quickcheck2
+    }:
+    mkDerivation {
+      pname = "tensorflow-records";
+      version = "0.1.0.0";
+      src = tensorflow-haskell-src;
+      postUnpack =
+        "sourceRoot+=/tensorflow-records; echo source root reset to $sourceRoot";
+      libraryHaskellDepends = [ base bytestring cereal snappy-framing ];
+      testHaskellDepends =
+        [ base bytestring cereal test-framework test-framework-quickcheck2 ];
+      homepage = "https://github.com/tensorflow/haskell#readme";
+      description =
+        ''Encoder and decoder for the TensorFlow "TFRecords" format'';
+      license = stdenv.lib.licenses.asl20;
+    }) { };
+  tensorflow-records-conduit = super.callPackage ({ mkDerivation, base
+    , bytestring, cereal-conduit, conduit, conduit-extra, exceptions, resourcet
+    , stdenv, tensorflow-records }:
+    mkDerivation {
+      pname = "tensorflow-records-conduit";
+      version = "0.1.0.0";
+      src = tensorflow-haskell-src;
+      postUnpack =
+        "sourceRoot+=/tensorflow-records-conduit; echo source root reset to $sourceRoot";
+      libraryHaskellDepends = [
+        base
+        bytestring
+        cereal-conduit
+        conduit
+        conduit-extra
+        exceptions
+        resourcet
+        tensorflow-records
+      ];
+      homepage = "https://github.com/tensorflow/haskell#readme";
+      description = "Conduit wrappers for TensorFlow.Records.";
+      license = stdenv.lib.licenses.asl20;
+    }) { };
+  tensorflow-test = super.callPackage
+    ({ mkDerivation, base, HUnit, stdenv, vector }:
+      mkDerivation {
+        pname = "tensorflow-test";
+        version = "0.1.0.0";
+        src = tensorflow-haskell-src;
+        postUnpack =
+          "sourceRoot+=/tensorflow-test; echo source root reset to $sourceRoot";
+        libraryHaskellDepends = [ base HUnit vector ];
+        homepage = "https://github.com/tensorflow/haskell#readme";
+        description = "Some common functions for test suites";
+        license = stdenv.lib.licenses.asl20;
+      }) { };
+}
+
