From: "Thomas Mader" <thomas.mader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmd: Fix dmd.conf
Date: Fri, 22 Feb 2019 18:19:31 +0000
Message-ID: <56213.patch.d35f008bee3f@nixpkgs.nixlore.dev>
In-Reply-To: <56213@nixpkgs.nixlore.dev>
References: <56213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56213/commits/d35f008bee3f5be5247541aeb1905db6794d34da
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dmd/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
index 6130608062d0..a9f0e3ec0a51 100644
--- a/pkgs/development/compilers/dmd/default.nix
+++ b/pkgs/development/compilers/dmd/default.nix
@@ -14,7 +14,7 @@ let
       name = "dmd.conf";
       text = (lib.generators.toINI {} {
         "Environment" = {
-          DFLAGS = ''-I$@out@/include/d2 -L-L$@out@/lib -fPIC ${stdenv.lib.optionalString (!targetPackages.stdenv.cc.isClang) "-L--export-dynamic"}'';
+          DFLAGS = ''-I@out@/include/dmd -L-L@out@/lib -fPIC ${stdenv.lib.optionalString (!targetPackages.stdenv.cc.isClang) "-L--export-dynamic"}'';
         };
       });
   };
@@ -135,15 +135,15 @@ stdenv.mkDerivation rec {
 
       cd ../druntime
       mkdir $out/include
-      mkdir $out/include/d2
-      cp -r import/* $out/include/d2
+      mkdir $out/include/dmd
+      cp -r import/* $out/include/dmd
 
       cd ../phobos
       mkdir $out/lib
       cp generated/${osname}/release/${bits}/libphobos2.* $out/lib
 
-      cp -r std $out/include/d2
-      cp -r etc $out/include/d2
+      cp -r std $out/include/dmd
+      cp -r etc $out/include/dmd
 
       wrapProgram $out/bin/dmd \
           --prefix PATH ":" "${targetPackages.stdenv.cc}/bin" \
