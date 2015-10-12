From: "Timofei Kushnir" <timophey@ecotelecom.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] oprofile: depend on kernel headers to correctly compile 'operf' util.
Date: Mon, 12 Oct 2015 10:20:01 +0000
Message-ID: <10346.patch.d7eb1dd8d03a@nixpkgs.nixlore.dev>
In-Reply-To: <10346@nixpkgs.nixlore.dev>
References: <10346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10346/commits/d7eb1dd8d03a8d44af90aa76742523f022bc0f49
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/profiling/oprofile/default.nix | 9 +++------
 pkgs/top-level/all-packages.nix                       | 4 +++-
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/profiling/oprofile/default.nix b/pkgs/development/tools/profiling/oprofile/default.nix
index 4c4d8f87d331..4c49bbbf25b1 100644
--- a/pkgs/development/tools/profiling/oprofile/default.nix
+++ b/pkgs/development/tools/profiling/oprofile/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, binutils, popt, zlib, pkgconfig, linuxPackages
+{ stdenv, fetchurl, binutils, popt, zlib, pkgconfig, kernelHeaders
 , withGUI ? false , qt4 ? null}:
 
 # libX11 is needed because the Qt build stuff automatically adds `-lX11'.
@@ -12,14 +12,11 @@ stdenv.mkDerivation rec {
     sha256 = "0nn4wfvwy4nii25y6lwlrnzx9ah4nz0r93yk7hswiy6wxjs10wc4";
   };
 
-  buildInputs = [ binutils zlib popt pkgconfig linuxPackages.kernelHeaders ]
+  buildInputs = [ binutils zlib popt pkgconfig kernelHeaders ]
     ++ stdenv.lib.optionals withGUI [ qt4 ];
 
   configureFlags = [
-      "--build ${stdenv.system}"
-      "--host ${stdenv.system}"
-      "--target ${stdenv.system}"
-      "--with-kernel=${linuxPackages.kernelHeaders}"
+      "--with-kernel=${kernelHeaders}"
       "--disable-shared"   # needed because only the static libbfd is available
     ]
     ++ stdenv.lib.optional withGUI "--with-qt-dir=${qt4} --enable-gui=qt4";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d5108658d5a..3f6f9b500088 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5656,7 +5656,9 @@ let
 
   openocd = callPackage ../development/tools/misc/openocd { };
 
-  oprofile = callPackage ../development/tools/profiling/oprofile { };
+  oprofile = callPackage ../development/tools/profiling/oprofile {
+    kernelHeaders = linuxHeaders;
+  };
 
   patchelf = callPackage ../development/tools/misc/patchelf { };
 
