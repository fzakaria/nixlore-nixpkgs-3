From: "bsmt" <bsmt@krax.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] fix a silly error in clang
Date: Sun, 24 Apr 2016 22:52:50 +0000
Message-ID: <14962.patch.685477c8bb59@nixpkgs.nixlore.dev>
In-Reply-To: <14962@nixpkgs.nixlore.dev>
References: <14962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14962/commits/685477c8bb5908c91fd64a34d1656f025c725be4
X-GitHub-Login: bsmt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/3.8/clang/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/3.8/clang/default.nix b/pkgs/development/compilers/llvm/3.8/clang/default.nix
index acf1328a6639..2b296798ad7a 100644
--- a/pkgs/development/compilers/llvm/3.8/clang/default.nix
+++ b/pkgs/development/compilers/llvm/3.8/clang/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetch, cmake, libxml2, libedit, llvm, version, clang-tools-extra_src }:
+{ stdenv, fetch, cmake, libxml2, libedit, python, llvm, version, clang-tools-extra_src }:
 
 let
   gcc = if stdenv.cc.isGNU then stdenv.cc.cc else stdenv.cc.cc.gcc;
