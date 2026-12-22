From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libarchive: clean up packaging
Date: Tue, 22 Dec 2026 06:02:09 +0000
Message-ID: <605866.patch.c38d4a9c465f@nixpkgs.nixlore.dev>
In-Reply-To: <605866@nixpkgs.nixlore.dev>
References: <605866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605866/commits/c38d4a9c465f71dca1e9805653477372692e4aa2
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep the test locale in nativeCheckInputs and drop duplicate acl and
attr inputs. Both are already in propagatedBuildInputs.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/libarchive/package.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index d15d1f944852..b31b04d8792e 100644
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
 
@@ -98,12 +99,11 @@ stdenv.mkDerivation (finalAttrs: {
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
 
@@ -115,10 +115,6 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     zstd
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    acl
-    attr
-  ]
   ++ lib.optional xarSupport libxml2;
 
   # Without this, pkg-config-based dependencies are unhappy
@@ -127,6 +123,8 @@ stdenv.mkDerivation (finalAttrs: {
     acl
   ];
 
+  nativeCheckInputs = [ glibcLocalesUtf8 ];
+
   strictDeps = true;
 
   hardeningDisable = [
@@ -164,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
-    homepage = "http://libarchive.org";
+    homepage = "https://libarchive.org/";
     description = "Multi-format archive and compression library";
     longDescription = ''
       The libarchive project develops a portable, efficient C library that can
@@ -183,9 +181,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     inherit cmake nix samba;
-    pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
-    };
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   # bsdtar is detected as "cannot" because its exec is internal to
