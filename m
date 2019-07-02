From: "Craig Hall" <ch9871@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocl-icd: Change source to GitHub
Date: Tue, 02 Jul 2019 22:51:25 +0000
Message-ID: <64201.patch.b59ff452c6b1@nixpkgs.nixlore.dev>
In-Reply-To: <64201@nixpkgs.nixlore.dev>
References: <64201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64201/commits/b59ff452c6b10cbb20b91dd8502a7df82888696f
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

forge.imag.fr is no longer working
---
 .../development/libraries/ocl-icd/default.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/ocl-icd/default.nix b/pkgs/development/libraries/ocl-icd/default.nix
index abdc7502052b..1b9107b29e1b 100644
--- a/pkgs/development/libraries/ocl-icd/default.nix
+++ b/pkgs/development/libraries/ocl-icd/default.nix
@@ -1,15 +1,17 @@
-{stdenv, fetchurl, ruby, opencl-headers, addOpenGLRunpath }:
+{ stdenv, fetchFromGitHub, addOpenGLRunpath, autoconf, automake, libtool, opencl-headers, ruby }:
 
 stdenv.mkDerivation rec {
   name = "ocl-icd-${version}";
   version = "2.2.10";
 
-  src = fetchurl {
-    url = "https://forge.imag.fr/frs/download.php/810/${name}.tar.gz";
-    sha256 = "0f14gpa13sdm0kzqv5yycp4pschbmi6n5fj7wl4ilspzsrqcgqr2";
+  src = fetchFromGitHub {
+    owner = "OCL-dev";
+    repo = "ocl-icd";
+    rev = "v${version}";
+    sha256 = "1cvay1lif71v60hhgyicc25ysy9ifh3da1gp12ri5klyvx4jj3ji";
   };
 
-  nativeBuildInputs = [ ruby addOpenGLRunpath ];
+  nativeBuildInputs = [ addOpenGLRunpath autoconf automake libtool ruby ];
 
   buildInputs = [ opencl-headers ];
 
@@ -17,6 +19,8 @@ stdenv.mkDerivation rec {
     sed -i 's,"/etc/OpenCL/vendors","${addOpenGLRunpath.driverLink}/etc/OpenCL/vendors",g' ocl_icd_loader.c
   '';
 
+  preConfigure = "./bootstrap";
+
   # Set RUNPATH so that driver libraries in /run/opengl-driver(-32)/lib can be found.
   # See the explanation in addOpenGLRunpath.
   postFixup = ''
@@ -25,8 +29,9 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "OpenCL ICD Loader for ${opencl-headers.name}";
-    homepage    = https://forge.imag.fr/projects/ocl-icd/;
+    homepage    = https://github.com/OCL-dev/ocl-icd;
     license     = licenses.bsd2;
-    platforms = platforms.linux;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ gloaming ];
   };
 }
