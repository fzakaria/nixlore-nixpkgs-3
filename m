From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvm_10: disable libpfm on aarch32
Date: Sun, 03 May 2020 06:15:38 +0000
Message-ID: <86631.patch.896e2f4ba738@nixpkgs.nixlore.dev>
In-Reply-To: <86631@nixpkgs.nixlore.dev>
References: <86631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86631/commits/896e2f4ba738fe3cb0492f3ad6e134f2ba25a68a
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a speculative fix since the llvm_10 build runs OOM currently but it
should also be affected.

See parent commit for more info.
---
 pkgs/development/compilers/llvm/10/llvm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/llvm/10/llvm.nix b/pkgs/development/compilers/llvm/10/llvm.nix
index 648c9fdefc34..18c25f51815c 100644
--- a/pkgs/development/compilers/llvm/10/llvm.nix
+++ b/pkgs/development/compilers/llvm/10/llvm.nix
@@ -16,6 +16,7 @@
 , enableSharedLibraries ? true
 , enablePFM ? !(stdenv.isDarwin
   || stdenv.isAarch64 # broken for Ampere eMAG 8180 (c2.large.arm on Packet) #56245
+  || stdenv.isAarch32 # broken for the armv7l builder
 )
 , enablePolly ? true
 }:
