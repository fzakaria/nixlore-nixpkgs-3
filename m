From: "Jean-Philippe Bernardy" <jeanphilippe.bernardy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudatoolkit: move libcu[...] to lib output
Date: Fri, 29 Sep 2017 14:23:01 +0000
Message-ID: <29925.patch.a09b1074fb6d@nixpkgs.nixlore.dev>
In-Reply-To: <29925@nixpkgs.nixlore.dev>
References: <29925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29925/commits/a09b1074fb6d32cf9964119e4fc26caf78257c96
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

where [...] is blas, fft*, rand and solver.

This fixes #29798.  Namely it makes the above libs visible to
tensorflow (and presumably other cudatoolkit.lib users)
---
 pkgs/development/compilers/cudatoolkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/cudatoolkit/default.nix b/pkgs/development/compilers/cudatoolkit/default.nix
index f6e52a59fe59..3ce36eee3cb1 100644
--- a/pkgs/development/compilers/cudatoolkit/default.nix
+++ b/pkgs/development/compilers/cudatoolkit/default.nix
@@ -51,7 +51,7 @@ let
             patchelf \
               --set-interpreter "''$(cat $NIX_CC/nix-support/dynamic-linker)" $i
           fi
-          if [[ $i =~ libcudart ]]; then
+          if [[ $i =~ libcublas ]] || [[ $i =~ libcudart ]] || [[ $i =~ libcufft.* ]] || [[ $i =~ libcurand ]] || [[ $i =~ libcusolver ]] ; then
             rpath2=
           else
             rpath2=$rpath:$lib/lib:$out/jre/lib/amd64/jli:$out/lib:$out/lib64:$out/nvvm/lib:$out/nvvm/lib64
@@ -87,7 +87,7 @@ let
         # Move some libraries to the lib output so that programs that
         # depend on them don't pull in this entire monstrosity.
         mkdir -p $lib/lib
-        mv -v $out/lib64/libcudart* $lib/lib/
+        mv -v $out/lib64/libcublas* $out/lib64/libcudart* $out/lib64/libcufft* $out/lib64/libcurand* $out/lib64/libcusolver* $lib/lib/
 
         # Remove OpenCL libraries as they are provided by ocl-icd and driver.
         rm -f $out/lib64/libOpenCL*
