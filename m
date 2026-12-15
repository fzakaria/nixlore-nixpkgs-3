From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gfs2-utils: fix missing __u128 on aarch64-linux
Date: Tue, 15 Dec 2026 17:12:07 +0000
Message-ID: <602860.patch.b2b19f295ca3@nixpkgs.nixlore.dev>
In-Reply-To: <602860@nixpkgs.nixlore.dev>
References: <602860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602860/commits/b2b19f295ca3cfff9c1b0d937f4c194ce46a8522
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-aarch64-linux-missing-u128.patch      | 71 +++++++++++++++++++
 pkgs/by-name/gf/gfs2-utils/package.nix        |  4 ++
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/gf/gfs2-utils/fix-aarch64-linux-missing-u128.patch

diff --git a/pkgs/by-name/gf/gfs2-utils/fix-aarch64-linux-missing-u128.patch b/pkgs/by-name/gf/gfs2-utils/fix-aarch64-linux-missing-u128.patch
new file mode 100644
index 000000000000..49dff4d5199d
--- /dev/null
+++ b/pkgs/by-name/gf/gfs2-utils/fix-aarch64-linux-missing-u128.patch
@@ -0,0 +1,71 @@
+diff --git a/gfs2/include/linux/types.h b/gfs2/include/linux/types.h
+index 46ef54ba..b3123b18 100644
+--- a/gfs2/include/linux/types.h
++++ b/gfs2/include/linux/types.h
+@@ -1,5 +1,5 @@
+-#ifndef LINUX_TYPES_H
+-#define LINUX_TYPES_H
++#ifndef _LINUX_TYPES_H
++#define _LINUX_TYPES_H
+ 
+ #include <asm/types.h>
+ 
+@@ -7,6 +7,20 @@
+ 
+ #include <stdint.h>
+ 
++#ifndef __ASSEMBLY__
++
++#include <linux/posix_types.h>
++
++#ifdef __SIZEOF_INT128__
++typedef __signed__ __int128 __s128 __attribute__((aligned(16)));
++typedef unsigned __int128 __u128 __attribute__((aligned(16)));
++#endif
++
++/*
++ * Below are truly Linux-specific types that should never collide with
++ * any application/library that wants linux/types.h.
++ */
++
+ #ifdef __CHECKER__
+ #define __bitwise__ __attribute__((bitwise))
+ #define __force__ __attribute__((force))
+@@ -17,11 +31,30 @@
+ #define __bitwise __bitwise__
+ #define __force __force__
+ 
+-typedef uint16_t __bitwise __le16;
+-typedef uint16_t __bitwise __be16;
+-typedef uint32_t __bitwise __le32;
+-typedef uint32_t __bitwise __be32;
+-typedef uint64_t __bitwise __le64;
+-typedef uint64_t __bitwise __be64;
++typedef __u16 __bitwise __le16;
++typedef __u16 __bitwise __be16;
++typedef __u32 __bitwise __le32;
++typedef __u32 __bitwise __be32;
++typedef __u64 __bitwise __le64;
++typedef __u64 __bitwise __be64;
+ 
+-#endif /* LINUX_TYPES_H */
++typedef __u16 __bitwise __sum16;
++typedef __u32 __bitwise __wsum;
++
++/*
++ * aligned_u64 should be used in defining kernel<->userspace ABIs to avoid
++ * common 32/64-bit compat problems.
++ * 64-bit values align to 4-byte boundaries on x86_32 (and possibly other
++ * architectures) and to 8-byte boundaries on 64-bit architectures.  The new
++ * aligned_64 type enforces 8-byte alignment so that structs containing
++ * aligned_64 values have the same alignment on 32-bit and 64-bit architectures.
++ * No conversions are necessary between 32-bit user-space and a 64-bit kernel.
++ */
++#define __aligned_u64 __u64 __attribute__((aligned(8)))
++#define __aligned_be64 __be64 __attribute__((aligned(8)))
++#define __aligned_le64 __le64 __attribute__((aligned(8)))
++
++typedef unsigned __bitwise __poll_t;
++
++#endif /*  __ASSEMBLY__ */
++#endif /* _LINUX_TYPES_H */
diff --git a/pkgs/by-name/gf/gfs2-utils/package.nix b/pkgs/by-name/gf/gfs2-utils/package.nix
index 3dd55681ae62..461bcaca4d46 100644
--- a/pkgs/by-name/gf/gfs2-utils/package.nix
+++ b/pkgs/by-name/gf/gfs2-utils/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-sT7rds98fY2oTH6vFB8NwY8n5H022uQdyvJ6ppppdCg=";
   };
 
+  patches = [
+    ./fix-aarch64-linux-missing-u128.patch
+  ];
+
   outputs = [
     "bin"
     "doc"
