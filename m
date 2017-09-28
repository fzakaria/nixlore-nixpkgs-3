From: "Sukant Hajra" <rrudbskr5g@snkmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf5: remove references to gcc
Date: Thu, 28 Sep 2017 07:20:52 +0000
Message-ID: <29892.patch.56a29833791d@nixpkgs.nixlore.dev>
In-Reply-To: <29892@nixpkgs.nixlore.dev>
References: <29892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29892/commits/56a29833791d7b926f0e7599dfa5fac69c816490
X-GitHub-Login: shajra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build provides as text a summary of the build, including the
absolute path of the compiler used for compilation.  Unfortunately, this
pulls in gcc as a transitive closure.

So this change just calls remove-references-to as a postInstall step for
the one gcc dependency.

See #29889 for details.
---
 pkgs/tools/misc/hdf5/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index eb29e7d914c5..afb1500ddf99 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -1,5 +1,7 @@
 { stdenv
 , fetchurl
+, gcc
+, removeReferencesTo
 , cpp ? false
 , gfortran ? null
 , zlib ? null
@@ -30,7 +32,7 @@ stdenv.mkDerivation rec {
     inherit mpi;
   };
 
-  buildInputs = []
+  buildInputs = [ removeReferencesTo ]
     ++ optional (gfortran != null) gfortran
     ++ optional (szip != null) szip;
 
@@ -47,6 +49,9 @@ stdenv.mkDerivation rec {
 
   patches = [./bin-mv.patch];
 
+  postInstall =
+    '' find "$out" -type f -exec remove-references-to -t ${gcc} '{}' + '';
+
   meta = {
     description = "Data model, library, and file format for storing and managing data";
     longDescription = ''
