From: "Oleh Stolyar" <oleh.stolyar@smarkets.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm9/clang: fix postInstall
Date: Mon, 06 Jan 2020 19:53:59 +0000
Message-ID: <77127.patch.92a9db6c9b1b@nixpkgs.nixlore.dev>
In-Reply-To: <77127@nixpkgs.nixlore.dev>
References: <77127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77127/commits/92a9db6c9b1b5a47f06efdc12cea1d6143a4e831
X-GitHub-Login: stolyaroleh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #70364 moves `lib/libclang-cpp.*` to `$lib`, but does not update exported
CMake targets, which breaks lldb.
---
 pkgs/development/compilers/llvm/9/clang/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/9/clang/default.nix b/pkgs/development/compilers/llvm/9/clang/default.nix
index 12fa33a7f8c4..1b779b118a7f 100644
--- a/pkgs/development/compilers/llvm/9/clang/default.nix
+++ b/pkgs/development/compilers/llvm/9/clang/default.nix
@@ -73,7 +73,8 @@ let
       moveToOutput "lib/libclang.*" "$lib"
       moveToOutput "lib/libclang-cpp.*" "$lib"
       substituteInPlace $out/lib/cmake/clang/ClangTargets-release.cmake \
-          --replace "\''${_IMPORT_PREFIX}/lib/libclang." "$lib/lib/libclang."
+          --replace "\''${_IMPORT_PREFIX}/lib/libclang." "$lib/lib/libclang." \
+          --replace "\''${_IMPORT_PREFIX}/lib/libclang-cpp." "$lib/lib/libclang-cpp."
 
       mkdir -p $python/bin $python/share/clang/
       mv $out/bin/{git-clang-format,scan-view} $python/bin
