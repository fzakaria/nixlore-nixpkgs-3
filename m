From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] libffiReal: 3.8.1 -> 3.8.3
Date: Thu, 24 Dec 2026 09:41:15 +0000
Message-ID: <606832.patch.b5ddac466c94@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/b5ddac466c9465f2a10da8080b0dfbe8f14ea02f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094115.MAXO1f4XC7rJzUdGoq1xMdUv-wDDBg52rXgfDhYPHJQ@z>

changelog v3.8.2: https://github.com/libffi/libffi/releases/tag/v3.8.2
changelog v3.8.3: https://github.com/libffi/libffi/releases/tag/v3.8.3
diff: https://github.com/libffi/libffi/compare/v3.8.1...v3.8.3

(cherry picked from commit 6e4b6c27aa2cd41b4097d803b91911ee3eb20312)
---
 ...-ignore-return-buffer-for-void-calls.patch | 26 -------------------
 pkgs/by-name/li/libffiReal/package.nix        |  7 ++---
 2 files changed, 2 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/li/libffiReal/loongarch-ignore-return-buffer-for-void-calls.patch

diff --git a/pkgs/by-name/li/libffiReal/loongarch-ignore-return-buffer-for-void-calls.patch b/pkgs/by-name/li/libffiReal/loongarch-ignore-return-buffer-for-void-calls.patch
deleted file mode 100644
index 8e5c35ee4472..000000000000
--- a/pkgs/by-name/li/libffiReal/loongarch-ignore-return-buffer-for-void-calls.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From f9652a3535d0c83159175b472405c5c9ea6fb969 Mon Sep 17 00:00:00 2001
-From: Pluto Yang <yangyj.ee@gmail.com>
-Date: Thu, 19 Nov 2026 21:32:42 +0800
-Subject: [PATCH] loongarch: ignore return buffer for void calls
-
-ffi_type_void has size 1, so a non-NULL rvalue made ffi_call() copy one
-byte of the return register into the caller's buffer.  Skip unmarshalling
-for VOID, as the RISC-V port already does; without this,
-testsuite/libffi.call/return_void.c fails on loongarch64.
----
- src/loongarch/ffi.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/loongarch/ffi.c b/src/loongarch/ffi.c
-index ab0d929f8..d0072765e 100644
---- a/src/loongarch/ffi.c
-+++ b/src/loongarch/ffi.c
-@@ -507,7 +507,7 @@ ffi_call_int (ffi_cif *cif, void (*fn) (void), void *rvalue, void **avalue,
-   ffi_call_asm ((void *) alloc_base, cb.aregs, fn, closure);
- 
-   cb.used_float = cb.used_integer = 0;
--  if (!return_by_ref && rvalue)
-+  if (!return_by_ref && rvalue && cif->rtype->type != FFI_TYPE_VOID)
-     unmarshal (&cb, cif->rtype, 0, rvalue);
- }
- 
diff --git a/pkgs/by-name/li/libffiReal/package.nix b/pkgs/by-name/li/libffiReal/package.nix
index 1c754766c82a..36ec51a2a973 100644
--- a/pkgs/by-name/li/libffiReal/package.nix
+++ b/pkgs/by-name/li/libffiReal/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libffi";
-  version = "3.8.1";
+  version = "3.8.3";
 
   src = fetchurl {
     url =
       with finalAttrs;
       "https://github.com/libffi/libffi/releases/download/v${version}/${pname}-${version}.tar.gz";
-    hash = "sha256-geh5wJTMXsMYbEhRDGOFrGs+hmGS6Lxxo1JFcDdX7kA=";
+    hash = "sha256-7E7O1JYZFlxaGKZrAKClASUOdOsbDntlR8i+q/lamOI=";
   };
 
   # Note: this package is used for bootstrapping fetchurl, and thus
@@ -30,9 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Threading tests need to be linked against pthread
     # See: https://github.com/libffi/libffi/pull/944
     ./freebsd-tsan-pthread.patch
-    # loongarch: ignore return buffer for void calls
-    # See: https://github.com/libffi/libffi/pull/1083
-    ./loongarch-ignore-return-buffer-for-void-calls.patch
   ];
 
   strictDeps = true;
