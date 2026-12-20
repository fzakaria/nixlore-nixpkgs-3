From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages.bintools: Fix metadata
Date: Sun, 20 Dec 2026 16:23:49 +0000
Message-ID: <605112.patch.2a5e5151f016@nixpkgs.nixlore.dev>
In-Reply-To: <605112@nixpkgs.nixlore.dev>
References: <605112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605112/commits/2a5e5151f01650c2284acb89ce7f61e2a98fd715
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/bintools.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/bintools.nix b/pkgs/development/compilers/llvm/common/bintools.nix
index a9bf5e2c3af6..53ca19d7b833 100644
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
@@ -25,9 +26,7 @@ runCommand "${pname}-${version}"
       inherit llvm lld;
     };
     __structuredAttrs = true;
-    meta = {
-      inherit (llvm.meta) teams;
-    };
+    meta = llvm_meta;
   }
   ''
     mkdir -p $out/bin
