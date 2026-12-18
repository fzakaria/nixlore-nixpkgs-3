From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krb5: 1.22.3 -> 1.22.5
Date: Fri, 18 Dec 2026 21:12:22 +0000
Message-ID: <604407.patch.56b9236058cb@nixpkgs.nixlore.dev>
In-Reply-To: <604407@nixpkgs.nixlore.dev>
References: <604407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604407/commits/56b9236058cb4debae0b6986f0f3d9fd24ea1a79
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

announcement v1.22.4: https://mailman.mit.edu/pipermail/kerberos-announce/2026q4/000214.html
announcement v1.22.5: https://mailman.mit.edu/pipermail/kerberos-announce/2026q4/000215.html
diff: https://github.com/krb5/krb5/compare/krb5-1.22.3-final...krb5-1.22.5-final

Fixes: CVE-2026-131917, CVE-2026-131918, CVE-2026-137717,
CVE-2026-138338, CVE-2026-144713, CVE-2026-144714, CVE-2026-144716,
CVE-2026-155441

(cherry picked from commit 46338ad9157c6cd9cee41d9cd1b20847f678304b)
---
 ...pport-to-gssrpc-library-dependencies.patch | 42 -------------------
 pkgs/by-name/kr/krb5/package.nix              | 12 ++----
 2 files changed, 3 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/by-name/kr/krb5/add-libkrb5support-to-gssrpc-library-dependencies.patch

diff --git a/pkgs/by-name/kr/krb5/add-libkrb5support-to-gssrpc-library-dependencies.patch b/pkgs/by-name/kr/krb5/add-libkrb5support-to-gssrpc-library-dependencies.patch
deleted file mode 100644
index ea7282c447ed..000000000000
--- a/pkgs/by-name/kr/krb5/add-libkrb5support-to-gssrpc-library-dependencies.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-From 76d5e90c8a686235b27c6b3934f8295a9c619e5e Mon Sep 17 00:00:00 2001
-From: catalin-h <catalin.horghidan@gmail.com>
-Date: Thu, 12 Nov 2026 18:19:17 +0200
-Subject: [PATCH] Add libkrb5support to gssrpc library dependencies
-
-Commit 8aab893c6eb17125e1518f9926bc3593cf19303c added a libgssrpc
-dependency on libkrb5support for secure_getenv() on some platforms.
-Add it as a library dependency by using $(KRB5_BASE_LIBS) and
-$(KRB5_BASE_DEPLIBS).
-
-[ghudson@mit.edu: used KRB5_BASE variables; adjusted SHLIB_EXPDEPS as
-well as SHLIB_EXPLIBS; rewrote commit message]
-
-ticket: 9288 (new)
-tags: pullup
-target_version: 1.22-next
----
- lib/rpc/Makefile.in | 8 ++------
- 1 file changed, 2 insertions(+), 6 deletions(-)
-
-diff --git a/lib/rpc/Makefile.in b/lib/rpc/Makefile.in
-index 39db2d3ce..01265d939 100644
---- a/lib/rpc/Makefile.in
-+++ b/lib/rpc/Makefile.in
-@@ -10,12 +10,8 @@ SUBDIRS=unit-test
- LIBBASE=gssrpc
- LIBMAJOR=4
- LIBMINOR=2
--SHLIB_EXPDEPS= \
--	$(TOPLIBD)/libgssapi_krb5$(SHLIBEXT) \
--	$(TOPLIBD)/libkrb5$(SHLIBEXT) \
--	$(TOPLIBD)/libk5crypto$(SHLIBEXT) \
--	$(COM_ERR_DEPLIB)
--SHLIB_EXPLIBS=-lgssapi_krb5 -lkrb5 -lk5crypto $(COM_ERR_LIB) $(LIBS)
-+SHLIB_EXPDEPS=$(GSS_DEPLIB) $(KRB5_BASE_DEPLIBS)
-+SHLIB_EXPLIBS=$(GSS_LIBS) $(KRB5_BASE_LIBS)
- RELDIR=rpc
- 
- SRCS = $(srcdir)/auth_none.c \
--- 
-2.56.1
-
diff --git a/pkgs/by-name/kr/krb5/package.nix b/pkgs/by-name/kr/krb5/package.nix
index 1603c7743838..14b515bffc41 100644
--- a/pkgs/by-name/kr/krb5/package.nix
+++ b/pkgs/by-name/kr/krb5/package.nix
@@ -34,22 +34,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "krb5";
-  version = "1.22.3";
+  version = "1.22.5";
 
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://kerberos.org/dist/krb5/${lib.versions.majorMinor finalAttrs.version}/krb5-${finalAttrs.version}.tar.gz";
-    hash = "sha256-/pCvhEGtn6mwZLjlMHfO+3gqlvimgnawMdxUrxeJ/ws=";
+    hash = "sha256-tGqZpeVuqPAn6TFd0KFJ83tyJX1Wxh1BXWKT1DZ09D0=";
   };
 
-  patches = [
-    # krb5 1.22.3 uses `secure_getenv` if available and falls back when it’s not. Unfortunately, this fallback is not
-    # linked everywhere it’s needed in the build. See: https://github.com/krb5/krb5/pull/1564.
-    # vendored: https://github.com/krb5/krb5/commit/76d5e90c8a686235b27c6b3934f8295a9c619e5e
-    ./add-libkrb5support-to-gssrpc-library-dependencies.patch
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+  patches = lib.optionals stdenv.hostPlatform.isFreeBSD [
     (fetchpatch {
       name = "fix-missing-ENODATA.patch";
       url = "https://cgit.freebsd.org/ports/plain/security/krb5-122/files/patch-lib_krad_packet.c?id=0501f716c4aff7880fde56e42d641ef504593b7d";
