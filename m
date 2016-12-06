From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] Update default.nix
Date: Tue, 06 Dec 2016 09:02:41 +0000
Message-ID: <20941.patch.59659db50d81@nixpkgs.nixlore.dev>
In-Reply-To: <20941@nixpkgs.nixlore.dev>
References: <20941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20941/commits/59659db50d813adc99a5ddc55c01ba2b0da610d5
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/3.9/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/3.9/default.nix b/pkgs/development/compilers/llvm/3.9/default.nix
index 2c1918b24a43..1f480fbb0aba 100644
--- a/pkgs/development/compilers/llvm/3.9/default.nix
+++ b/pkgs/development/compilers/llvm/3.9/default.nix
@@ -19,7 +19,7 @@ let
     };
 
     clang-unwrapped = callPackage ./clang {
-      inherit clang-tools-extra_src stdenv;
+      inherit clang-tools-extra_src polly_src stdenv;
     };
 
     clang = wrapCC self.clang-unwrapped;
