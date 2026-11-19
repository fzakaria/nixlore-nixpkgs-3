From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openssh: backport seccomp allocator fix
Date: Thu, 19 Nov 2026 19:28:37 +0000
Message-ID: <590565.patch.e8b209bcfa72@nixpkgs.nixlore.dev>
In-Reply-To: <590565@nixpkgs.nixlore.dev>
References: <590565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590565/commits/e8b209bcfa7266995e2009a52426ee8e5b5b2fd6
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/common.nix      |  3 ++
 .../openssh/seccomp-allow-map-noreserve.patch | 34 +++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/networking/openssh/seccomp-allow-map-noreserve.patch

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index a505c7629f66..56e8e05f4d1c 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -80,6 +80,9 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/openssh/openssh-portable/commit/102bee7f3a873b39784c909ba238c90b0b4c395f.patch";
       hash = "sha256-78EBwPsR5NREMGQYvfFLBeW6p4AyrnMs8rEGwdiTt0g=";
     })
+
+    # Allow sshd to work with alternative memory allocators in 10.6p2.
+    ./seccomp-allow-map-noreserve.patch
   ]
   ++ extraPatches;
 
diff --git a/pkgs/tools/networking/openssh/seccomp-allow-map-noreserve.patch b/pkgs/tools/networking/openssh/seccomp-allow-map-noreserve.patch
new file mode 100644
index 000000000000..cc7b0a8dc39e
--- /dev/null
+++ b/pkgs/tools/networking/openssh/seccomp-allow-map-noreserve.patch
@@ -0,0 +1,34 @@
+From a9dca063b0f17cf9b5d2816124ba03601f8bb0d6 Mon Sep 17 00:00:00 2001
+From: Cathal Mullan <contact@cathal.dev>
+Date: Thu, 3 Dec 2026 00:57:26 +0000
+Subject: [PATCH] seccomp sandbox: allow MAP_NORESERVE in mmap(2)
+
+Allocators such as Jemalloc and Scudo pass MAP_NORESERVE to mmap(2),
+which fails with EINVAL during preauth.
+
+Based on a prior patch by <ajordanr@google.com>:
+https://lists.mindrot.org/pipermail/openssh-unix-dev/2023-December/041095.html
+
+Co-authored-by: Jordan R Abrahams-Whitehead <ajordanr@google.com>
+--- a/sandbox-seccomp-filter.c
++++ b/sandbox-seccomp-filter.c
+@@ -191,11 +191,14 @@
+ #endif /* __NR_futex || __NR_futex_time64 */
+ 
+ #if defined(__NR_mmap) || defined(__NR_mmap2)
+-# ifdef MAP_FIXED_NOREPLACE
+-#  define SC_MMAP_FLAGS MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED|MAP_FIXED_NOREPLACE
+-# else
+-#  define SC_MMAP_FLAGS MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED
+-# endif /* MAP_FIXED_NOREPLACE */
++# ifndef MAP_FIXED_NOREPLACE
++#  define MAP_FIXED_NOREPLACE 0
++# endif
++# ifndef MAP_NORESERVE
++#  define MAP_NORESERVE 0
++# endif
++# define SC_MMAP_FLAGS (MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED| \
++	MAP_FIXED_NOREPLACE|MAP_NORESERVE)
+ /* Use this for both __NR_mmap and __NR_mmap2 variants */
+ # define SC_MMAP(_nr) \
+ 	SC_DENY_UNLESS_ARG_MASK(_nr, 3, SC_MMAP_FLAGS, EINVAL), \
