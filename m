From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/70] darwin-bootstrap: copy libLLVM dylib
Date: Sun, 03 Mar 2019 01:49:00 +0000
Message-ID: <56744.patch.f1461d8c3d62@nixpkgs.nixlore.dev>
In-Reply-To: <56744@nixpkgs.nixlore.dev>
References: <56744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56744/commits/f1461d8c3d627f3ac05d223d95b4961b3689fd52
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for the bootstrap tools to work:

https://hydra.nixos.org/build/92534667
---
 pkgs/stdenv/darwin/make-bootstrap-tools.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
index a9e494346eaa..cfa8aac0578e 100644
--- a/pkgs/stdenv/darwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
@@ -86,6 +86,8 @@ in rec {
 
       cp -d ${llvmPackages.libcxx}/lib/libc++*.dylib $out/lib
       cp -d ${llvmPackages.libcxxabi}/lib/libc++abi*.dylib $out/lib
+      cp -d ${llvmPackages.llvm.lib}/lib/libLLVM.dylib $out/lib
+      cp -d ${libffi}/lib/libffi*.dylib $out/lib
 
       mkdir $out/include
       cp -rd ${llvmPackages.libcxx}/include/c++     $out/include
