From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia_113: fix aarch64-linux build
Date: Wed, 30 Dec 2026 15:46:29 +0000
Message-ID: <609479.patch.1622451af320@nixpkgs.nixlore.dev>
In-Reply-To: <609479@nixpkgs.nixlore.dev>
References: <609479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609479/commits/1622451af320bb8d56a1b1b2ddd9045e89f8fa07
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the USE_BINARYBUILDER_CSL=0 hunk of JuliaLang/julia#61948
(fixing JuliaLang/julia#61824), which was missed when
JuliaLang/julia#61652 was backported to release-1.13. Copying GCC's
libgcc_s.so linker script (GROUP ( libgcc_s.so.1 -lgcc )) instead of
symlinking libgcc_s.so.1 prevents -L$(build_shlibdir) in deps/llvm.mk
from shadowing it and dropping static libgcc.a (and its AArch64
outline-atomics helpers) when linking libLLVM.so.20.1jl and
libjulia-codegen.so.

Assisted-by: Antigravity (Gemini Neon)
---
 pkgs/development/compilers/julia/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 50aa8333538a..bbaf055c9b9c 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -164,6 +164,20 @@ in
           # On Linux in the Nix sandbox, intermediate build tools like llvm-min-tblgen
           # need build_shlibdir in RPATH to find bundled libz/libzstd during LLVM compilation.
           ./patches/1.13/0001-llvm-zlib-rpath.patch
+          # Copy GCC's libgcc_s.so linker script (GROUP ( libgcc_s.so.1 -lgcc ))
+          # instead of symlinking libgcc_s.so.1, which shadowed the linker script
+          # when deps/llvm.mk passed -L$(build_shlibdir) and broke aarch64-linux
+          # linking with undefined outline-atomics symbols (__aarch64_ldadd*, etc.).
+          # Upstream fix (USE_BINARYBUILDER_CSL=0 hunk; hunk 2 is for BinaryBuilder
+          # and conflicts with JuliaLang/julia#63085 on release-1.13):
+          # https://github.com/JuliaLang/julia/pull/61948
+          # https://github.com/JuliaLang/julia/issues/61824
+          (fetchpatch2 {
+            url = "https://github.com/JuliaLang/julia/commit/cc9d28606f806a0751b81ffb9848e5410b3b36ca.patch?full_index=1";
+            includes = [ "deps/csl.mk" ];
+            hunks = [ 1 ];
+            hash = "sha256-UfoG7cu9zjRoXsPBkQ6kw/C04f8EHswcNQ5HPL1hx2w=";
+          })
         ];
       })
       (
