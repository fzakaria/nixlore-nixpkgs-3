From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] treewide: clean up file32 hacks also
Date: Thu, 31 Dec 2026 11:25:52 +0000
Message-ID: <609787.patch.f68579212f4e@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/f68579212f4ed141638f57d6870b8afa0ffd7f1f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112552.hjcVvnE-1mw2_kGwQpMe5MnFE6R4sWPPt-whxKM8W9M@z>

---
 pkgs/by-name/au/autogen/package.nix                          | 1 -
 pkgs/by-name/bo/bozohttpd/package.nix                        | 4 ----
 pkgs/by-name/ex/exiv2/package.nix                            | 2 --
 pkgs/by-name/fr/freetype/package.nix                         | 4 +---
 pkgs/by-name/fu/fuse-archive/package.nix                     | 2 --
 pkgs/by-name/gp/gpgme/package.nix                            | 5 -----
 pkgs/by-name/gr/gradle-native-platform/package.nix           | 4 ++--
 pkgs/by-name/in/intel-media-driver/package.nix               | 4 ----
 pkgs/by-name/li/libcdio/package.nix                          | 4 ----
 pkgs/by-name/li/libselinux/package.nix                       | 2 +-
 pkgs/by-name/na/nasty/package.nix                            | 4 ----
 pkgs/by-name/sc/scrounge-ntfs/package.nix                    | 2 --
 pkgs/by-name/ss/sshfs-fuse/package.nix                       | 4 ----
 pkgs/by-name/ta/tayga/package.nix                            | 4 ----
 pkgs/by-name/un/unzip/package.nix                            | 2 +-
 pkgs/development/compilers/ghc/common-make-native-bignum.nix | 2 --
 16 files changed, 5 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/au/autogen/package.nix b/pkgs/by-name/au/autogen/package.nix
index d483d4f897d7..43afba5f4232 100644
--- a/pkgs/by-name/au/autogen/package.nix
+++ b/pkgs/by-name/au/autogen/package.nix
@@ -122,7 +122,6 @@ stdenv.mkDerivation (finalAttrs: {
     # If you are curious about the number 78, it has been cargo-culted from
     # Debian: https://salsa.debian.org/debian/autogen/-/blob/master/debian/rules#L21
     "--enable-timeout=78"
-    "CFLAGS=-D_FILE_OFFSET_BITS=64"
   ]
   ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     # the configure check for regcomp wants to run a host program
diff --git a/pkgs/by-name/bo/bozohttpd/package.nix b/pkgs/by-name/bo/bozohttpd/package.nix
index 6531f5135426..38dff1f392fa 100644
--- a/pkgs/by-name/bo/bozohttpd/package.nix
+++ b/pkgs/by-name/bo/bozohttpd/package.nix
@@ -56,10 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
         "-D_DEFAULT_SOURCE"
         "-D_GNU_SOURCE"
 
-        # ensure that we can serve >2GB files even on 32-bit systems.
-        "-D_LARGEFILE_SOURCE"
-        "-D_FILE_OFFSET_BITS=64"
-
         # unpackaged dependency: https://man.netbsd.org/blocklist.3
         "-DNO_BLOCKLIST_SUPPORT"
       ]
diff --git a/pkgs/by-name/ex/exiv2/package.nix b/pkgs/by-name/ex/exiv2/package.nix
index 25934c1a9605..3a21e9fca89f 100644
--- a/pkgs/by-name/ex/exiv2/package.nix
+++ b/pkgs/by-name/ex/exiv2/package.nix
@@ -46,8 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.is32bit "-D_FILE_OFFSET_BITS=64";
-
   nativeBuildInputs = [
     cmake
     doxygen
diff --git a/pkgs/by-name/fr/freetype/package.nix b/pkgs/by-name/fr/freetype/package.nix
index 21be8cfb8625..7ae5e8dd601a 100644
--- a/pkgs/by-name/fr/freetype/package.nix
+++ b/pkgs/by-name/fr/freetype/package.nix
@@ -84,9 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     CC_BUILD = "${buildPackages.stdenv.cc}/bin/cc";
 
     # The asm for armel is written with the 'asm' keyword.
-    CFLAGS =
-      lib.optionalString stdenv.hostPlatform.isAarch32 "-std=gnu99"
-      + lib.optionalString stdenv.hostPlatform.is32bit " -D_FILE_OFFSET_BITS=64";
+    CFLAGS = lib.optionalString stdenv.hostPlatform.isAarch32 "-std=gnu99";
   }
   // lib.optionalAttrs (!stdenv.hostPlatform.isWindows && stdenv.cc.bintools.isLLVM) {
     # Needs to be unset when using LLVM or else it tries to include Windows headers on Linux
diff --git a/pkgs/by-name/fu/fuse-archive/package.nix b/pkgs/by-name/fu/fuse-archive/package.nix
index c316537e7f40..e93aac17c61b 100644
--- a/pkgs/by-name/fu/fuse-archive/package.nix
+++ b/pkgs/by-name/fu/fuse-archive/package.nix
@@ -37,8 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     boost
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-D_FILE_OFFSET_BITS=64";
-
   makeFlags = [ "prefix=${placeholder "out"}" ];
 
   meta = {
diff --git a/pkgs/by-name/gp/gpgme/package.nix b/pkgs/by-name/gp/gpgme/package.nix
index b3414fa9c65a..be2153fd5db4 100644
--- a/pkgs/by-name/gp/gpgme/package.nix
+++ b/pkgs/by-name/gp/gpgme/package.nix
@@ -85,11 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
   # fit in the limit. https://github.com/NixOS/nix/pull/1085
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-gpg-test" ];
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    # https://www.gnupg.org/documentation/manuals/gpgme/Largefile-Support-_0028LFS_0029.html
-    lib.optional stdenv.hostPlatform.is32bit "-D_FILE_OFFSET_BITS=64"
-  );
-
   enableParallelBuilding = true;
 
   # prevent tests from being run during the buildPhase
diff --git a/pkgs/by-name/gr/gradle-native-platform/package.nix b/pkgs/by-name/gr/gradle-native-platform/package.nix
index e7d3e76255fd..acfa0f7974ae 100644
--- a/pkgs/by-name/gr/gradle-native-platform/package.nix
+++ b/pkgs/by-name/gr/gradle-native-platform/package.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     JNI_INC="-I$JAVA_HOME/include -I$JAVA_HOME/include/linux"
 
-    $CXX -shared -fPIC -O2 -D_FILE_OFFSET_BITS=64 \
+    $CXX -shared -fPIC -O2 \
       $JNI_INC -Iheaders -Igen-headers -Inative-platform/src/shared/headers \
       native-platform/src/shared/cpp/generic.cpp \
       native-platform/src/shared/cpp/generic_posix.cpp \
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
       native-platform/src/main/cpp/linux.cpp \
       -o jni/libnative-platform.so
 
-    $CXX -shared -fPIC -O2 -D_FILE_OFFSET_BITS=64 \
+    $CXX -shared -fPIC -O2 \
       $JNI_INC -Iheaders -Igen-headers -Inative-platform/src/shared/headers \
       native-platform/src/curses/cpp/curses.cpp \
       -Wl,-rpath,${lib.makeLibraryPath [ ncurses ]} -lncursesw \
diff --git a/pkgs/by-name/in/intel-media-driver/package.nix b/pkgs/by-name/in/intel-media-driver/package.nix
index 3b43f51b34c2..6fcbd7901d1a 100644
--- a/pkgs/by-name/in/intel-media-driver/package.nix
+++ b/pkgs/by-name/in/intel-media-driver/package.nix
@@ -56,10 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DMEDIA_BUILD_FATAL_WARNINGS=OFF"
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    stdenv.hostPlatform.system == "i686-linux"
-  ) "-D_FILE_OFFSET_BITS=64";
-
   nativeBuildInputs = [
     cmake
     pkg-config
diff --git a/pkgs/by-name/li/libcdio/package.nix b/pkgs/by-name/li/libcdio/package.nix
index 964c341e519d..f044ab14aee9 100644
--- a/pkgs/by-name/li/libcdio/package.nix
+++ b/pkgs/by-name/li/libcdio/package.nix
@@ -25,10 +25,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-BzV86qnIOvhTJiNZ54zW1u3oXhDyNMsIKDdfNGBWLes=";
   };
 
-  env = lib.optionalAttrs stdenv.hostPlatform.is32bit {
-    NIX_CFLAGS_COMPILE = "-D_LARGEFILE64_SOURCE";
-  };
-
   postPatch = ''
     patchShebangs .
     echo "
diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index df6067e6e728..21b61309ff81 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "fortify" ];
 
   env = {
-    NIX_CFLAGS_COMPILE = "-Wno-error -D_FILE_OFFSET_BITS=64";
+    NIX_CFLAGS_COMPILE = "-Wno-error";
   }
   //
     lib.optionalAttrs (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17")
diff --git a/pkgs/by-name/na/nasty/package.nix b/pkgs/by-name/na/nasty/package.nix
index fcdfe5cceebe..27f3b0aef928 100644
--- a/pkgs/by-name/na/nasty/package.nix
+++ b/pkgs/by-name/na/nasty/package.nix
@@ -14,10 +14,6 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1dznlxr728k1pgy1kwmlm7ivyl3j3rlvkmq34qpwbwbj8rnja1vn";
   };
 
-  # does not apply cleanly with patchPhase/fetchpatch
-  # https://sources.debian.net/src/nasty/0.6-3/debian/patches/02_add_largefile_support.patch
-  env.CFLAGS = "-D_FILE_OFFSET_BITS=64";
-
   buildInputs = [ gpgme ];
 
   installPhase = ''
diff --git a/pkgs/by-name/sc/scrounge-ntfs/package.nix b/pkgs/by-name/sc/scrounge-ntfs/package.nix
index c9f6d5083672..5cf10e072dbc 100644
--- a/pkgs/by-name/sc/scrounge-ntfs/package.nix
+++ b/pkgs/by-name/sc/scrounge-ntfs/package.nix
@@ -13,8 +13,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-HYrMIMTRPmgAac/vaZ1jaUFchyAl5B0quxgHH0DHJ84=";
   };
 
-  env.NIX_CFLAGS_COMPILE = "-D_FILE_OFFSET_BITS=64";
-
   postPatch = ''
     substituteInPlace src/{list,ntfsx,scrounge}.c \
       --replace-fail "lseek64" "lseek"
diff --git a/pkgs/by-name/ss/sshfs-fuse/package.nix b/pkgs/by-name/ss/sshfs-fuse/package.nix
index 2181b51177c7..b5dbe4323465 100644
--- a/pkgs/by-name/ss/sshfs-fuse/package.nix
+++ b/pkgs/by-name/ss/sshfs-fuse/package.nix
@@ -42,10 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.pytest
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    stdenv.hostPlatform.system == "i686-linux"
-  ) "-D_FILE_OFFSET_BITS=64";
-
   postInstall = ''
     mkdir -p $out/sbin
     ln -sf $out/bin/sshfs $out/sbin/mount.sshfs
diff --git a/pkgs/by-name/ta/tayga/package.nix b/pkgs/by-name/ta/tayga/package.nix
index 6c60cf2402b6..cd0167824463 100644
--- a/pkgs/by-name/ta/tayga/package.nix
+++ b/pkgs/by-name/ta/tayga/package.nix
@@ -35,10 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/bin/kill" "${lib.getExe' coreutils "kill"}"
   '';
 
-  env = lib.optionalAttrs stdenv.hostPlatform.is32bit {
-    NIX_CFLAGS_COMPILE = "-D_TIME_BITS=64 -D_FILE_OFFSET_BITS=64";
-  };
-
   passthru.tests.tayga = nixosTests.tayga;
 
   doCheck = true;
diff --git a/pkgs/by-name/un/unzip/package.nix b/pkgs/by-name/un/unzip/package.nix
index c1f3d9b7812d..be9bc672f589 100644
--- a/pkgs/by-name/un/unzip/package.nix
+++ b/pkgs/by-name/un/unzip/package.nix
@@ -169,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [ "LOCAL_UNZIP=-DNO_LCHMOD" ];
 
   preConfigure = ''
-    sed -i -e 's@CF="-O3 -Wall -I. -DASM_CRC $(LOC)"@CF="-O3 -Wall -I. -DASM_CRC -DLARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 $(LOC)"@' unix/Makefile
+    sed -i -e 's@CF="-O3 -Wall -I. -DASM_CRC $(LOC)"@CF="-O3 -Wall -I. -DASM_CRC $(LOC)"@' unix/Makefile
   '';
 
   installFlags = [
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index ec421f5235fb..b971d90f8d89 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -281,8 +281,6 @@ stdenv.mkDerivation (
       # Prevents failures when e.g. stat(2)ing on 32bit systems with 64bit time_t etc.
       # https://github.com/haskell/ghcup-hs/issues/1107   krank:ignore-line
       # https://gitlab.haskell.org/ghc/ghc/-/issues/25095 krank:ignore-line
-      # Note that in normal situations this shouldn't be the case since nixpkgs
-      # doesn't set -D_FILE_OFFSET_BITS=64 and friends (yet).
       (fetchpatch {
         name = "unix-fix-ctimeval-size-32-bit.patch";
         url = "https://github.com/haskell/unix/commit/8183e05b97ce870dd6582a3677cc82459ae566ec.patch";
