From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nix: use llvm6 on clang
Date: Tue, 30 Apr 2019 01:36:49 +0000
Message-ID: <60447.patch.c82bb3133cba@nixpkgs.nixlore.dev>
In-Reply-To: <60447@nixpkgs.nixlore.dev>
References: <60447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60447/commits/c82bb3133cba555d9a61ddcca1d58f770e02efaa
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-2.2.2 only works with libcxx 6. We should only set the stdenv to
clang when we are already using clang. Also, nixUnstable does support
libcxx 7.
---
 pkgs/tools/package-management/nix/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index ca1a38c4ab48..6d0e07d60f98 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -3,7 +3,7 @@
 , stateDir ? "/nix/var"
 , confDir ? "/etc"
 , boehmgc
-, llvmPackages_6
+, stdenv, llvmPackages_6
 }:
 
 let
@@ -167,7 +167,7 @@ in rec {
     inherit storeDir stateDir confDir boehmgc;
   };
 
-  nixStable = callPackage common rec {
+  nixStable = callPackage common (rec {
     name = "nix-2.2.2";
     src = fetchurl {
       url = "http://nixos.org/releases/nix/${name}/${name}.tar.xz";
@@ -175,9 +175,9 @@ in rec {
     };
 
     inherit storeDir stateDir confDir boehmgc;
-
+  } // stdenv.lib.optionalAttrs stdenv.cc.isClang {
     stdenv = llvmPackages_6.stdenv;
-  };
+  });
 
   nixUnstable = lib.lowPrio (callPackage common rec {
     name = "nix-2.3${suffix}";
@@ -191,8 +191,6 @@ in rec {
     fromGit = true;
 
     inherit storeDir stateDir confDir boehmgc;
-
-    stdenv = llvmPackages_6.stdenv;
   });
 
 }
