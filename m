From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/53] llvmPackages.bintools: Fix metadata
Date: Thu, 19 Nov 2026 16:44:57 +0000
Message-ID: <590520.patch.f758ceec2920@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/f758ceec29207c2037e8bfe932c10ee1e1870747
X-GitHub-Login: hatch01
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
