From: "Michael Fellinger" <michael.fellinger@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] crystal: use latest llvm
Date: Fri, 17 Apr 2020 08:17:53 +0000
Message-ID: <85432.patch.e31ee687db2b@nixpkgs.nixlore.dev>
In-Reply-To: <85432@nixpkgs.nixlore.dev>
References: <85432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85432/commits/e31ee687db2b358f85f66150a9813a72dc6c42ff
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d85fd391d1f8..d826dbf1d275 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7953,8 +7953,8 @@ in
   cryptol = haskell.lib.justStaticExecutables haskellPackages.cryptol;
 
   inherit (callPackages ../development/compilers/crystal {
-    stdenv = if stdenv.cc.isClang then llvmPackages_6.stdenv else stdenv;
-    inherit (llvmPackages_6) clang llvm;
+    stdenv = if stdenv.cc.isClang then llvmPackages.stdenv else stdenv;
+    inherit (llvmPackages) clang llvm;
   })
     crystal_0_31
     crystal_0_32
