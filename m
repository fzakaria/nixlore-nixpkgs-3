From: "Juan Ibiapina" <juanibiapina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] but: fix build with system libs
Date: Wed, 16 Dec 2026 17:01:53 +0000
Message-ID: <603275.patch.d2caccd7b7fc@nixpkgs.nixlore.dev>
In-Reply-To: <603275@nixpkgs.nixlore.dev>
References: <603275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603275/commits/d2caccd7b7fc978175cdac0bf0828e804f285ff7
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #537108, rustPlatform.cargoSetupHook makes -sys crates link against
system libraries instead of their vendored copies. but depends on
aws-lc-sys, libgit2-sys, onig_sys, libsqlite3-sys and libz-sys, so the
build fails in their build scripts, starting with:

> AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.

The hook also sets OPENSSL_NO_VENDOR, so the package no longer sets it.

https://github.com/NixOS/nixpkgs/pull/537108

Assisted-by: pi (Claude Opus 5.5)
---
 pkgs/by-name/bu/but/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/but/package.nix b/pkgs/by-name/bu/but/package.nix
index 860f6639c1ea..f0d8a32e0d87 100644
--- a/pkgs/by-name/bu/but/package.nix
+++ b/pkgs/by-name/bu/but/package.nix
@@ -1,5 +1,10 @@
 {
   lib,
+  aws-lc,
+  libgit2,
+  oniguruma,
+  sqlite,
+  zlib,
   nix-update-script,
   openssl,
   makeWrapper,
@@ -27,8 +32,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeWrapper
   ];
   buildInputs = [
+    aws-lc
+    (libgit2.override { withExperimentalSha256 = true; })
     openssl
     dbus
+    oniguruma
+    sqlite
+    zlib
   ];
 
   nativeCheckInputs = [ git ];
@@ -39,7 +49,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   env = {
-    OPENSSL_NO_VENDOR = true; # tell openssl-sys: use system OpenSSL, never vendor
     VERSION = finalAttrs.version;
   };
 
