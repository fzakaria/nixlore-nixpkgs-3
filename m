From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add haskell-sparse-0.9 and dependencies
Date: Thu, 06 Feb 2014 20:41:27 +0000
Message-ID: <1692.patch.51ab012e103a@nixpkgs.nixlore.dev>
In-Reply-To: <1692@nixpkgs.nixlore.dev>
References: <1692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1692/commits/51ab012e103aabb84f467631994f8148948680d8
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell/hybrid-vectors/default.nix        | 14 ++++++++++
 .../libraries/haskell/sparse/default.nix      | 28 +++++++++++++++++++
 .../haskell/vector-algorithms/0.5.4.2.nix     | 14 ++++++++++
 .../haskell/vector-algorithms/0.6.0.1.nix     | 18 ++++++++++++
 .../haskell/vector-algorithms/default.nix     | 18 ------------
 pkgs/top-level/haskell-packages.nix           | 12 +++++++-
 6 files changed, 85 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/development/libraries/haskell/hybrid-vectors/default.nix
 create mode 100644 pkgs/development/libraries/haskell/sparse/default.nix
 create mode 100644 pkgs/development/libraries/haskell/vector-algorithms/0.5.4.2.nix
 create mode 100644 pkgs/development/libraries/haskell/vector-algorithms/0.6.0.1.nix
 delete mode 100644 pkgs/development/libraries/haskell/vector-algorithms/default.nix

diff --git a/pkgs/development/libraries/haskell/hybrid-vectors/default.nix b/pkgs/development/libraries/haskell/hybrid-vectors/default.nix
new file mode 100644
index 000000000000..56fd36fbe87d
--- /dev/null
+++ b/pkgs/development/libraries/haskell/hybrid-vectors/default.nix
@@ -0,0 +1,14 @@
+{ cabal, deepseq, primitive, vector }:
+
+cabal.mkDerivation (self: {
+  pname = "hybrid-vectors";
+  version = "0.1";
+  sha256 = "0a5ry6xmkr0zjz0kp7qbm7kdz5yr9842gy116902djppmdn5dq05";
+  buildDepends = [ deepseq primitive vector ];
+  meta = {
+    homepage = "http://github.com/ekmett/hybrid-vectors";
+    description = "Hybrid vectors e.g. Mixed Boxed/Unboxed vectors";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/development/libraries/haskell/sparse/default.nix b/pkgs/development/libraries/haskell/sparse/default.nix
new file mode 100644
index 000000000000..e9f4b365865a
--- /dev/null
+++ b/pkgs/development/libraries/haskell/sparse/default.nix
@@ -0,0 +1,28 @@
+{ cabal, contravariant, deepseq, doctest, filepath, hlint
+, hybridVectors, lens_4_0, linear, mtl, primitive, QuickCheck
+, semigroups, simpleReflect, testFramework
+, testFrameworkQuickcheck2, testFrameworkTh, transformers, vector
+, vectorAlgorithms_0_5_4_2
+}:
+
+cabal.mkDerivation (self: {
+  pname = "sparse";
+  version = "0.9";
+  sha256 = "0v0z7kjgmcdx9ajlhr9pc1i3qqghd60s02xnlmj4hcxby8k0r8mc";
+  buildDepends = [
+    contravariant deepseq hybridVectors lens_4_0 primitive transformers
+    vector vectorAlgorithms_0_5_4_2
+  ];
+  testDepends = [
+    deepseq doctest filepath hlint hybridVectors lens_4_0 linear mtl
+    QuickCheck semigroups simpleReflect testFramework
+    testFrameworkQuickcheck2 testFrameworkTh transformers vector
+  ];
+  doCheck = false;
+  meta = {
+    homepage = "http://github.com/ekmett/sparse";
+    description = "A playground of sparse linear algebra primitives using Morton ordering";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/development/libraries/haskell/vector-algorithms/0.5.4.2.nix b/pkgs/development/libraries/haskell/vector-algorithms/0.5.4.2.nix
new file mode 100644
index 000000000000..4b9fb5f3ee9f
--- /dev/null
+++ b/pkgs/development/libraries/haskell/vector-algorithms/0.5.4.2.nix
@@ -0,0 +1,14 @@
+{ cabal, primitive, vector }:
+
+cabal.mkDerivation (self: {
+  pname = "vector-algorithms";
+  version = "0.5.4.2";
+  sha256 = "08pb6mkghf9h5011vxrfdrfq6g26jk4gxmjh9s3hpdiwybf3ab64";
+  buildDepends = [ primitive vector ];
+  meta = {
+    homepage = "http://code.haskell.org/~dolio/";
+    description = "Efficient algorithms for vector arrays";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/development/libraries/haskell/vector-algorithms/0.6.0.1.nix b/pkgs/development/libraries/haskell/vector-algorithms/0.6.0.1.nix
new file mode 100644
index 000000000000..74b098a3a7f1
--- /dev/null
+++ b/pkgs/development/libraries/haskell/vector-algorithms/0.6.0.1.nix
@@ -0,0 +1,18 @@
+{ cabal, mtl, mwcRandom, primitive, QuickCheck, vector }:
+
+cabal.mkDerivation (self: {
+  pname = "vector-algorithms";
+  version = "0.6.0.1";
+  sha256 = "0dkiz0c5dmc3a15zz5pxv4rz4n0bw5irb5a148gccfrg5c80vzc5";
+  isLibrary = true;
+  isExecutable = true;
+  buildDepends = [ mtl mwcRandom primitive vector ];
+  testDepends = [ QuickCheck vector ];
+  meta = {
+    homepage = "http://code.haskell.org/~dolio/";
+    description = "Efficient algorithms for vector arrays";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+    maintainers = [ self.stdenv.lib.maintainers.andres ];
+  };
+})
diff --git a/pkgs/development/libraries/haskell/vector-algorithms/default.nix b/pkgs/development/libraries/haskell/vector-algorithms/default.nix
deleted file mode 100644
index 74b098a3a7f1..000000000000
--- a/pkgs/development/libraries/haskell/vector-algorithms/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ cabal, mtl, mwcRandom, primitive, QuickCheck, vector }:
-
-cabal.mkDerivation (self: {
-  pname = "vector-algorithms";
-  version = "0.6.0.1";
-  sha256 = "0dkiz0c5dmc3a15zz5pxv4rz4n0bw5irb5a148gccfrg5c80vzc5";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [ mtl mwcRandom primitive vector ];
-  testDepends = [ QuickCheck vector ];
-  meta = {
-    homepage = "http://code.haskell.org/~dolio/";
-    description = "Efficient algorithms for vector arrays";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-    maintainers = [ self.stdenv.lib.maintainers.andres ];
-  };
-})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 7b98108dccb9..2df7d23d6b4d 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1449,6 +1449,8 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
 
   hxtUnicode = callPackage ../development/libraries/haskell/hxt-unicode {};
 
+  hybridVectors = callPackage ../development/libraries/haskell/hybrid-vectors {};
+
   iCalendar = callPackage ../development/libraries/haskell/iCalendar {};
 
   idna = callPackage ../development/libraries/haskell/idna {};
@@ -2122,6 +2124,12 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
 
   socks = callPackage ../development/libraries/haskell/socks {};
 
+  sparse = callPackage ../development/libraries/haskell/sparse {
+    testFrameworkQuickcheck2 = self.testFrameworkQuickcheck2.override {
+      QuickCheck = self.QuickCheck_2_5_1_1;
+    };
+  };
+
   srcloc = callPackage ../development/libraries/haskell/srcloc {};
 
   stateref = callPackage ../development/libraries/haskell/stateref {};
@@ -2448,7 +2456,9 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
   vector_0_10_9_1  = callPackage ../development/libraries/haskell/vector/0.10.9.1.nix  {};
   vector = self.vector_0_10_9_1;
 
-  vectorAlgorithms = callPackage ../development/libraries/haskell/vector-algorithms {};
+  vectorAlgorithms_0_6_0_1 = callPackage ../development/libraries/haskell/vector-algorithms/0.6.0.1.nix {};
+  vectorAlgorithms_0_5_4_2 = callPackage ../development/libraries/haskell/vector-algorithms/0.5.4.2.nix {};
+  vectorAlgorithms = self.vectorAlgorithms_0_6_0_1;
 
   vectorBinaryInstances = callPackage ../development/libraries/haskell/vector-binary-instances {};
 
