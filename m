From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm: mark as big-parallel
Date: Mon, 18 Mar 2019 07:48:27 +0000
Message-ID: <57847.patch.edd976dfbebe@nixpkgs.nixlore.dev>
In-Reply-To: <57847@nixpkgs.nixlore.dev>
References: <57847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57847/commits/edd976dfbebe9c88d1f8b38cf3f3550b0dc085d0
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Big parallel jobs get many more (45) aarch64 cores than standard builds.
---
 pkgs/development/compilers/llvm/5/llvm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/llvm/5/llvm.nix b/pkgs/development/compilers/llvm/5/llvm.nix
index 3abba0ed340f..c8a2433cf3db 100644
--- a/pkgs/development/compilers/llvm/5/llvm.nix
+++ b/pkgs/development/compilers/llvm/5/llvm.nix
@@ -137,6 +137,7 @@ in stdenv.mkDerivation (rec {
 
   passthru.src = src;
 
+  requiredSystemFeatures = [ "big-parallel" ];
   meta = {
     description = "Collection of modular and reusable compiler and toolchain technologies";
     homepage    = http://llvm.org/;
