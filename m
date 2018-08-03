From: "Sophia Donataccio" <srdqty@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] mlton: use stdenv.cc.bintools.dynamicLinker
Date: Fri, 03 Aug 2018 01:59:07 +0000
Message-ID: <44386.patch.0fc9fdf7f2e6@nixpkgs.nixlore.dev>
In-Reply-To: <44386@nixpkgs.nixlore.dev>
References: <44386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44386/commits/0fc9fdf7f2e6bc36224275cebebb4992c7d31ea4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mlton/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/mlton/default.nix b/pkgs/development/compilers/mlton/default.nix
index 0b991e22fa98..63fa3445b44c 100644
--- a/pkgs/development/compilers/mlton/default.nix
+++ b/pkgs/development/compilers/mlton/default.nix
@@ -5,9 +5,7 @@ let
 
   usr_prefix = if stdenv.isDarwin then "usr/local" else "usr";
 
-  dynamic_linker =
-    if stdenv.isx86_64 then "${stdenv.glibc.out}/lib/ld-linux-x86-64.so.2"
-                       else "${stdenv.glibc.out}/lib/ld-linux.so.2";
+  dynamic_linker = stdenv.cc.bintools.dynamicLinker;
 in
 
 stdenv.mkDerivation rec {
