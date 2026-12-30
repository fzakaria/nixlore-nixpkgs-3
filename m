From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] openssh_hpn: 10.6p2 -> 10.7p2
Date: Wed, 30 Dec 2026 06:41:58 +0000
Message-ID: <609315.patch.f52077cdf7f5@nixpkgs.nixlore.dev>
In-Reply-To: <609315@nixpkgs.nixlore.dev>
References: <609315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609315/commits/f52077cdf7f5b2553e7e5f0a58c68878d3a45e60
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit 8a7b1a6c4ffc89975c96dbf743a02d8d6c77af9d)
---
 pkgs/by-name/op/openssh/generic.nix           | 15 +-------
 pkgs/by-name/op/openssh/hpn.nix               |  8 ++---
 .../openssh/seccomp-allow-map-noreserve.patch | 34 -------------------
 3 files changed, 5 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/op/openssh/seccomp-allow-map-noreserve.patch

diff --git a/pkgs/by-name/op/openssh/generic.nix b/pkgs/by-name/op/openssh/generic.nix
index be0aa4676dd9..5c4df73f2643 100644
--- a/pkgs/by-name/op/openssh/generic.nix
+++ b/pkgs/by-name/op/openssh/generic.nix
@@ -90,17 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     # cannot be made SUID in Nix.
     ./ssh-keysign-8.5.patch
   ]
-  ++ lib.optionals (lib.versions.majorMinor finalAttrs.version == "10.6") [
-    # Fix the build with --without-openssl (linkOpenssl = false) in 10.6p2.
-    (fetchpatch {
-      name = "openssh-auth-passwd-include-stdlib.patch";
-      url = "https://github.com/openssh/openssh-portable/commit/102bee7f3a873b39784c909ba238c90b0b4c395f.patch";
-      hash = "sha256-78EBwPsR5NREMGQYvfFLBeW6p4AyrnMs8rEGwdiTt0g=";
-    })
-
-    # Allow sshd to work with alternative memory allocators in 10.6p2.
-    ./seccomp-allow-map-noreserve.patch
-  ]
   ++ extraPatches fetchpatch;
 
   postPatch =
@@ -178,9 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
   )
   ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-libutil"
   ++ lib.optional (!linkOpenssl) "--without-openssl"
-  ++ lib.optional withExperimentalLdns (
-    if lib.versionAtLeast finalAttrs.version "10.7" then "--with-experimental-ldns" else "--with-ldns"
-  )
+  ++ lib.optional withExperimentalLdns "--with-experimental-ldns"
   ++ lib.optional stdenv.hostPlatform.isOpenBSD "--with-bsd-auth"
   ++ lib.optional withLinuxMemlock "--with-linux-memlock-onfault"
   ++ lib.optional withAudit "--with-audit=linux"
diff --git a/pkgs/by-name/op/openssh/hpn.nix b/pkgs/by-name/op/openssh/hpn.nix
index be5d7b1b1698..dbb20bf8046b 100644
--- a/pkgs/by-name/op/openssh/hpn.nix
+++ b/pkgs/by-name/op/openssh/hpn.nix
@@ -1,13 +1,13 @@
 import ./generic.nix {
   pname = "openssh-with-hpn";
-  version = "10.6p2";
-  hash = "sha256-muRIcgkM8vBrPPn/FH5/FvMJZxNAdj7S+ZJIOYrinVs=";
+  version = "10.7p2";
+  hash = "sha256-FvkQB64LlzC6+qLV8uzwheA+gV0sQoPDJbS/uyDRJGA=";
   extraDesc = " with high performance networking patches";
 
   extraPatches =
     fetchpatch:
     let
-      urlBase = "https://raw.githubusercontent.com/freebsd/freebsd-ports/b8d0a9401efe21977c43c0f60cf534042a070f56/security/openssh-portable/files";
+      urlBase = "https://raw.githubusercontent.com/freebsd/freebsd-ports/d238b2ef69a0084534ebf3a33c4b96a489e87453/security/openssh-portable/files";
       noBlocklistdHpnGluePatch = "${urlBase}/extra-patch-no-blocklistd-hpn-glue";
       hpnPatch = "${urlBase}/extra-patch-hpn";
     in
@@ -27,7 +27,7 @@ import ./generic.nix {
         url = hpnPatch;
         stripLen = 1;
         excludes = [ "channels.c" ];
-        hash = "sha256-ZUDAELNCm71+/EzOwoGjvy6tt/HuIuum3DwfPL7ALsQ=";
+        hash = "sha256-8MLBG+RzYIDOcM6IL8yR8osYT/6U6szW5APH6DHmaac=";
       })
 
       (fetchpatch {
diff --git a/pkgs/by-name/op/openssh/seccomp-allow-map-noreserve.patch b/pkgs/by-name/op/openssh/seccomp-allow-map-noreserve.patch
deleted file mode 100644
index cc7b0a8dc39e..000000000000
--- a/pkgs/by-name/op/openssh/seccomp-allow-map-noreserve.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From a9dca063b0f17cf9b5d2816124ba03601f8bb0d6 Mon Sep 17 00:00:00 2001
-From: Cathal Mullan <contact@cathal.dev>
-Date: Thu, 3 Dec 2026 00:57:26 +0000
-Subject: [PATCH] seccomp sandbox: allow MAP_NORESERVE in mmap(2)
-
-Allocators such as Jemalloc and Scudo pass MAP_NORESERVE to mmap(2),
-which fails with EINVAL during preauth.
-
-Based on a prior patch by <ajordanr@google.com>:
-https://lists.mindrot.org/pipermail/openssh-unix-dev/2023-December/041095.html
-
-Co-authored-by: Jordan R Abrahams-Whitehead <ajordanr@google.com>
---- a/sandbox-seccomp-filter.c
-+++ b/sandbox-seccomp-filter.c
-@@ -191,11 +191,14 @@
- #endif /* __NR_futex || __NR_futex_time64 */
- 
- #if defined(__NR_mmap) || defined(__NR_mmap2)
--# ifdef MAP_FIXED_NOREPLACE
--#  define SC_MMAP_FLAGS MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED|MAP_FIXED_NOREPLACE
--# else
--#  define SC_MMAP_FLAGS MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED
--# endif /* MAP_FIXED_NOREPLACE */
-+# ifndef MAP_FIXED_NOREPLACE
-+#  define MAP_FIXED_NOREPLACE 0
-+# endif
-+# ifndef MAP_NORESERVE
-+#  define MAP_NORESERVE 0
-+# endif
-+# define SC_MMAP_FLAGS (MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED| \
-+	MAP_FIXED_NOREPLACE|MAP_NORESERVE)
- /* Use this for both __NR_mmap and __NR_mmap2 variants */
- # define SC_MMAP(_nr) \
- 	SC_DENY_UNLESS_ARG_MASK(_nr, 3, SC_MMAP_FLAGS, EINVAL), \
