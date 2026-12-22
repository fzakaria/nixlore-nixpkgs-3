From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libarchive: 3.8.10 -> 3.8.12
Date: Tue, 22 Dec 2026 06:02:09 +0000
Message-ID: <605866.patch.6401799e3c81@nixpkgs.nixlore.dev>
In-Reply-To: <605866@nixpkgs.nixlore.dev>
References: <605866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605866/commits/6401799e3c814aa1af7c267aba178a065edb0121
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restore XAR support, add a regression test and enable checks on musl.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/libarchive/package.nix | 52 +++++++++-----------------
 1 file changed, 17 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index d15d1f944852..ecc7922cfc3c 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   acl,
   attr,
   autoreconfHook,
@@ -26,40 +25,23 @@
   samba,
   testers,
 
-  # for passthru.lore
+  # for passthru.binlore
   binlore,
 }:
 
 assert xarSupport -> libxml2 != null;
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "libarchive";
-  version = "3.8.10";
+  version = "3.8.12";
 
   src = fetchFromGitHub {
     owner = "libarchive";
     repo = "libarchive";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-B2leEyMwSy7YSEMKSTsgfeBbKo4kOQPU0ME0XWuZMik=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SzzkC7fmKx+TagDMG/uDrNZFqXONWrN/JrOwqoWqt6I=";
   };
 
-  patches = [
-    # fixes test_create_child_environment test
-    # https://github.com/libarchive/libarchive/issues/3676
-    # https://github.com/libarchive/libarchive/pull/3677
-    (fetchpatch {
-      name = "archive-read-fix-large-child-environment-test.patch";
-      url = "https://github.com/libarchive/libarchive/commit/28d2900e51b6d20f22d3a74eca6ddac5939ef104.patch";
-      hash = "sha256-4vL54mn8iblIMB7i46nSDc/CXl2eyrZ43Tj+QOgC4mk=";
-    })
-
-    # fixes Lix test deadlock and general questionable behavior
-    # https://github.com/libarchive/libarchive/pull/3693
-    (fetchpatch {
-      url = "https://github.com/libarchive/libarchive/commit/032c0ddead2f7acb5be56a0577159e03b3d4dc69.patch";
-      hash = "sha256-KM4/R15uwNT7A0qhwrxfpMzYulxLFkuicVnvN7EnFbs=";
-    })
-  ];
-
   outputs = [
     "out"
     "lib"
@@ -98,12 +80,11 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       substituteInPlace Makefile.am --replace-fail '/bin/pwd' "$(type -P pwd)"
 
-      ${lib.concatStringsSep "\n" (map removeTest skipTestPaths)}
+      ${lib.concatMapStrings removeTest skipTestPaths}
     '';
 
   nativeBuildInputs = [
     autoreconfHook
-    glibcLocalesUtf8 # test_I test requires an UTF-8 locale
     pkg-config
   ];
 
@@ -115,10 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     zstd
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    acl
-    attr
-  ]
   ++ lib.optional xarSupport libxml2;
 
   # Without this, pkg-config-based dependencies are unhappy
@@ -127,6 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
     acl
   ];
 
+  nativeCheckInputs = [ glibcLocalesUtf8 ];
+
   strictDeps = true;
 
   hardeningDisable = [
@@ -145,14 +124,19 @@ stdenv.mkDerivation (finalAttrs: {
     am_cv_func_iconv_works = "yes";
   };
 
-  # https://github.com/libarchive/libarchive/issues/1475
-  doCheck = !stdenv.hostPlatform.isMusl;
+  doCheck = true;
 
   preCheck = ''
     # Need an UTF-8 locale for test_I test.
     export LANG=en_US.UTF-8
   '';
 
+  # Catch builds that silently disable XAR support
+  postCheck = lib.optionalString xarSupport ''
+    ./bsdtar --format xar -cf test.xar COPYING
+    ./bsdtar -xOf test.xar COPYING | cmp COPYING -
+  '';
+
   preFixup = ''
     sed -i $lib/lib/libarchive.la \
       -e 's|-lcrypto|-L${lib.getLib openssl}/lib -lcrypto|' \
@@ -164,7 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
-    homepage = "http://libarchive.org";
+    homepage = "https://libarchive.org/";
     description = "Multi-format archive and compression library";
     longDescription = ''
       The libarchive project develops a portable, efficient C library that can
@@ -183,9 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     inherit cmake nix samba;
-    pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
-    };
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   # bsdtar is detected as "cannot" because its exec is internal to
