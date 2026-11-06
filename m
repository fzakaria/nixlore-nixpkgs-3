From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytype-cli: 0.4.0 -> 0.5.4
Date: Fri, 06 Nov 2026 13:36:34 +0000
Message-ID: <584013.patch.7983296cf702@nixpkgs.nixlore.dev>
In-Reply-To: <584013@nixpkgs.nixlore.dev>
References: <584013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584013/commits/7983296cf702e509406002c4968bb33cc9638161
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anytype-cli/package.nix | 20 +++++++++++++++++---
 pkgs/by-name/ta/tantivy-go/package.nix  |  2 ++
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anytype-cli/package.nix b/pkgs/by-name/an/anytype-cli/package.nix
index f1b8e770e8e2..56122e9d46bf 100644
--- a/pkgs/by-name/an/anytype-cli/package.nix
+++ b/pkgs/by-name/an/anytype-cli/package.nix
@@ -6,21 +6,23 @@
   zstd,
   versionCheckHook,
   nix-update-script,
+  stdenv,
+  darwin,
 }:
 buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "anytype-cli";
-  version = "0.4.0";
+  version = "0.5.4";
 
   src = fetchFromGitHub {
     owner = "anyproto";
     repo = "anytype-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RDWCFPvQISjpjLnmwJMvzfDODGQEEJW/Mt2cpDnx1ns=";
+    hash = "sha256-g11EmmXCBZO6/H8pWy5ohP6wyKABz4X6E7wpWkHHe+c=";
   };
 
-  vendorHash = "sha256-nEJ/EwagspWVCr13oTwOSdxdeb0Or+tcwNs2bJV/OjM=";
+  vendorHash = "sha256-V5SDANcmw5d/1NFRE/lGzQI8hpvzFxKxpxfuBQcAQbM=";
   proxyVendor = true;
 
   env.CGO_ENABLED = 1;
@@ -29,6 +31,17 @@ buildGoModule (finalAttrs: {
   buildInputs = [ zstd ];
   env.NIX_LDFLAGS = "-lzstd";
 
+  preCheck = "export ${
+    if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH"
+  }=${lib.makeLibraryPath [ zstd ]}";
+
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [ darwin.file_cmds ];
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace cmd/machine/machine_darwin_test.go core/localstate/acl_darwin_test.go \
+      --replace-fail '"/bin/chmod"' '"${lib.getExe' darwin.file_cmds "chmod"}"'
+  '';
+
   ldflags = [
     "-s"
     "-X github.com/anyproto/anytype-cli/core.Version=v${finalAttrs.version}"
@@ -50,5 +63,6 @@ buildGoModule (finalAttrs: {
       wanderer
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
   };
 })
diff --git a/pkgs/by-name/ta/tantivy-go/package.nix b/pkgs/by-name/ta/tantivy-go/package.nix
index d3111db09393..3f44422db755 100644
--- a/pkgs/by-name/ta/tantivy-go/package.nix
+++ b/pkgs/by-name/ta/tantivy-go/package.nix
@@ -27,6 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ zstd ];
 
+  env.ZSTD_SYS_USE_PKG_CONFIG = true;
+
   cargoLock = {
     lockFile = ./Cargo.lock;
     outputHashes = {
