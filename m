From: "robberer" <robberer@freakmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] delete duplicate file while using multiple outputs.
Date: Thu, 01 May 2014 15:03:29 +0000
Message-ID: <2466.patch.264581d01d3e@nixpkgs.nixlore.dev>
In-Reply-To: <2466@nixpkgs.nixlore.dev>
References: <2466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2466/commits/264581d01d3e442c61bf904c63cc42fb84923dbb
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ff0e1d83cd41e7dd571f80b4f31ac2b1e9a5a8a)
---
 pkgs/development/compilers/cudatoolkit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/cudatoolkit/default.nix b/pkgs/development/compilers/cudatoolkit/default.nix
index af93cb13d37a..99f0828012fa 100644
--- a/pkgs/development/compilers/cudatoolkit/default.nix
+++ b/pkgs/development/compilers/cudatoolkit/default.nix
@@ -49,6 +49,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir $out $sdk
     perl ./install-linux.pl --prefix="$out"
+    rm $out/tools/CUDA_Occupancy_Calculator.xls
     perl ./install-sdk-linux.pl --prefix="$sdk" --cudaprefix="$out"
   '';
 
