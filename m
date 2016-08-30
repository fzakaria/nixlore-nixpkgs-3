From: "Jinjing Wang" <nfjinjing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc-android: init at 8.0.1
Date: Tue, 30 Aug 2016 03:19:50 +0000
Message-ID: <18107.patch.4f34f1b8ab05@nixpkgs.nixlore.dev>
In-Reply-To: <18107@nixpkgs.nixlore.dev>
References: <18107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18107/commits/4f34f1b8ab0529e6535f04e9bffa69761e25a7f3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/ghc/android/8.0.1.nix           | 113 ++++++++++++++++++
 .../compilers/ghc/android/libiconv.nix        |  39 ++++++
 .../compilers/ghc/android/ncurses.nix         |  46 +++++++
 .../compilers/ghc/android/ndk-wrapper.nix     |  25 ++++
 .../ghc/android/no-pthread-android.patch      |  12 ++
 .../ghc/android/unix-posix_vdisable.patch     |  21 ++++
 pkgs/top-level/haskell-packages.nix           |  10 ++
 7 files changed, 266 insertions(+)
 create mode 100644 pkgs/development/compilers/ghc/android/8.0.1.nix
 create mode 100644 pkgs/development/compilers/ghc/android/libiconv.nix
 create mode 100644 pkgs/development/compilers/ghc/android/ncurses.nix
 create mode 100644 pkgs/development/compilers/ghc/android/ndk-wrapper.nix
 create mode 100644 pkgs/development/compilers/ghc/android/no-pthread-android.patch
 create mode 100644 pkgs/development/compilers/ghc/android/unix-posix_vdisable.patch

diff --git a/pkgs/development/compilers/ghc/android/8.0.1.nix b/pkgs/development/compilers/ghc/android/8.0.1.nix
new file mode 100644
index 000000000000..f3abcda8fcfa
--- /dev/null
+++ b/pkgs/development/compilers/ghc/android/8.0.1.nix
@@ -0,0 +1,113 @@
+{ stdenv, fetchurl, fetchpatch, bootPkgs, perl, gmp, ncurses, libiconv, binutils, coreutils
+, hscolour, patchutils
+, makeWrapper, androidndk, llvm, haskell
+}:
+
+let
+  inherit (bootPkgs) ghc;
+
+  fetchFilteredPatch = args: fetchurl (args // {
+    downloadToTemp = true;
+    postFetch = ''
+      ${patchutils}/bin/filterdiff --clean --strip-match=1 -x 'testsuite/*' "$downloadedFile" > "$out"
+    '';
+  });
+
+  ndkWrapper = import ./ndk-wrapper.nix { inherit stdenv makeWrapper androidndk; };
+  ncurses_ndk = import ./ncurses.nix { inherit stdenv fetchurl ncurses ndkWrapper androidndk; };
+  libiconv_ndk = import ./libiconv.nix { inherit stdenv fetchurl ndkWrapper androidndk; };
+
+in
+
+stdenv.mkDerivation rec {
+  version = "8.0.1";
+  name = "ghc-android-${version}";
+
+  src = fetchurl {
+    url = "https://downloads.haskell.org/~ghc/${version}/${name}-src.tar.xz";
+    sha256 = "1lniqy29djhjkddnailpaqhlqh4ld2mqvb1fxgxw1qqjhz6j1ywh";
+  };
+
+  patches = [
+    ../ghc-8.x-dont-pass-linker-flags-via-response-files.patch  # https://github.com/NixOS/nixpkgs/issues/10752
+
+    # Fix https://ghc.haskell.org/trac/ghc/ticket/12130
+    (fetchFilteredPatch { url = https://git.haskell.org/ghc.git/patch/4d71cc89b4e9648f3fbb29c8fcd25d725616e265; sha256 = "0syaxb4y4s2dc440qmrggb4vagvqqhb55m6mx12rip4i9qhxl8k0"; })
+    (fetchFilteredPatch { url = https://git.haskell.org/ghc.git/patch/2f8cd14fe909a377b3e084a4f2ded83a0e6d44dd; sha256 = "06zvlgcf50ab58bw6yw3krn45dsmhg4cmlz4nqff8k4z1f1bj01v"; })
+
+    ./unix-posix_vdisable.patch
+    ./no-pthread-android.patch
+  ];
+
+
+  buildInputs = [
+    ghc perl hscolour
+
+    llvm
+    ndkWrapper
+    androidndk
+    ncurses_ndk libiconv_ndk
+    ncurses
+  ];
+
+  enableParallelBuilding = true;
+
+  outputs = [ "out" "doc" ];
+
+  preConfigure = ''
+    sed -i -e 's|-isysroot /Developer/SDKs/MacOSX10.5.sdk||' configure
+  '' + stdenv.lib.optionalString (!stdenv.isDarwin) ''
+    export NIX_LDFLAGS="$NIX_LDFLAGS -rpath $out/lib/ghc-${version}"
+  '' + stdenv.lib.optionalString stdenv.isDarwin ''
+    export NIX_LDFLAGS+=" -no_dtrace_dof"
+  '' + ''
+    cat > mk/build.mk <<EOF
+    include mk/flavours/quick-cross.mk
+
+    V = 0
+
+    libraries/base_CONFIGURE_OPTS += --configure-option=--with-iconv-includes=${libiconv_ndk}/include
+    libraries/base_CONFIGURE_OPTS += --configure-option=--with-iconv-libraries=${libiconv_ndk}/lib
+    libraries/terminfo_CONFIGURE_OPTS += --configure-option=--with-curses-includes=${ncurses_ndk}/include
+    libraries/terminfo_CONFIGURE_OPTS += --configure-option=--with-curses-libraries=${ncurses_ndk}/lib
+    EOF
+  '';
+
+  configureFlags = [
+    "--with-gcc=${ndkWrapper}/bin/arm-linux-androideabi-gcc"
+    "--target=arm-linux-androideabi"
+  ] ++ stdenv.lib.optional stdenv.isDarwin [
+    "--with-iconv-includes=${libiconv}/include" "--with-iconv-libraries=${libiconv}/lib"
+  ];
+
+  # required, because otherwise all symbols from HSffi.o are stripped, and
+  # that in turn causes GHCi to abort
+  stripDebugFlags = [ "-S" ] ++ stdenv.lib.optional (!stdenv.isDarwin) "--keep-file-symbols";
+
+  postInstall = ''
+    # Install the bash completion file.
+    install -D -m 444 utils/completion/ghc.bash $out/share/bash-completion/completions/ghc
+
+    # Patch scripts to include "readelf" and "cat" in $PATH.
+    for i in "$out/bin/"*; do
+      test ! -h $i || continue
+      egrep --quiet '^#!' <(head -n 1 $i) || continue
+      sed -i -e '2i export PATH="$PATH:${binutils}/bin:${coreutils}/bin"' $i
+    done
+  '';
+
+  passthru = {
+    inherit bootPkgs;
+    isGhcAndroid = true;
+    nativeGhc = haskell.compiler.ghc801;
+    androidndk = ndkWrapper;
+  };
+
+  meta = {
+    homepage = "http://haskell.org/ghc";
+    description = "The Glasgow Haskell Compiler";
+    maintainers = with stdenv.lib.maintainers; [ marcweber andres peti nfjinjing ];
+    inherit (ghc.meta) license platforms;
+  };
+
+}
diff --git a/pkgs/development/compilers/ghc/android/libiconv.nix b/pkgs/development/compilers/ghc/android/libiconv.nix
new file mode 100644
index 000000000000..4bbb3d710dc5
--- /dev/null
+++ b/pkgs/development/compilers/ghc/android/libiconv.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchurl, androidndk, ndkWrapper }: 
+
+stdenv.mkDerivation rec {
+  iname = "libiconv";
+  version = "1.14";
+  suffix = "androidndk";
+  name = iname + "-" + suffix + "-" + version;
+  
+  src = fetchurl {
+    url = "mirror://gnu/libiconv/${iname}-${version}.tar.gz";
+    sha256 = "04q6lgl3kglmmhw59igq1n7v3rp1rpkypl366cy1k1yn2znlvckj";
+  };
+
+  configureFlags = [ "--host=arm"
+                     "--enable-static"
+                     "--disable-shared"
+                     "--without-manpages"
+                     "--without-debug"
+		     "--without-cxx" ];
+
+  buildInputs = []; 
+  phases = [ "unpackPhase" "configurePhase" "buildPhase" "installPhase" ];
+  preConfigure = ''
+    export NDK=${androidndk}/libexec/${androidndk.name}/toolchains/arm-linux-androideabi-4.9/prebuilt/linux-x86_64
+    export NDK_TARGET=arm-linux-androideabi
+    export CC=${ndkWrapper}/bin/$NDK_TARGET-gcc
+    export LD=${ndkWrapper}/bin/$NDK_TARGET-ld
+    export RANLIB=${ndkWrapper}/bin/$NDK_TARGET-gcc-ranlib
+    export STRIP=${ndkWrapper}/bin/$NDK_TARGET-strip
+    export NM=${ndkWrapper}/bin/$NDK_TARGET-gcc-nm
+    export AR=${ndkWrapper}/bin/$NDK_TARGET-gcc-ar
+  '';
+
+  enableParallelBuilding = true;
+
+  doCheck = false;
+
+}
+
diff --git a/pkgs/development/compilers/ghc/android/ncurses.nix b/pkgs/development/compilers/ghc/android/ncurses.nix
new file mode 100644
index 000000000000..50ce7f1a4f05
--- /dev/null
+++ b/pkgs/development/compilers/ghc/android/ncurses.nix
@@ -0,0 +1,46 @@
+{ stdenv, fetchurl, androidndk, ndkWrapper, ncurses }: 
+
+stdenv.mkDerivation rec {
+  iname = "ncurses";
+  suffix = "androidndk";
+  version = "5.9";
+  name = iname + "-" + suffix + "-" + version;
+
+  src = fetchurl {
+    url = "mirror://gnu/ncurses/${iname}-${version}.tar.gz";
+    sha256 = "0fsn7xis81za62afan0vvm38bvgzg5wfmv1m86flqcj0nj7jjilh";
+  };
+
+  configureFlags = [ "--host=arm"
+                     "--enable-static"
+                     "--disable-shared"
+                     "--without-manpages"
+                     "--without-debug"
+		     "--without-termlib"
+		     "--without-ticlib"
+		     "--without-cxx" ];
+
+  buildInputs = [ ncurses ];
+  phases = [ "unpackPhase" "configurePhase" "buildPhase" "installPhase" ];  
+
+  preConfigure = ''
+    configureFlagsArray+=("--includedir=$out/include")
+    export NDK=${androidndk}/libexec/${androidndk.name}/toolchains/arm-linux-androideabi-4.9/prebuilt/linux-x86_64
+    export NDK_TARGET=arm-linux-androideabi
+    export CC=${ndkWrapper}/bin/$NDK_TARGET-gcc
+    export CPP=${ndkWrapper}/bin/$NDK_TARGET-cpp
+    export CXX=${ndkWrapper}/bin/$NDK_TARGET-g++
+    export LD=${ndkWrapper}/bin/$NDK_TARGET-ld
+    export RANLIB=${ndkWrapper}/bin/$NDK_TARGET-gcc-ranlib
+    export NM=${ndkWrapper}/bin/$NDK_TARGET-gcc-nm
+    export PKG_CONFIG_LIBDIR="$out/lib/pkgconfig"
+    mkdir -p "$PKG_CONFIG_LIBDIR"
+  '';
+
+  selfNativeBuildInput = true;
+
+  enableParallelBuilding = true;
+
+  doCheck = false;
+
+}
diff --git a/pkgs/development/compilers/ghc/android/ndk-wrapper.nix b/pkgs/development/compilers/ghc/android/ndk-wrapper.nix
new file mode 100644
index 000000000000..91341c88de59
--- /dev/null
+++ b/pkgs/development/compilers/ghc/android/ndk-wrapper.nix
@@ -0,0 +1,25 @@
+{ stdenv, androidndk, makeWrapper }:
+
+stdenv.mkDerivation {
+     name = "ndk-wrapper";
+     buildInputs = [ makeWrapper ];
+     propagatedBuildInputs = [ androidndk ];
+     unpackPhase = "true";
+     installPhase = ''
+       mkdir -p $out/bin
+       makeWrapper ${androidndk}/libexec/${androidndk.name}/toolchains/arm-linux-androideabi-4.9/prebuilt/linux-x86_64/bin/arm-linux-androideabi-gcc $out/bin/arm-linux-androideabi-gcc --add-flags --sysroot=${androidndk}/libexec/${androidndk.name}/platforms/android-21/arch-arm
+       makeWrapper ${androidndk}/libexec/${androidndk.name}/toolchains/arm-linux-androideabi-4.9/prebuilt/linux-x86_64/bin/arm-linux-androideabi-cpp $out/bin/arm-linux-androideabi-cpp  --add-flags --sysroot=${androidndk}/libexec/${androidndk.name}/platforms/android-21/arch-arm
+       makeWrapper ${androidndk}/libexec/${androidndk.name}/toolchains/arm-linux-androideabi-4.9/prebuilt/linux-x86_64/bin/arm-linux-androideabi-g++ $out/bin/arm-linux-androideabi-g++  --add-flags --sysroot=${androidndk}/libexec/${androidndk.name}/platforms/android-21/arch-arm
+       makeWrapper ${androidndk}/libexec/${androidndk.name}/toolchains/arm-linux-androideabi-4.9/prebuilt/linux-x86_64/bin/arm-linux-androideabi-ld $out/bin/arm-linux-androideabi-ld
+       makeWrapper ${androidndk}/libexec/${androidndk.name}/toolchains/arm-linux-androideabi-4.9/prebuilt/linux-x86_64/bin/arm-linux-androideabi-ld.gold $out/bin/arm-linux-androideabi-ld.gold
+       makeWrapper ${androidndk}/libexec/${androidndk.name}/toolchains/arm-linux-androideabi-4.9/prebuilt/linux-x86_64/bin/arm-linux-androideabi-nm $out/bin/arm-linux-androideabi-nm
+       makeWrapper ${androidndk}/libexec/${androidndk.name}/toolchains/arm-linux-androideabi-4.9/prebuilt/linux-x86_64/bin/arm-linux-androideabi-ar $out/bin/arm-linux-androideabi-ar
+       makeWrapper ${androidndk}/libexec/${androidndk.name}/toolchains/arm-linux-androideabi-4.9/prebuilt/linux-x86_64/bin/arm-linux-androideabi-ranlib $out/bin/arm-linux-androideabi-ranlib
+
+       makeWrapper ${androidndk}/libexec/${androidndk.name}/toolchains/arm-linux-androideabi-4.9/prebuilt/linux-x86_64/bin/arm-linux-androideabi-strip $out/bin/arm-linux-androideabi-strip       
+       makeWrapper ${androidndk}/libexec/${androidndk.name}/toolchains/arm-linux-androideabi-4.9/prebuilt/linux-x86_64/bin/arm-linux-androideabi-gcc-ar $out/bin/arm-linux-androideabi-gcc-ar
+       makeWrapper ${androidndk}/libexec/${androidndk.name}/toolchains/arm-linux-androideabi-4.9/prebuilt/linux-x86_64/bin/arm-linux-androideabi-gcc-nm $out/bin/arm-linux-androideabi-gcc-nm
+       makeWrapper ${androidndk}/libexec/${androidndk.name}/toolchains/arm-linux-androideabi-4.9/prebuilt/linux-x86_64/bin/arm-linux-androideabi-gcc-ranlib $out/bin/arm-linux-androideabi-gcc-ranlib
+     '';
+   }
+
diff --git a/pkgs/development/compilers/ghc/android/no-pthread-android.patch b/pkgs/development/compilers/ghc/android/no-pthread-android.patch
new file mode 100644
index 000000000000..0e4404e5831f
--- /dev/null
+++ b/pkgs/development/compilers/ghc/android/no-pthread-android.patch
@@ -0,0 +1,12 @@
+diff -rupN a/compiler/main/DriverPipeline.hs b/compiler/main/DriverPipeline.hs
+--- a/compiler/main/DriverPipeline.hs	2015-07-21 13:52:50.000000000 +0000
++++ b/compiler/main/DriverPipeline.hs	2015-09-19 20:55:14.159366348 +0000
+@@ -1938,7 +1938,7 @@ linkBinary' staticLink dflags o_files de
+             let os = platformOS (targetPlatform dflags)
+             in if os == OSOsf3 then ["-lpthread", "-lexc"]
+                else if os `elem` [OSMinGW32, OSFreeBSD, OSOpenBSD,
+-                                  OSNetBSD, OSHaiku, OSQNXNTO, OSiOS, OSDarwin]
++                                  OSNetBSD, OSHaiku, OSQNXNTO, OSiOS, OSDarwin, OSAndroid]
+                then []
+                else ["-lpthread"]
+          | otherwise               = []
diff --git a/pkgs/development/compilers/ghc/android/unix-posix_vdisable.patch b/pkgs/development/compilers/ghc/android/unix-posix_vdisable.patch
new file mode 100644
index 000000000000..c56e8ca8be96
--- /dev/null
+++ b/pkgs/development/compilers/ghc/android/unix-posix_vdisable.patch
@@ -0,0 +1,21 @@
+diff -rupN a/libraries/unix/System/Posix/Terminal/Common.hsc b/libraries/unix/System/Posix/Terminal/Common.hsc
+--- a/libraries/unix/System/Posix/Terminal/Common.hsc	2014-12-23 02:32:53.000000000 +0000
++++ b/libraries/unix/System/Posix/Terminal/Common.hsc	2015-09-19 04:33:13.765014640 +0000
+@@ -262,7 +262,7 @@ controlChar termios cc = unsafePerformIO
+   withTerminalAttributes termios $ \p -> do
+     let c_cc = (#ptr struct termios, c_cc) p
+     val <- peekElemOff c_cc (cc2Word cc)
+-    if val == ((#const _POSIX_VDISABLE)::CCc)
++    if val == ((#const '\0')::CCc)
+        then return Nothing
+        else return (Just (chr (fromEnum val)))
+ 
+@@ -280,7 +280,7 @@ withoutCC :: TerminalAttributes
+ withoutCC termios cc = unsafePerformIO $ do
+   withNewTermios termios $ \p -> do
+     let c_cc = (#ptr struct termios, c_cc) p
+-    pokeElemOff c_cc (cc2Word cc) ((#const _POSIX_VDISABLE) :: CCc)
++    pokeElemOff c_cc (cc2Word cc) ((#const '\0') :: CCc)
+ 
+ inputTime :: TerminalAttributes -> Int
+ inputTime termios = unsafePerformIO $ do
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 23737ca0ff7a..a5f2a969f24e 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -68,6 +68,11 @@ rec {
       inherit (pkgs.haskellPackages) ghcWithPackages;
     });
 
+    ghcAndroid801 = callPackage ../development/compilers/ghc/android/8.0.1.nix rec {
+      bootPkgs = packages.ghc801;
+      inherit (bootPkgs) hscolour;
+    };
+
   };
 
   packages = {
@@ -127,6 +132,11 @@ rec {
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghcjs.nix { };
     };
 
+    ghcAndroid801 = callPackage ../development/haskell-modules {
+      ghc = compiler.ghcAndroid801;
+      compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-8.0.x-android.nix { };
+    };
+
     # These attributes exist only for backwards-compatibility so that we don't break
     # stack's --nix support. These attributes will disappear in the foreseeable
     # future: https://github.com/commercialhaskell/stack/issues/2259.
