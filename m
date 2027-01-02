From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/darwin: adapt for zstd being an llvm dependency
Date: Sat, 02 Jan 2027 13:31:00 +0000
Message-ID: <610564.patch.02d74271e9d2@nixpkgs.nixlore.dev>
In-Reply-To: <610564@nixpkgs.nixlore.dev>
References: <610564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610564/commits/02d74271e9d2ddc22092d5bdd09e3fd56cc4bf3d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in b97274d138271f3b63cad706165b8e8b078d3d52, we added support for zstd
compression/decompression to llvm. as we did most of our testing on
linux (only built the first llvm set in stdenv on darwin), we failed to
account for the changes that would need to be made to darwin stdenv
construction to account for zstd being added to the bootstrap. that has
led to the darwin stdenv failing to build thanks to broken requisite
checks, and presumably incomplete bootstrap tools.

accordingly, we fix that here, adding zstd to the `llvmToolsDeps` list,
making it an allow requisite of the final stdenv, and making it
available in the bootstrap tools.
---
 pkgs/stdenv/darwin/default.nix                | 2 ++
 pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index d9e16a1218e2..f87ff705968a 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -267,6 +267,7 @@ let
     inherit (prevStage)
       libedit
       libffi
+      zstd
       ;
   };
 
@@ -1058,6 +1059,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               xz.out
               zlib.dev
               zlib.out
+              zstd.out
             ]
             ++ apple-sdk.propagatedBuildInputs
           )
diff --git a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
index 62d33be678c3..8e279c5e2ffd 100644
--- a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
@@ -37,6 +37,7 @@
   xarMinimal,
   xz,
   zlib,
+  zstd,
 }:
 stdenv.mkDerivation (finalAttrs: {
   name = "stdenv-bootstrap-tools";
@@ -171,6 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
       cp -d ${getLib llvmPackages.llvm}/lib/libLLVM*.dylib $out/lib
       cp -d ${getLib libedit}/lib/libedit*.dylib $out/lib
       cp -d ${getLib libffi}/lib/libffi*.dylib $out/lib
+      cp -d ${getLib zstd}/lib/libzstd*.dylib $out/lib
 
       cp -rd ${getDev llvmPackages.libcxx}/include/c++ $out/include
 
