From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] haskellPackages.unordered-containers: 0.2.21 -> 0.2.21.1
Date: Thu, 24 Dec 2026 09:41:30 +0000
Message-ID: <606832.patch.a17434fdb080@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/a17434fdb08073eb7b734cf85c70584582a0d70b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094130.IBYoPTjSCbyM55Okb9L7AgE5qneWl8iDZxls4b0q4Sk@z>

https://haskell.github.io/security-advisories/advisory/HSEC-2026-0018.html
---
 .../unordered-containers.nix                  | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/replacements-by-name/unordered-containers.nix

diff --git a/pkgs/development/haskell-modules/replacements-by-name/unordered-containers.nix b/pkgs/development/haskell-modules/replacements-by-name/unordered-containers.nix
new file mode 100644
index 000000000000..8d710e99d0b3
--- /dev/null
+++ b/pkgs/development/haskell-modules/replacements-by-name/unordered-containers.nix
@@ -0,0 +1,57 @@
+{
+  mkDerivation,
+  base,
+  bytestring,
+  ChasingBottoms,
+  containers,
+  deepseq,
+  hashable,
+  hashmap,
+  HUnit,
+  lib,
+  nothunks,
+  QuickCheck,
+  random,
+  tasty,
+  tasty-bench,
+  tasty-hunit,
+  tasty-quickcheck,
+  template-haskell,
+}:
+mkDerivation {
+  pname = "unordered-containers";
+  version = "0.2.21.1";
+  sha256 = "e8ac23020ac14c7f87e8f6f104fe3969c22d4c18e41f5f6270c850b9c03a279a";
+  libraryHaskellDepends = [
+    base
+    deepseq
+    hashable
+    template-haskell
+  ];
+  testHaskellDepends = [
+    base
+    ChasingBottoms
+    containers
+    hashable
+    HUnit
+    nothunks
+    QuickCheck
+    random
+    tasty
+    tasty-hunit
+    tasty-quickcheck
+  ];
+  benchmarkHaskellDepends = [
+    base
+    bytestring
+    containers
+    deepseq
+    hashable
+    hashmap
+    random
+    tasty-bench
+  ];
+  homepage = "https://github.com/haskell-unordered-containers/unordered-containers";
+  description = "Efficient hashing-based container types";
+  license = lib.licenses.bsd3;
+}
