From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] llvm_9: fix utf8 test by using builtin locale C.UTF-8
Date: Thu, 19 Sep 2019 18:44:17 +0000
Message-ID: <69115.patch.74b529b43e74@nixpkgs.nixlore.dev>
In-Reply-To: <69115@nixpkgs.nixlore.dev>
References: <69115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69115/commits/74b529b43e745d8c6166c8cfec940ec1c8d5e442
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/9/llvm.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/llvm/9/llvm.nix b/pkgs/development/compilers/llvm/9/llvm.nix
index 6d80718c8376..5dfe6847b8c2 100644
--- a/pkgs/development/compilers/llvm/9/llvm.nix
+++ b/pkgs/development/compilers/llvm/9/llvm.nix
@@ -77,6 +77,10 @@ in stdenv.mkDerivation (rec {
     rm test/CodeGen/AArch64/wineh4.mir
   '' + ''
     patchShebangs test/BugPoint/compile-custom.ll.py
+
+    # Fix test so that no extra locale files are needed
+    substituteInPlace test/tools/llvm-ar/mri-utf8.test \
+      --replace en_US.UTF-8 C.UTF-8
   '';
 
   # hacky fix: created binaries need to be run before installation
