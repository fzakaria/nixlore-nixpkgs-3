From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] Update default.nix
Date: Tue, 06 Dec 2016 09:02:42 +0000
Message-ID: <20941.patch.0ae7e79a4969@nixpkgs.nixlore.dev>
In-Reply-To: <20941@nixpkgs.nixlore.dev>
References: <20941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20941/commits/0ae7e79a4969da5365d40a9ef688f705c3436b49
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/3.9/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/3.9/default.nix b/pkgs/development/compilers/llvm/3.9/default.nix
index 1f480fbb0aba..2f0ed20a1fb2 100644
--- a/pkgs/development/compilers/llvm/3.9/default.nix
+++ b/pkgs/development/compilers/llvm/3.9/default.nix
@@ -15,11 +15,11 @@ let
   polly_src = fetch "polly" "0znrikgdaqq4g3b5bl3l4nngx11wah5ibkwp8pcam6q9218d43gg";
   self = {
     llvm = callPackage ./llvm.nix {
-      inherit compiler-rt_src stdenv;
+      inherit compiler-rt_src polly_src stdenv;
     };
 
     clang-unwrapped = callPackage ./clang {
-      inherit clang-tools-extra_src polly_src stdenv;
+      inherit clang-tools-extra_src stdenv;
     };
 
     clang = wrapCC self.clang-unwrapped;
