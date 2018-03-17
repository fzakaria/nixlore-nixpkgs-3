From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/44] rocksdb (don't fully work yet...)
Date: Sat, 17 Mar 2018 15:42:13 +0000
Message-ID: <37254.patch.f4f044fd6055@nixpkgs.nixlore.dev>
In-Reply-To: <37254@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254/commits/f4f044fd60556da50c6b9ece7df64d39f2b0fc91
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/rocksdb/default.nix | 86 ++++++++++---------
 1 file changed, 46 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
index 1783c51ad32b..71b3442409eb 100644
--- a/pkgs/development/libraries/rocksdb/default.nix
+++ b/pkgs/development/libraries/rocksdb/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , fetchFromGitHub
 , fixDarwinDylibNames
+, hostPlatform, lib
 , which, perl, cmake
 
 # Optional Arguments
@@ -11,6 +12,7 @@
 , jemalloc ? null, gperftools ? null
 
 , enableLite ? false
+, windows
 }:
 
 let
@@ -31,53 +33,57 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ which perl snappy google-gflags ];
-  buildInputs = [ zlib bzip2 lz4 malloc fixDarwinDylibNames ];
-
+  buildInputs = [ zlib bzip2 malloc fixDarwinDylibNames ] # lz4 ];
+             ++ lib.optional (hostPlatform.libc == "msvcrt") [ windows.mingw_w64_pthreads windows.mingw_w64_headers ];
   crossAttrs = {
     nativeBuildInputs = [ which perl snappy google-gflags cmake ];
   };
 
-  postPatch = ''
-    # Hack to fix typos
-    sed -i 's,#inlcude,#include,g' build_tools/build_detect_platform
-  '';
+#  cmakeFlags = "-DCMAKE_C_COMPILER=x86_64-w64-mingw32-gcc -DCMAKE_CXX_COMPILER=x86_64-w64-mingw32-g++ ";
+  cmakeFlags = "-DCMAKE_SYSTEM_NAME=Windows -DCMAKE_CXX_FLAGS=-std=c++11 -DCMAKE_CXX_FLAGS=-pthread";
+  buildFlags = "rocksdb VERBOSE=1 -j1";
+
+  # postPatch = ''
+  #   # Hack to fix typos
+  #   sed -i 's,#inlcude,#include,g' build_tools/build_detect_platform
+  # '';
 
-  # Environment vars used for building certain configurations
+  # # Environment vars used for building certain configurations
   PORTABLE = "1";
   USE_SSE = "1";
-  CMAKE_CXX_FLAGS = "-std=gnu++11";
-  JEMALLOC_LIB = stdenv.lib.optionalString (malloc == jemalloc) "-ljemalloc";
-
-  LIBNAME = "librocksdb${stdenv.lib.optionalString enableLite "_lite"}";
-  ${if enableLite then "CXXFLAGS" else null} = "-DROCKSDB_LITE=1";
-
-  buildAndInstallFlags = [
-    "USE_RTTI=1"
-    "DEBUG_LEVEL=0"
-    "DISABLE_WARNING_AS_ERROR=1"
-  ];
-
-  buildFlags = buildAndInstallFlags ++ [
-    "shared_lib"
-    "static_lib"
-  ] ++ tools ;
-
-  installFlags = buildAndInstallFlags ++ [
-    "INSTALL_PATH=\${out}"
-    "install-shared"
-    "install-static"
-  ];
-
-  postInstall = ''
-    # Might eventually remove this when we are confident in the build process
-    echo "BUILD CONFIGURATION FOR SANITY CHECKING"
-    cat make_config.mk
-    mkdir -pv $static/lib/
-    mv -vi $out/lib/${LIBNAME}.a $static/lib/
-
-    install -d ''${!outputBin}/bin
-    install -D ${stdenv.lib.concatStringsSep " " tools} ''${!outputBin}/bin
-  '';
+  #CMAKE_CXX_FLAGS = "-std=c++11 -pthread -pthreads";
+  # JEMALLOC_LIB = stdenv.lib.optionalString (malloc == jemalloc) "-ljemalloc";
+
+  # LIBNAME = "librocksdb${stdenv.lib.optionalString enableLite "_lite"}";
+  # ${if enableLite then "CXXFLAGS" else null} = "-DROCKSDB_LITE=1";
+
+  # buildAndInstallFlags = [
+  #   "USE_RTTI=1"
+  #   "DEBUG_LEVEL=0"
+  #   "DISABLE_WARNING_AS_ERROR=1"
+  # ];
+
+  # buildFlags = buildAndInstallFlags ++ [
+  #   "shared_lib"
+  #   "static_lib"
+  # ] ++ tools ;
+
+  # installFlags = buildAndInstallFlags ++ [
+  #   "INSTALL_PATH=\${out}"
+  #   "install-shared"
+  #   "install-static"
+  # ];
+
+  # postInstall = ''
+  #   # Might eventually remove this when we are confident in the build process
+  #   echo "BUILD CONFIGURATION FOR SANITY CHECKING"
+  #   cat make_config.mk
+  #   mkdir -pv $static/lib/
+  #   mv -vi $out/lib/${LIBNAME}.a $static/lib/
+
+  #   install -d ''${!outputBin}/bin
+  #   install -D ${stdenv.lib.concatStringsSep " " tools} ''${!outputBin}/bin
+  # '';
 
   enableParallelBuilding = true;
 
