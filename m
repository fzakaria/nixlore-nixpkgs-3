From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/43] julia03: link shared libraries privately
Date: Thu, 04 Jun 2015 23:05:18 +0000
Message-ID: <8182.patch.5c9750e5bbf5@nixpkgs.nixlore.dev>
In-Reply-To: <8182@nixpkgs.nixlore.dev>
References: <8182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8182/commits/5c9750e5bbf52977d6fb95d9ff07e09f10769b01
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/0.3.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/julia/0.3.nix b/pkgs/development/compilers/julia/0.3.nix
index 62a1f4f98cc5..d5e763003b12 100644
--- a/pkgs/development/compilers/julia/0.3.nix
+++ b/pkgs/development/compilers/julia/0.3.nix
@@ -122,12 +122,12 @@ stdenv.mkDerivation rec {
 
   preBuild = ''
     # Link dynamically loaded shared libraries into output so they are found at runtime.
-    mkdir -p "$out/lib"
-    ln -s "${openblas}/lib/libopenblas.so" "$out/lib/libblas.so"
-    ln -s "${openblas}/lib/libopenblas.so" "$out/lib/liblapack.so"
-    ln -s "${suitesparse}/lib/libsuitesparse.so" "$out/lib/libsuitesparse.so"
+    mkdir -p "$out/lib/julia"
+    ln -s "${openblas}/lib/libopenblas.so" "$out/lib/julia/libblas.so"
+    ln -s "${openblas}/lib/libopenblas.so" "$out/lib/julia/liblapack.so"
+    ln -s "${suitesparse}/lib/libsuitesparse.so" "$out/lib/julia/libsuitesparse.so"
     for i in umfpack cholmod amd camd colamd spqr; do
-      ln -s libsuitesparse.so "$out/lib/lib$i.so";
+      ln -s libsuitesparse.so "$out/lib/julia/lib$i.so";
     done
   '';
 
