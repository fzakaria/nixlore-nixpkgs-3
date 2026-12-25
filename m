From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskell.compiler.ghc966DebianBinary: drop
Date: Fri, 25 Dec 2026 14:23:54 +0000
Message-ID: <607234.patch.117dea6dabad@nixpkgs.nixlore.dev>
In-Reply-To: <607234@nixpkgs.nixlore.dev>
References: <607234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607234/commits/117dea6dabadfbf1c7aebb00e3e9b40ac686c506
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225142354.uAfkFAXmszATvP_5_01mX0MC3IiPNlIwBUq4Y2rsXIM@z>

---
 ci/OWNERS                                     |   1 -
 .../compilers/ghc/9.6.6-debian-binary.nix     | 358 ------------------
 pkgs/top-level/haskell-packages.nix           |  43 +--
 3 files changed, 2 insertions(+), 400 deletions(-)
 delete mode 100644 pkgs/development/compilers/ghc/9.6.6-debian-binary.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index fbf961189d89..7bf72d7b145d 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -201,7 +201,6 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 /doc/languages-frameworks/haskell.section.md  @sternenseemann @maralorn @wolfgangwalther @NixOS/documentation-team
 /maintainers/scripts/haskell                  @sternenseemann @maralorn @wolfgangwalther
 /pkgs/development/compilers/ghc               @sternenseemann @maralorn @wolfgangwalther
-/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix  @sternenseemann @maralorn @wolfgangwalther @OPNA2608 @liberodark @NixOS/loongarch64
 /pkgs/development/compilers/ghc/9.10.3-debian-binary.nix  @sternenseemann @maralorn @wolfgangwalther @OPNA2608 @liberodark @NixOS/loongarch64
 /pkgs/development/haskell-modules             @sternenseemann @maralorn @wolfgangwalther
 /pkgs/test/haskell                            @sternenseemann @maralorn @wolfgangwalther
diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
deleted file mode 100644
index 594c200811c0..000000000000
--- a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
+++ /dev/null
@@ -1,358 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  perl,
-  gcc,
-  ncurses5,
-  ncurses6,
-  gmp,
-  libiconv,
-  numactl,
-  libffi,
-  coreutils,
-  targetPackages,
-  llvmPackages,
-  replaceVarsWith,
-}:
-
-# Prebuilt only does native
-assert stdenv.targetPlatform == stdenv.hostPlatform;
-
-let
-  version = "9.6.6";
-
-  useLLVM = !(import ./common-have-ncg.nix { inherit lib stdenv version; });
-
-  # GHC upstream doesn't release bindist tarballs for some platforms.
-  # We're using Debian's binary package, and patching it into a usable-in-Nixpkgs state.
-  ghcDebs = {
-    loongarch64-linux = {
-      toolPrefix = "loongarch64-linux-gnu-";
-      src = {
-        urls = [
-          "http://ftp.ports.debian.org/debian-ports/pool-loong64/main/g/ghc/ghc_9.6.6-4+b1_loong64.deb"
-          "https://snapshot.debian.org/archive/debian-ports/20250222T020536Z/pool-loong64/main/g/ghc/ghc_9.6.6-4+b1_loong64.deb"
-        ];
-        sha256 = "f14b5e3c8e6bd233b5be8e72c369fea0644f2a804d7636f930c05b4abf77d57f";
-      };
-      exePathForLibraryCheck = null;
-      archSpecificLibraries = [
-        {
-          nixPackage = gmp;
-          fileToCheckFor = null;
-        }
-        {
-          nixPackage = ncurses6;
-          fileToCheckFor = "libtinfo.so.6";
-        }
-        {
-          nixPackage = numactl;
-          fileToCheckFor = null;
-        }
-        {
-          nixPackage = libffi;
-          fileToCheckFor = null;
-        }
-      ];
-    };
-    powerpc64-linux = {
-      toolPrefix = "powerpc64-linux-gnu-";
-      src = {
-        urls = [
-          "http://ftp.ports.debian.org/debian-ports/pool-ppc64/main/g/ghc/ghc_9.6.6-4_ppc64.deb"
-          "https://snapshot.debian.org/archive/debian-ports/20250917T193713Z/pool-ppc64/main/g/ghc/ghc_9.6.6-4_ppc64.deb"
-        ];
-        sha256 = "722cc301b6ba70b342e5e3d9d0671440bcd749cd2f13dcccbd23c3f6a6060171";
-      };
-      exePathForLibraryCheck = null;
-      archSpecificLibraries = [
-        {
-          nixPackage = gmp;
-          fileToCheckFor = null;
-        }
-        {
-          nixPackage = ncurses6;
-          fileToCheckFor = "libtinfo.so.6";
-        }
-        {
-          nixPackage = numactl;
-          fileToCheckFor = null;
-        }
-        {
-          nixPackage = libffi;
-          fileToCheckFor = null;
-        }
-      ];
-    };
-    riscv64-linux = {
-      toolPrefix = "riscv64-linux-gnu-";
-      src = {
-        urls = [
-          "https://deb.debian.org/debian/pool/main/g/ghc/ghc_9.6.6-4_riscv64.deb"
-          "https://snapshot.debian.org/archive/debian/20250218T211057Z/pool/main/g/ghc/ghc_9.6.6-4_riscv64.deb"
-        ];
-        sha256 = "01ff1fdec9e7581b05998b216399b316c41bdbbc813e3379c7f7a38223550ad0";
-      };
-      exePathForLibraryCheck = "ghc-debian-binary-9.6.6/usr/lib/ghc/bin/ghc-9.6.6";
-      archSpecificLibraries = [
-        {
-          nixPackage = gmp;
-          fileToCheckFor = null;
-        }
-        {
-          nixPackage = ncurses6;
-          fileToCheckFor = "libtinfo.so.6";
-        }
-        {
-          nixPackage = numactl;
-          fileToCheckFor = null;
-        }
-        {
-          nixPackage = libffi;
-          fileToCheckFor = null;
-        }
-      ];
-    };
-  };
-
-  debUsed =
-    ghcDebs.${stdenv.hostPlatform.system}
-      or (throw "cannot bootstrap GHC on this platform ('${stdenv.hostPlatform.system}') from Debian debs");
-
-  gmpUsed =
-    (builtins.head (
-      builtins.filter (drv: lib.hasPrefix "gmp" (drv.nixPackage.name or "")) debUsed.archSpecificLibraries
-    )).nixPackage;
-
-  runtimeDeps = [
-    targetPackages.stdenv.cc
-    targetPackages.stdenv.cc.bintools
-    coreutils # for cat
-  ]
-  # GHC 9.6 has no NCG for riscv64, it uses LLVM.
-  ++ lib.optionals useLLVM [
-    (replaceVarsWith {
-      name = "subopt";
-      src = ./subopt.bash;
-      dir = "bin";
-      isExecutable = true;
-      preBuild = ''
-        name=opt
-      '';
-      replacements = {
-        inherit (stdenv) shell;
-        opt = lib.getExe' llvmPackages.llvm "opt";
-      };
-    })
-    (lib.getBin llvmPackages.llvm)
-  ];
-
-  extraLibraryMapping = {
-    gmp = gmpUsed;
-    numa = numactl;
-    ffi = libffi;
-  };
-
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  inherit version;
-  pname = "ghc-debian-binary";
-
-  src = fetchurl debUsed.src;
-
-  nativeBuildInputs = [ perl ];
-
-  sourceRoot = "${finalAttrs.pname}-${finalAttrs.version}";
-
-  # Custom unpack phase to handle .deb files
-  unpackPhase = ''
-    runHook preUnpack
-
-    ar x $src
-    tar xf data.tar.xz
-    mkdir -p ${finalAttrs.sourceRoot}
-    mv -t ${finalAttrs.sourceRoot}/ usr var
-
-    runHook postUnpack
-  '';
-
-  postUnpack =
-    # Verify our assumptions of which `libtinfo.so` (ncurses) version is used,
-    # so that we know when ghc debs upgrade that and we need to update the
-    # version used in `archSpecificLibraries`.
-    lib.optionalString (debUsed.exePathForLibraryCheck != null) (
-      lib.concatStringsSep "\n" [
-        ''
-          shopt -u nullglob
-          echo "Checking that ghc binary exists in deb at ${debUsed.exePathForLibraryCheck}"
-          if ! test -e ${debUsed.exePathForLibraryCheck}; then
-            echo >&2 "GHC binary ${debUsed.exePathForLibraryCheck} could not be found in the deb unpack directory for arch ${stdenv.hostPlatform.system}, please check that ghcDebs correctly reflect the deb dependencies!"; exit 1;
-          fi
-        ''
-        (lib.concatMapStringsSep "\n" (
-          { fileToCheckFor, nixPackage }:
-          lib.optionalString (fileToCheckFor != null) ''
-            echo "Checking deb for ${fileToCheckFor} to ensure that is still used"
-            if ! readelf -d ${debUsed.exePathForLibraryCheck} | grep "${fileToCheckFor}"; then
-              echo >&2 "File ${fileToCheckFor} could not be found in ${debUsed.exePathForLibraryCheck} for arch ${stdenv.hostPlatform.system}, please check that ghcDebs correctly reflect the deb dependencies!"; exit 1;
-            fi
-
-            echo "Checking that the nix package ${nixPackage} contains ${fileToCheckFor}"
-            if ! test -e "${lib.getLib nixPackage}/lib/${fileToCheckFor}"; then
-              echo >&2 "Nix package ${nixPackage} did not contain ${fileToCheckFor} for arch ${stdenv.hostPlatform.system}, please check that ghcDebs correctly reflect the deb dependencies!"; exit 1;
-            fi
-          ''
-        ) debUsed.archSpecificLibraries)
-      ]
-    )
-
-    # Linking to non-compiler libraries requires GHC to know about our non-FHS paths for those libraries
-    + (lib.strings.concatMapAttrsStringSep "\n" (libName: libPackage: ''
-      for packageDbDir in $(find . -name package.conf.d); do
-        for packageDb in $(grep -l 'extra-libraries:.*${libName}' "$packageDbDir"/*.conf); do
-          echo "Patching include & library path for ${libName} into package DB: $packageDb"
-          sed -i "$packageDb" \
-            -e '/^[a-z-]*include-dirs/a \    ${lib.getDev libPackage}/include' \
-            -e '/^[a-z-]*library-dirs/a \    ${lib.getLib libPackage}/lib'
-        done
-      done
-    '') extraLibraryMapping)
-
-    +
-      # Rename needed libraries and binaries, fix interpreter
-      lib.optionalString stdenv.hostPlatform.isLinux ''
-        find . -type f -executable -exec patchelf \
-            --interpreter ${stdenv.cc.bintools.dynamicLinker} {} \;
-      '';
-
-  # Not a bindist, nothing to configure
-  dontConfigure = true;
-
-  # Not a bindist, it's already built
-  dontBuild = true;
-
-  # Install prebuilt GHC files
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-
-    cp -t $out/ -a usr/*
-    rm -f $out/lib/ghc/lib/package.conf.d
-    find var -name "package.conf.d" -type d -exec cp -a {} $out/lib/ghc/lib/ \;
-
-    runHook postInstall
-  '';
-
-  postInstall =
-    # Patch scripts to include runtime dependencies in $PATH.
-    ''
-      for i in "$out/bin/"*; do
-        test ! -h "$i" || continue
-        isScript "$i" || continue
-        sed -i -e '2i export PATH="${lib.makeBinPath runtimeDeps}:$PATH"' "$i"
-      done
-    ''
-
-    # Patch /usr paths
-    + ''
-      for i in "$out/bin/"*; do
-        test ! -h "$i" || continue
-        isScript "$i" || continue
-        substituteInPlace "$i" \
-          --replace-fail '="/usr' '="${placeholder "out"}'
-      done
-      find "$out/lib/ghc/lib/package.conf.d" -type f -name '*.conf' \
-        -exec sed -i "s|/usr/|$out/|g" {} +
-    ''
-
-    # Patch ghc settings
-    + ''
-      substituteInPlace $out/lib/ghc/lib/settings \
-        --replace-fail ${debUsed.toolPrefix}gcc gcc \
-        --replace-fail ${debUsed.toolPrefix}g++ g++ \
-        --replace-fail ${debUsed.toolPrefix}ld ld \
-        --replace-fail ${debUsed.toolPrefix}ar ar \
-        --replace-fail ${debUsed.toolPrefix}ranlib ranlib \
-        --replace-fail llc-18 llc \
-        --replace-fail opt-18 opt
-    '';
-
-  # On Linux, use patchelf to modify the executables so that they can
-  # find editline/gmp.
-  postFixup =
-    lib.optionalString (stdenv.hostPlatform.isLinux && !(debUsed.isStatic or false))
-      # Keep rpath as small as possible, running autoPatchelf makes everything segfault (maybe similar to patchelf#244).
-      # All Elfs are 2 directories deep from $out/lib, so pooling symlinks there makes a short rpath.
-      ''
-        (cd $out/lib; ln -s ${ncurses6.out}/lib/libtinfo.so.6)
-        (cd $out/lib; ln -s ${lib.getLib gmpUsed}/lib/libgmp.so.10)
-        (cd $out/lib; ln -s ${numactl.out}/lib/libnuma.so.1)
-        (cd $out/lib; ln -s ${libffi.out}/lib/libffi.so.8)
-        for p in $(find "$out/lib" -type f -name "*\.so*"); do
-          (cd $out/lib; ln -s $p)
-        done
-
-        for p in $(find "$out/lib" -type f -executable); do
-          if isELF "$p"; then
-            echo "Patchelfing $p"
-            patchelf --set-rpath "\$ORIGIN:\$ORIGIN/../.." $p
-          fi
-        done
-      ''
-    # Recache package db which needs to happen because
-    # we modify the package db
-    + ''
-      "$out/bin/ghc-pkg" --package-db=$out/lib/ghc/lib/package.conf.d recache
-    '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    # Sanity check, can ghc create executables?
-    cd $TMP
-    mkdir test-ghc; cd test-ghc
-    cat > main.hs << EOF
-      {-# LANGUAGE TemplateHaskell #-}
-      module Main where
-      main = putStrLn \$([|"yes"|])
-    EOF
-    env -i $out/bin/ghc --make main.hs || exit 1
-    echo compilation ok
-    [ $(./main) == "yes" ]
-  '';
-
-  passthru = {
-    targetPrefix = "";
-    enableShared = true;
-
-    inherit llvmPackages;
-
-    # Our Cabal compiler name
-    haskellCompilerName = "ghc-${version}";
-
-    # Normal GHC derivations expose the hadrian derivation used to build them
-    # here. In the case of debs we just make sure that the attribute exists,
-    # as it is used for checking if a GHC derivation has been built with hadrian.
-    hadrian = null;
-  };
-
-  meta = {
-    homepage = "http://haskell.org/ghc";
-    description = "Glasgow Haskell Compiler";
-    license = lib.licenses.bsd3;
-    platforms = builtins.attrNames ghcDebs;
-    maintainers = [
-      # powerpc64-linux
-      lib.maintainers.OPNA2608
-      # riscv64-linux
-      lib.maintainers.liberodark
-    ];
-    teams = [
-      lib.teams.haskell
-      # loongarch64-linux
-      lib.teams.loongarch64
-    ];
-  };
-})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 015c51be1107..21a2d29b006e 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -14,7 +14,6 @@ let
     "native-bignum"
     # Binary GHCs
     "ghc902Binary"
-    "ghc966DebianBinary"
     "ghc984Binary"
     "ghc9103DebianBinary"
   ];
@@ -100,10 +99,6 @@ in
         inherit llvmPackages;
       };
 
-      ghc966DebianBinary = callPackage ../development/compilers/ghc/9.6.6-debian-binary.nix {
-        inherit llvmPackages;
-      };
-
       ghc984Binary = callPackage ../development/compilers/ghc/9.8.4-binary.nix { };
 
       ghc9103DebianBinary = callPackage ../development/compilers/ghc/9.10.3-debian-binary.nix {
@@ -120,41 +115,13 @@ in
         inherit buildTargetLlvmPackages llvmPackages;
       };
       ghc967 = callPackage ../development/compilers/ghc/9.6.7.nix {
-        bootPkgs =
-          if
-            stdenv.buildPlatform.isPower64
-            && stdenv.buildPlatform.isBigEndian
-            && pkgs.stdenv.hostPlatform.isAbiElfv1
-          then
-            # No bindist, "borrowing" the GHC from Debian
-            bb.packages.ghc966DebianBinary
-          else if stdenv.buildPlatform.isRiscV64 then
-            bb.packages.ghc966DebianBinary
-          else if stdenv.buildPlatform.isLoongArch64 then
-            bb.packages.ghc966DebianBinary
-          else
-            bb.packages.ghc948;
+        bootPkgs = bb.packages.ghc948;
         inherit (buildPackages.python3Packages) sphinx;
         inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
         inherit buildTargetLlvmPackages llvmPackages;
       };
       ghc984 = callPackage ../development/compilers/ghc/9.8.4.nix {
-        bootPkgs =
-          if
-            stdenv.buildPlatform.isPower64
-            && stdenv.buildPlatform.isBigEndian
-            && pkgs.stdenv.hostPlatform.isAbiElfv1
-          then
-            # No bindist, "borrowing" the GHC from Debian
-            bb.packages.ghc966DebianBinary
-          else if stdenv.buildPlatform.isRiscV64 then
-            bb.packages.ghc966DebianBinary
-          else if stdenv.buildPlatform.isLoongArch64 then
-            bb.packages.ghc966DebianBinary
-          else if stdenv.buildPlatform.isi686 then
-            bb.packages.ghc948
-          else
-            bb.packages.ghc984Binary;
+        bootPkgs = if stdenv.buildPlatform.isi686 then bb.packages.ghc948 else bb.packages.ghc984Binary;
         inherit (buildPackages.python3Packages) sphinx;
         inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
         inherit buildTargetLlvmPackages llvmPackages;
@@ -253,12 +220,6 @@ in
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.0.x.nix { };
         packageSetConfig = bootstrapPackageSet;
       };
-      ghc966DebianBinary = callPackage ../development/haskell-modules {
-        buildHaskellPackages = bh.packages.ghc966DebianBinary;
-        ghc = bh.compiler.ghc966DebianBinary;
-        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.6.x.nix { };
-        packageSetConfig = bootstrapPackageSet;
-      };
       ghc984Binary = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghc984Binary;
         ghc = bh.compiler.ghc984Binary;
