From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: move .dll.a* outputs to $lib
Date: Mon, 23 Mar 2020 04:47:58 +0000
Message-ID: <83181.patch.c304c1e7d0f5@nixpkgs.nixlore.dev>
In-Reply-To: <83181@nixpkgs.nixlore.dev>
References: <83181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83181/commits/c304c1e7d0f5bc673c8e7626bfe09270caf5f733
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are expected to be here for Windows compilation. The change in
e1831ebea3bcb415800a74fe458f802e63549e1c didn’t move these
correctly (while still patching the search paths).

https://hydra.nixos.org/build/114202790
---
 pkgs/development/compilers/gcc/builder.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
index b153687980a0..112439ba4d36 100644
--- a/pkgs/development/compilers/gcc/builder.sh
+++ b/pkgs/development/compilers/gcc/builder.sh
@@ -216,6 +216,7 @@ postInstall() {
     moveToOutput "${targetConfig+$targetConfig/}lib/lib*.so*" "$lib"
     moveToOutput "${targetConfig+$targetConfig/}lib/lib*.la"  "$lib"
     moveToOutput "${targetConfig+$targetConfig/}lib/lib*.dylib" "$lib"
+    moveToOutput "${targetConfig+$targetConfig/}lib/lib*.dll.a" "$lib"
     moveToOutput "share/gcc-*/python" "$lib"
 
     for i in "$lib/${targetConfig}"/lib/*.{la,py}; do
