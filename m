From: "Alexander Inyukhin" <shurick@sectorb.msk.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update haskell tar package
Date: Sat, 06 Oct 2012 07:04:43 +0000
Message-ID: <137.patch.74207ce3d514@nixpkgs.nixlore.dev>
In-Reply-To: <137@nixpkgs.nixlore.dev>
References: <137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137/commits/74207ce3d5141aa1005b276288fe371ccfcc2829
X-GitHub-Login: surr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/haskell/tar/0.4.0.0.nix | 14 --------------
 pkgs/development/tools/haskell/tar/0.4.0.1.nix | 14 ++++++++++++++
 pkgs/top-level/haskell-packages.nix            |  4 ++--
 3 files changed, 16 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/development/tools/haskell/tar/0.4.0.0.nix
 create mode 100644 pkgs/development/tools/haskell/tar/0.4.0.1.nix

diff --git a/pkgs/development/tools/haskell/tar/0.4.0.0.nix b/pkgs/development/tools/haskell/tar/0.4.0.0.nix
deleted file mode 100644
index 7f6b70a52e60..000000000000
--- a/pkgs/development/tools/haskell/tar/0.4.0.0.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ cabal, filepath }:
-
-cabal.mkDerivation (self: {
-  pname = "tar";
-  version = "0.4.0.0";
-  sha256 = "04qijdfyiqb64q58g0bf46qfgaxqjl3kl68x6z31cv36p3hpplx3";
-  buildDepends = [ filepath ];
-  meta = {
-    description = "Reading, writing and manipulating \".tar\" archive files.";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-    maintainers = [ self.stdenv.lib.maintainers.andres ];
-  };
-})
diff --git a/pkgs/development/tools/haskell/tar/0.4.0.1.nix b/pkgs/development/tools/haskell/tar/0.4.0.1.nix
new file mode 100644
index 000000000000..04257960a64c
--- /dev/null
+++ b/pkgs/development/tools/haskell/tar/0.4.0.1.nix
@@ -0,0 +1,14 @@
+{ cabal, filepath, time }:
+
+cabal.mkDerivation (self: {
+  pname = "tar";
+  version = "0.4.0.1";
+  sha256 = "0vbsv7h3zgp30mlgsw156jkv1rqy5zbm98as9haf7x15hd6jf254";
+  buildDepends = [ filepath time ];
+  meta = {
+    description = "Reading, writing and manipulating \".tar\" archive files.";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+    maintainers = [ self.stdenv.lib.maintainers.andres ];
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 16d315056ea5..78637fe2a53a 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1841,8 +1841,8 @@ let result = let callPackage = x : y : modifyPrio (newScope result.final x y);
   };
 
   tar_0_3_2_0 = callPackage ../development/tools/haskell/tar/0.3.2.0.nix {};
-  tar_0_4_0_0 = callPackage ../development/tools/haskell/tar/0.4.0.0.nix {};
-  tar = self.tar_0_4_0_0;
+  tar_0_4_0_1 = callPackage ../development/tools/haskell/tar/0.4.0.1.nix {};
+  tar = self.tar_0_4_0_1;
 
   threadscope = callPackage ../development/tools/haskell/threadscope {};
 
