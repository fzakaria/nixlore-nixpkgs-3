From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/68] haskell-optparse-applicative: make 0.7.0.2 available
Date: Thu, 25 Dec 2014 03:05:32 +0000
Message-ID: <5463.patch.edcfe3cab6a9@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/edcfe3cab6a9cc9ea197a9380a74b0b2b57e623e
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell/optparse-applicative/0.7.0.2.nix  | 22 +++++++++++++++++++
 .../haskell/optparse-applicative/0.9.0.nix    | 22 +++++++++++++++++++
 .../haskell/optparse-applicative/default.nix  | 22 -------------------
 pkgs/top-level/haskell-packages.nix           |  4 +++-
 4 files changed, 47 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/development/libraries/haskell/optparse-applicative/0.7.0.2.nix
 create mode 100644 pkgs/development/libraries/haskell/optparse-applicative/0.9.0.nix
 delete mode 100644 pkgs/development/libraries/haskell/optparse-applicative/default.nix

diff --git a/pkgs/development/libraries/haskell/optparse-applicative/0.7.0.2.nix b/pkgs/development/libraries/haskell/optparse-applicative/0.7.0.2.nix
new file mode 100644
index 000000000000..ae211346c90d
--- /dev/null
+++ b/pkgs/development/libraries/haskell/optparse-applicative/0.7.0.2.nix
@@ -0,0 +1,22 @@
+{ cabal, ansiWlPprint, HUnit, QuickCheck, testFramework
+, testFrameworkHunit, testFrameworkQuickcheck2
+, testFrameworkThPrime, transformers, transformersCompat
+}:
+
+cabal.mkDerivation (self: {
+  pname = "optparse-applicative";
+  version = "0.7.0.2";
+  sha256 = "1pq620236x8fch9nkq4g4vganbzksnwj8z1bb80c2mwvf6sbg5ci";
+  buildDepends = [ ansiWlPprint transformers transformersCompat ];
+  testDepends = [
+    HUnit QuickCheck testFramework testFrameworkHunit
+    testFrameworkQuickcheck2 testFrameworkThPrime
+  ];
+  jailbreak = true;
+  meta = {
+    homepage = "https://github.com/pcapriotti/optparse-applicative";
+    description = "Utilities and combinators for parsing command line options";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/development/libraries/haskell/optparse-applicative/0.9.0.nix b/pkgs/development/libraries/haskell/optparse-applicative/0.9.0.nix
new file mode 100644
index 000000000000..bad23a102ee2
--- /dev/null
+++ b/pkgs/development/libraries/haskell/optparse-applicative/0.9.0.nix
@@ -0,0 +1,22 @@
+{ cabal, ansiWlPprint, HUnit, QuickCheck, testFramework
+, testFrameworkHunit, testFrameworkQuickcheck2
+, testFrameworkThPrime, transformers, transformersCompat
+}:
+
+cabal.mkDerivation (self: {
+  pname = "optparse-applicative";
+  version = "0.9.0";
+  sha256 = "1nmwrg74wz8k3zwgw5aaf7padkawi0dlrclq6nsr17xz5yx524ay";
+  buildDepends = [ ansiWlPprint transformers transformersCompat ];
+  testDepends = [
+    HUnit QuickCheck testFramework testFrameworkHunit
+    testFrameworkQuickcheck2 testFrameworkThPrime
+  ];
+  jailbreak = true;
+  meta = {
+    homepage = "https://github.com/pcapriotti/optparse-applicative";
+    description = "Utilities and combinators for parsing command line options";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/development/libraries/haskell/optparse-applicative/default.nix b/pkgs/development/libraries/haskell/optparse-applicative/default.nix
deleted file mode 100644
index bad23a102ee2..000000000000
--- a/pkgs/development/libraries/haskell/optparse-applicative/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ cabal, ansiWlPprint, HUnit, QuickCheck, testFramework
-, testFrameworkHunit, testFrameworkQuickcheck2
-, testFrameworkThPrime, transformers, transformersCompat
-}:
-
-cabal.mkDerivation (self: {
-  pname = "optparse-applicative";
-  version = "0.9.0";
-  sha256 = "1nmwrg74wz8k3zwgw5aaf7padkawi0dlrclq6nsr17xz5yx524ay";
-  buildDepends = [ ansiWlPprint transformers transformersCompat ];
-  testDepends = [
-    HUnit QuickCheck testFramework testFrameworkHunit
-    testFrameworkQuickcheck2 testFrameworkThPrime
-  ];
-  jailbreak = true;
-  meta = {
-    homepage = "https://github.com/pcapriotti/optparse-applicative";
-    description = "Utilities and combinators for parsing command line options";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 6c091fac5814..3fdbb2734ae1 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1644,7 +1644,9 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   options = callPackage ../development/libraries/haskell/options {};
 
-  optparseApplicative = callPackage ../development/libraries/haskell/optparse-applicative {};
+  optparseApplicative_0_7_0_2 = callPackage ../development/libraries/haskell/optparse-applicative/0.7.0.2.nix {};
+  optparseApplicative_0_9_0 = callPackage ../development/libraries/haskell/optparse-applicative/0.9.0.nix {};
+  optparseApplicative = self.optparseApplicative_0_9_0;
 
   pathPieces = callPackage ../development/libraries/haskell/path-pieces {};
 
