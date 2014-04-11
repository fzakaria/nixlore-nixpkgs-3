From: "vi" <me@vikramverma.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] GCC: option to build ObjC compiler
Date: Fri, 11 Apr 2014 03:18:26 +0000
Message-ID: <2204.patch.5c2952eb5025@nixpkgs.nixlore.dev>
In-Reply-To: <2204@nixpkgs.nixlore.dev>
References: <2204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2204/commits/5c2952eb502507f4e8e952501717659b24f58edd
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/4.8/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/4.8/default.nix b/pkgs/development/compilers/gcc/4.8/default.nix
index aea525933234..12f204bea6db 100644
--- a/pkgs/development/compilers/gcc/4.8/default.nix
+++ b/pkgs/development/compilers/gcc/4.8/default.nix
@@ -4,6 +4,7 @@
 , langAda ? false
 , langVhdl ? false
 , langGo ? false
+, langObjC ? false
 , profiledCompiler ? false
 , staticCompiler ? false
 , enableShared ? true
@@ -346,6 +347,7 @@ stdenv.mkDerivation ({
         ++ optional langAda      "ada"
         ++ optional langVhdl     "vhdl"
         ++ optional langGo       "go"
+        ++ optional langObjC     "objc"
         )
       )
     }
@@ -416,6 +418,7 @@ stdenv.mkDerivation ({
           ++ optional langAda      "ada"
           ++ optional langVhdl     "vhdl"
           ++ optional langGo       "go"
+          ++ optional langObjC     "objc"
           )
         )
       }
@@ -483,7 +486,7 @@ stdenv.mkDerivation ({
     else null;
 
   passthru =
-    { inherit langC langCC langAda langFortran langVhdl langGo enableMultilib version; };
+    { inherit langC langCC langAda langFortran langVhdl langGo langObjC enableMultilib version; };
 
   inherit enableParallelBuilding;
 
