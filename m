From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] Update default.nix
Date: Tue, 06 Dec 2016 09:02:51 +0000
Message-ID: <20941.patch.23f1529d43b9@nixpkgs.nixlore.dev>
In-Reply-To: <20941@nixpkgs.nixlore.dev>
References: <20941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20941/commits/23f1529d43b953297498cee7d2061317b804cb30
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/3.9/clang/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/3.9/clang/default.nix b/pkgs/development/compilers/llvm/3.9/clang/default.nix
index 97c5c070f609..79a4922a5b7e 100644
--- a/pkgs/development/compilers/llvm/3.9/clang/default.nix
+++ b/pkgs/development/compilers/llvm/3.9/clang/default.nix
@@ -18,8 +18,7 @@ let
     cmakeFlags = [
       "-DCMAKE_CXX_FLAGS=-std=c++11"
       "-DWITH_POLLY:Bool=true"
-      "-DLINK_POLLY_INTO_TOOLS:Bool=true"     
-      "-DLLVM_LINK_LLVM_DYLIB:Bool=true"
+      "-DLINK_POLLY_INTO_TOOLS:Bool=true"            "-DLLVM_LINK_LLVM_DYLIB:Bool=true"
     ] ++
 #    (stdenv.lib.optional llvm.enableSharedLibraries "-DLLVM_LINK_LLVM_DYLIB:Bool=true") ++
     # Maybe with compiler-rt this won't be needed?
