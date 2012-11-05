From: "Paolo Capriotti" <p.capriotti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] test-framework-th-prime: add version 0.0.5
Date: Mon, 05 Nov 2012 13:54:19 +0000
Message-ID: <180.patch.a4bb7cfc8418@nixpkgs.nixlore.dev>
In-Reply-To: <180@nixpkgs.nixlore.dev>
References: <180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180/commits/a4bb7cfc84185f4a7bb121de43bde86c288464c4
X-GitHub-Login: pcapriotti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell/test-framework-th-prime/default.nix     | 13 +++++++++++++
 pkgs/top-level/haskell-packages.nix                 |  2 ++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/test-framework-th-prime/default.nix

diff --git a/pkgs/development/libraries/haskell/test-framework-th-prime/default.nix b/pkgs/development/libraries/haskell/test-framework-th-prime/default.nix
new file mode 100644
index 000000000000..ebcd608eb6a6
--- /dev/null
+++ b/pkgs/development/libraries/haskell/test-framework-th-prime/default.nix
@@ -0,0 +1,13 @@
+{ cabal, cpphs, haskellSrcExts, testFramework }:
+
+cabal.mkDerivation (self: {
+  pname = "test-framework-th-prime";
+  version = "0.0.5";
+  sha256 = "0lsxnbckh88cq38azml86szdcvx3rhs3is13ib4z0ryfqnv4hhpl";
+  buildDepends = [ cpphs haskellSrcExts testFramework ];
+  meta = {
+    description = "Template Haskell for test framework";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index ee627aaf78b1..4cf0faa91cf3 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1570,6 +1570,8 @@ let result = let callPackage = x : y : modifyPrio (newScope result.final x y);
 
   testFrameworkTh = callPackage ../development/libraries/haskell/test-framework-th {};
 
+  testFrameworkThPrime = callPackage ../development/libraries/haskell/test-framework-th-prime {};
+
   testpack = callPackage ../development/libraries/haskell/testpack {};
 
   texmath = callPackage ../development/libraries/haskell/texmath {};
