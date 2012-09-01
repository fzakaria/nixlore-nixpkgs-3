From: "Dmitry Malikov" <color404051h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskellPackages.split: add 0.1.4.3
Date: Sat, 01 Sep 2012 23:54:31 +0000
Message-ID: <119.patch.843053d7a7b2@nixpkgs.nixlore.dev>
In-Reply-To: <119@nixpkgs.nixlore.dev>
References: <119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119/commits/843053d7a7b228db7784e4e5bb7778763cdb5397
X-GitHub-Login: dmalikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/haskell/split/0.1.4.3.nix | 13 +++++++++++++
 pkgs/development/libraries/haskell/split/0.2.nix    | 13 +++++++++++++
 .../development/libraries/haskell/split/default.nix | 13 -------------
 pkgs/top-level/haskell-packages.nix                 |  4 +++-
 4 files changed, 29 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/development/libraries/haskell/split/0.1.4.3.nix
 create mode 100644 pkgs/development/libraries/haskell/split/0.2.nix
 delete mode 100644 pkgs/development/libraries/haskell/split/default.nix

diff --git a/pkgs/development/libraries/haskell/split/0.1.4.3.nix b/pkgs/development/libraries/haskell/split/0.1.4.3.nix
new file mode 100644
index 000000000000..ad0df5c2cb02
--- /dev/null
+++ b/pkgs/development/libraries/haskell/split/0.1.4.3.nix
@@ -0,0 +1,13 @@
+{ cabal }:
+
+cabal.mkDerivation (self: {
+  pname = "split";
+  version = "0.1.4.3";
+  sha256 = "1i9vmb0zvmhqj6qcbnsapsk9lhsyzznz336c8s7v4sz20s99hsby";
+  meta = {
+    homepage = "http://code.haskell.org/~byorgey/code/split";
+    description = "Combinator library for splitting lists";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/development/libraries/haskell/split/0.2.nix b/pkgs/development/libraries/haskell/split/0.2.nix
new file mode 100644
index 000000000000..42d33d10a066
--- /dev/null
+++ b/pkgs/development/libraries/haskell/split/0.2.nix
@@ -0,0 +1,13 @@
+{ cabal }:
+
+cabal.mkDerivation (self: {
+  pname = "split";
+  version = "0.2.0.0";
+  sha256 = "1gk0nx6bw5j9gxaa6ki70wqszbllz7c1ccfnwg49fl3qfabg1i7c";
+  meta = {
+    description = "Combinator library for splitting lists";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+    maintainers = [ self.stdenv.lib.maintainers.andres ];
+  };
+})
diff --git a/pkgs/development/libraries/haskell/split/default.nix b/pkgs/development/libraries/haskell/split/default.nix
deleted file mode 100644
index 42d33d10a066..000000000000
--- a/pkgs/development/libraries/haskell/split/default.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ cabal }:
-
-cabal.mkDerivation (self: {
-  pname = "split";
-  version = "0.2.0.0";
-  sha256 = "1gk0nx6bw5j9gxaa6ki70wqszbllz7c1ccfnwg49fl3qfabg1i7c";
-  meta = {
-    description = "Combinator library for splitting lists";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-    maintainers = [ self.stdenv.lib.maintainers.andres ];
-  };
-})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index f90e16abe02d..6df630f62d5f 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1408,7 +1408,9 @@ let result = let callPackage = x : y : modifyPrio (newScope result.final x y);
 
   SMTPClient = callPackage ../development/libraries/haskell/SMTPClient {};
 
-  split = callPackage ../development/libraries/haskell/split {};
+  split_0_1_4_3 = callPackage ../development/libraries/haskell/split/0.1.4.3.nix {};
+  split_0_2 = callPackage ../development/libraries/haskell/split/0.2.nix {};
+  split = self.split_0_2;
 
   stbImage = callPackage ../development/libraries/haskell/stb-image {};
 
