From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages.bintools: Fix metadata
Date: Sun, 20 Dec 2026 16:23:49 +0000
Message-ID: <605112.patch.814176742702@nixpkgs.nixlore.dev>
In-Reply-To: <605112@nixpkgs.nixlore.dev>
References: <605112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605112/commits/8141767427024c876549e96d634607dcc3d57844
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: whispers <vcs@whispers.systems>
---
 pkgs/development/compilers/llvm/common/bintools.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/bintools.nix b/pkgs/development/compilers/llvm/common/bintools.nix
index a9bf5e2c3af6..0f1310aa3747 100644
--- a/pkgs/development/compilers/llvm/common/bintools.nix
+++ b/pkgs/development/compilers/llvm/common/bintools.nix
@@ -3,6 +3,7 @@
   runCommand,
   stdenv,
   llvm,
+  llvm_meta,
   lld,
   version,
   release_version,
@@ -25,8 +26,9 @@ runCommand "${pname}-${version}"
       inherit llvm lld;
     };
     __structuredAttrs = true;
-    meta = {
-      inherit (llvm.meta) teams;
+    meta = llvm_meta // {
+      description = "LLVM binary utilities for manipulating object files and archives";
+      homepage = "https://llvm.org/docs/CommandGuide/";
     };
   }
   ''
