From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libarchive: clean up packaging
Date: Tue, 22 Dec 2026 06:02:09 +0000
Message-ID: <605866.patch.baeac98f1402@nixpkgs.nixlore.dev>
In-Reply-To: <605866@nixpkgs.nixlore.dev>
References: <605866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605866/commits/baeac98f14026a92e9431131fbd1f18b92375284
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep the test locale in nativeCheckInputs and drop duplicate acl and
attr inputs. Both are already in propagatedBuildInputs.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/libarchive/package.nix | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index 7e2ef8f4f2ab..dbcbc9e11440 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -26,11 +26,12 @@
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
   version = "3.8.10";
@@ -38,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libarchive";
     repo = "libarchive";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-B2leEyMwSy7YSEMKSTsgfeBbKo4kOQPU0ME0XWuZMik=";
   };
 
@@ -59,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-KM4/R15uwNT7A0qhwrxfpMzYulxLFkuicVnvN7EnFbs=";
     })
 
-    # Fixes build on NetBSD. Unclear why it is on master, but not released.
+    # Avoid conflicts with the endian functions on NetBSD.
     # https://github.com/libarchive/libarchive/pull/3173
     (fetchpatch {
       url = "https://github.com/libarchive/libarchive/commit/ca1e27dd6a194b0d9524cc6842cc120cf1ebd26d.patch";
@@ -105,12 +106,11 @@ stdenv.mkDerivation (finalAttrs: {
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
 
@@ -122,10 +122,6 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     zstd
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    acl
-    attr
-  ]
   ++ lib.optional xarSupport libxml2;
 
   # Without this, pkg-config-based dependencies are unhappy
@@ -134,6 +130,8 @@ stdenv.mkDerivation (finalAttrs: {
     acl
   ];
 
+  nativeCheckInputs = [ glibcLocalesUtf8 ];
+
   strictDeps = true;
 
   hardeningDisable = [
@@ -171,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
-    homepage = "http://libarchive.org";
+    homepage = "https://libarchive.org/";
     description = "Multi-format archive and compression library";
     longDescription = ''
       The libarchive project develops a portable, efficient C library that can
@@ -190,9 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     inherit cmake nix samba;
-    pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
-    };
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   # bsdtar is detected as "cannot" because its exec is internal to
