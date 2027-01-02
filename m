From: =?utf-8?q?Michal_Koutensk=C3=BD?= <michal@koutensky.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "tantivy-go: strip llvm sections to satisfy newer go linker"
Date: Sat, 02 Jan 2027 14:44:07 +0000
Message-ID: <610645.patch.763f27f208e4@nixpkgs.nixlore.dev>
In-Reply-To: <610645@nixpkgs.nixlore.dev>
References: <610645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610645/commits/763f27f208e4b2a3e9d16d2a870b6024741d6038
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6488fda546a99bce00ac02aed9ee91c3e4bb9f75.
---
 pkgs/by-name/ta/tantivy-go/package.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/by-name/ta/tantivy-go/package.nix b/pkgs/by-name/ta/tantivy-go/package.nix
index e9dd83a9ab60..a7c2edc242f5 100644
--- a/pkgs/by-name/ta/tantivy-go/package.nix
+++ b/pkgs/by-name/ta/tantivy-go/package.nix
@@ -4,7 +4,6 @@
   pkg-config,
   rustPlatform,
   zstd,
-  llvmPackages,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -20,10 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/rust";
 
-  nativeBuildInputs = [
-    pkg-config
-    llvmPackages.llvm
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ zstd ];
 
@@ -43,12 +39,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     chmod +w ../bindings.h
   '';
 
-  # Removes LLVM sections rejected by go linker in dependent packages (anytype-heart)
-  # github.com/anyproto/anytype-heart/pkg/lib/localstore/ftsearch: disallowed LTO section ".llvmbc" in #cgo LDFLAGS: /build/source/deps/libs/linux-arm64-musl/libtantivy_go.a
-  postInstall = ''
-    llvm-objcopy --remove-section=.llvmbc --remove-section=.llvmcmd $out/lib/libtantivy_go.a
-  '';
-
   meta = {
     description = "Tantivy go bindings";
     homepage = "https://github.com/anyproto/tantivy-go";
