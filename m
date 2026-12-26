From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nss: use finalAttrs
Date: Sat, 26 Dec 2026 22:13:34 +0000
Message-ID: <607792.patch.13dfdde64bce@nixpkgs.nixlore.dev>
In-Reply-To: <607792@nixpkgs.nixlore.dev>
References: <607792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607792/commits/13dfdde64bce9d79009a7413c2911886484faf81
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nss/generic.nix | 454 +++++++++++----------
 1 file changed, 228 insertions(+), 226 deletions(-)

diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
index cff8e92220fe..1f91f4f38682 100644
--- a/pkgs/development/libraries/nss/generic.nix
+++ b/pkgs/development/libraries/nss/generic.nix
@@ -27,261 +27,263 @@
   nix-update-script,
   testers,
 }:
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    underscoreVersion = lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version;
+    pre_3_135 = lib.versionOlder finalAttrs.version "3.135";
+  in
+  {
+    pname = "nss";
+    inherit version;
 
-let
-  underscoreVersion = lib.replaceStrings [ "." ] [ "_" ] version;
-  pre_3_135 = lib.versionOlder version "3.135";
-in
-stdenv.mkDerivation rec {
-  pname = "nss";
-  inherit version;
+    src = fetchFromGitHub {
+      owner = "mozilla";
+      repo = "nss";
+      rev = "NSS_${underscoreVersion}_RTM";
+      inherit hash;
+    };
 
-  src = fetchFromGitHub {
-    owner = "mozilla";
-    repo = "nss";
-    rev = "NSS_${lib.replaceStrings [ "." ] [ "_" ] version}_RTM";
-    inherit hash;
-  };
+    depsBuildBuild = [ buildPackages.stdenv.cc ];
 
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
+    nativeBuildInputs = [
+      perl
+      ninja
+      (buildPackages.python3.withPackages (ps: with ps; [ gyp ]))
+      installShellFiles
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      cctools
+      fixDarwinDylibNames
+    ];
 
-  nativeBuildInputs = [
-    perl
-    ninja
-    (buildPackages.python3.withPackages (ps: with ps; [ gyp ]))
-    installShellFiles
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    cctools
-    fixDarwinDylibNames
-  ];
+    buildInputs = [
+      zlib
+      sqlite
+    ];
 
-  buildInputs = [
-    zlib
-    sqlite
-  ];
+    propagatedBuildInputs = [ nspr ];
 
-  propagatedBuildInputs = [ nspr ];
+    strictDeps = true;
+
+    patches = [
+      # Based on http://patch-tracker.debian.org/patch/series/dl/nss/2:3.15.4-1/85_security_load.patch
+      ./85_security_load_3.85+.patch
+      ./fix-cross-compilation.patch
+    ];
 
-  strictDeps = true;
+    postPatch = ''
+      patchShebangs .
 
-  patches = [
-    # Based on http://patch-tracker.debian.org/patch/series/dl/nss/2:3.15.4-1/85_security_load.patch
-    ./85_security_load_3.85+.patch
-    ./fix-cross-compilation.patch
-  ];
+      for f in coreconf/config.gypi build.sh; do
+        substituteInPlace "$f" --replace-fail "/usr/bin/env" "${buildPackages.coreutils}/bin/env"
+      done
 
-  postPatch = ''
-    patchShebangs .
+      substituteInPlace coreconf/config.gypi --replace-fail "/usr/bin/grep" "${buildPackages.coreutils}/bin/env grep"
+    ''
+    + lib.optionalString (lib.versionAtLeast finalAttrs.version "3.129") ''
+      substituteInPlace build.sh --replace-fail "\$obj_dir/lib/pkgconfig/nspr.pc" "${nspr.dev}/lib/pkgconfig/nspr.pc"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace coreconf/Darwin.mk --replace-fail '@executable_path/$(notdir $@)' "$out/lib/\$(notdir \$@)"
+      substituteInPlace coreconf/config.gypi --replace-fail "'DYLIB_INSTALL_NAME_BASE': '@executable_path'" "'DYLIB_INSTALL_NAME_BASE': '$out/lib'"
+    '';
 
-    for f in coreconf/config.gypi build.sh; do
-      substituteInPlace "$f" --replace-fail "/usr/bin/env" "${buildPackages.coreutils}/bin/env"
-    done
+    outputs = [
+      "out"
+      "dev"
+      "tools"
+      "man"
+    ];
 
-    substituteInPlace coreconf/config.gypi --replace-fail "/usr/bin/grep" "${buildPackages.coreutils}/bin/env grep"
-  ''
-  + lib.optionalString (lib.versionAtLeast version "3.129") ''
-    substituteInPlace build.sh --replace-fail "\$obj_dir/lib/pkgconfig/nspr.pc" "${nspr.dev}/lib/pkgconfig/nspr.pc"
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace coreconf/Darwin.mk --replace-fail '@executable_path/$(notdir $@)' "$out/lib/\$(notdir \$@)"
-    substituteInPlace coreconf/config.gypi --replace-fail "'DYLIB_INSTALL_NAME_BASE': '@executable_path'" "'DYLIB_INSTALL_NAME_BASE': '$out/lib'"
-  '';
+    buildPhase =
+      let
+        getArch =
+          platform:
+          if platform.isx86_64 then
+            "x64"
+          else if platform.isx86_32 then
+            "ia32"
+          else if platform.isAarch32 then
+            "arm"
+          else if platform.isAarch64 then
+            "arm64"
+          else if platform.isPower && platform.is64bit then
+            (if platform.isLittleEndian then "ppc64le" else "ppc64")
+          else
+            platform.parsed.cpu.name;
+        # yes, this is correct. nixpkgs uses "host" for the platform the binary will run on whereas nss uses "host" for the platform that the build is running on
+        target = getArch stdenv.hostPlatform;
+        target_system = stdenv.hostPlatform.uname.system;
+        host = getArch stdenv.buildPlatform;
+        targetIsPpc64le = stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isLittleEndian;
 
-  outputs = [
-    "out"
-    "dev"
-    "tools"
-    "man"
-  ];
+        buildFlags = [
+          "-v"
+          "--opt"
+          "--with-nspr=${nspr.dev}/include:${nspr.out}/lib"
+          "--system-sqlite"
+          "--enable-legacy-db"
+          "--target ${target}"
+          "-Dhost_arch=${host}"
+          "-Duse_system_zlib=1"
+          "--enable-libpkix"
+          "-j"
+          "$NIX_BUILD_CORES"
+        ]
+        ++ lib.optional enableFIPS "--enable-fips"
+        ++ lib.optional stdenv.hostPlatform.isDarwin "--clang"
+        ++ lib.optionals (target_system != stdenv.buildPlatform.uname.system) [
+          "-DOS=${target_system}"
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isPower [
+          "-Ddisable_altivec=${if targetIsPpc64le then "0" else "1"}"
+          "-Ddisable_crypto_vsx=${if targetIsPpc64le then "0" else "1"}"
+        ]
+        ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+          "--disable-tests"
+        ];
+      in
+      ''
+        runHook preBuild
 
-  buildPhase =
-    let
-      getArch =
-        platform:
-        if platform.isx86_64 then
-          "x64"
-        else if platform.isx86_32 then
-          "ia32"
-        else if platform.isAarch32 then
-          "arm"
-        else if platform.isAarch64 then
-          "arm64"
-        else if platform.isPower && platform.is64bit then
-          (if platform.isLittleEndian then "ppc64le" else "ppc64")
-        else
-          platform.parsed.cpu.name;
-      # yes, this is correct. nixpkgs uses "host" for the platform the binary will run on whereas nss uses "host" for the platform that the build is running on
-      target = getArch stdenv.hostPlatform;
-      target_system = stdenv.hostPlatform.uname.system;
-      host = getArch stdenv.buildPlatform;
-      targetIsPpc64le = stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isLittleEndian;
+        sed -i 's|nss_dist_dir="$dist_dir"|nss_dist_dir="'$out'"|;s|nss_dist_obj_dir="$obj_dir"|nss_dist_obj_dir="'$out'"|' build.sh
+        ./build.sh ${lib.concatStringsSep " " buildFlags}
 
-      buildFlags = [
-        "-v"
-        "--opt"
-        "--with-nspr=${nspr.dev}/include:${nspr.out}/lib"
-        "--system-sqlite"
-        "--enable-legacy-db"
-        "--target ${target}"
-        "-Dhost_arch=${host}"
-        "-Duse_system_zlib=1"
-        "--enable-libpkix"
-        "-j"
-        "$NIX_BUILD_CORES"
+        runHook postBuild
+      '';
+
+    env.NIX_CFLAGS_COMPILE = toString (
+      [
+        "-Wno-error"
+        "-DNIX_NSS_LIBDIR=\"${placeholder "out"}/lib/\""
       ]
-      ++ lib.optional enableFIPS "--enable-fips"
-      ++ lib.optional stdenv.hostPlatform.isDarwin "--clang"
-      ++ lib.optionals (target_system != stdenv.buildPlatform.uname.system) [
-        "-DOS=${target_system}"
+      ++ lib.optionals stdenv.hostPlatform.is64bit [
+        "-DNSS_USE_64=1"
       ]
-      ++ lib.optionals stdenv.hostPlatform.isPower [
-        "-Ddisable_altivec=${if targetIsPpc64le then "0" else "1"}"
-        "-Ddisable_crypto_vsx=${if targetIsPpc64le then "0" else "1"}"
+      ++ lib.optionals stdenv.hostPlatform.isILP32 [
+        "-DNS_PTR_LE_32=1" # See RNG_RandomUpdate() in drdbg.c
       ]
-      ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-        "--disable-tests"
-      ];
-    in
-    ''
-      runHook preBuild
-
-      sed -i 's|nss_dist_dir="$dist_dir"|nss_dist_dir="'$out'"|;s|nss_dist_obj_dir="$obj_dir"|nss_dist_obj_dir="'$out'"|' build.sh
-      ./build.sh ${lib.concatStringsSep " " buildFlags}
-
-      runHook postBuild
-    '';
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    [
-      "-Wno-error"
-      "-DNIX_NSS_LIBDIR=\"${placeholder "out"}/lib/\""
-    ]
-    ++ lib.optionals stdenv.hostPlatform.is64bit [
-      "-DNSS_USE_64=1"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isILP32 [
-      "-DNS_PTR_LE_32=1" # See RNG_RandomUpdate() in drdbg.c
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
-      "-D_XOPEN_SOURCE=700"
-      "-D__BSD_VISIBLE"
-      # uses compiler intrinsics gated behind runtime checks for cpu feature flags
-      "-mavx2"
-      "-maes"
-      "-mpclmul"
-    ]
-  );
+      ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+        "-D_XOPEN_SOURCE=700"
+        "-D__BSD_VISIBLE"
+        # uses compiler intrinsics gated behind runtime checks for cpu feature flags
+        "-mavx2"
+        "-maes"
+        "-mpclmul"
+      ]
+    );
 
-  installPhase = ''
-    runHook preInstall
+    installPhase = ''
+      runHook preInstall
 
-  ''
-  + lib.optionalString pre_3_135 ''
-    rm -rf $out/private
-  ''
-  + ''
-    find $out -name "*.TOC" -delete
-    mv ${if pre_3_135 then "$out" else "../dist"}/public $out/include
+    ''
+    + lib.optionalString pre_3_135 ''
+      rm -rf $out/private
+    ''
+    + ''
+      find $out -name "*.TOC" -delete
+      mv ${if pre_3_135 then "$out" else "../dist"}/public $out/include
 
-    ln -s lib $out/lib64
+      ln -s lib $out/lib64
 
-    # Upstream issue: https://bugzilla.mozilla.org/show_bug.cgi?id=530672
-    # https://gitweb.gentoo.org/repo/gentoo.git/plain/dev-libs/nss/files/nss-3.32-gentoo-fixups.patch?id=af1acce6c6d2c3adb17689261dfe2c2b6771ab8a
-    NSS_MAJOR_VERSION=`grep "NSS_VMAJOR" lib/nss/nss.h | awk '{print $3}'`
-    NSS_MINOR_VERSION=`grep "NSS_VMINOR" lib/nss/nss.h | awk '{print $3}'`
-    NSS_PATCH_VERSION=`grep "NSS_VPATCH" lib/nss/nss.h | awk '{print $3}'`
-    PREFIX="$out"
+      # Upstream issue: https://bugzilla.mozilla.org/show_bug.cgi?id=530672
+      # https://gitweb.gentoo.org/repo/gentoo.git/plain/dev-libs/nss/files/nss-3.32-gentoo-fixups.patch?id=af1acce6c6d2c3adb17689261dfe2c2b6771ab8a
+      NSS_MAJOR_VERSION=`grep "NSS_VMAJOR" lib/nss/nss.h | awk '{print $3}'`
+      NSS_MINOR_VERSION=`grep "NSS_VMINOR" lib/nss/nss.h | awk '{print $3}'`
+      NSS_PATCH_VERSION=`grep "NSS_VPATCH" lib/nss/nss.h | awk '{print $3}'`
+      PREFIX="$out"
 
-    mkdir -p $out/lib/pkgconfig
-    sed -e "s,%prefix%,$PREFIX," \
-        -e "s,%exec_prefix%,$PREFIX," \
-        -e "s,%libdir%,$PREFIX/lib64," \
-        -e "s,%includedir%,$dev/include/nss," \
-        -e "s,%NSS_VERSION%,$NSS_MAJOR_VERSION.$NSS_MINOR_VERSION.$NSS_PATCH_VERSION,g" \
-        -e "s,%NSPR_VERSION%,4.16,g" \
-        pkg/pkg-config/nss.pc.in > $out/lib/pkgconfig/nss.pc
-    chmod 0644 $out/lib/pkgconfig/nss.pc
+      mkdir -p $out/lib/pkgconfig
+      sed -e "s,%prefix%,$PREFIX," \
+          -e "s,%exec_prefix%,$PREFIX," \
+          -e "s,%libdir%,$PREFIX/lib64," \
+          -e "s,%includedir%,$dev/include/nss," \
+          -e "s,%NSS_VERSION%,$NSS_MAJOR_VERSION.$NSS_MINOR_VERSION.$NSS_PATCH_VERSION,g" \
+          -e "s,%NSPR_VERSION%,4.16,g" \
+          pkg/pkg-config/nss.pc.in > $out/lib/pkgconfig/nss.pc
+      chmod 0644 $out/lib/pkgconfig/nss.pc
 
-    sed -e "s,@prefix@,$PREFIX," \
-        -e "s,@MOD_MAJOR_VERSION@,$NSS_MAJOR_VERSION," \
-        -e "s,@MOD_MINOR_VERSION@,$NSS_MINOR_VERSION," \
-        -e "s,@MOD_PATCH_VERSION@,$NSS_PATCH_VERSION," \
-        pkg/pkg-config/nss-config.in > $out/bin/nss-config
-    chmod 0755 $out/bin/nss-config
+      sed -e "s,@prefix@,$PREFIX," \
+          -e "s,@MOD_MAJOR_VERSION@,$NSS_MAJOR_VERSION," \
+          -e "s,@MOD_MINOR_VERSION@,$NSS_MINOR_VERSION," \
+          -e "s,@MOD_PATCH_VERSION@,$NSS_PATCH_VERSION," \
+          pkg/pkg-config/nss-config.in > $out/bin/nss-config
+      chmod 0755 $out/bin/nss-config
 
-    installManPage doc/nroff/*
-  '';
+      installManPage doc/nroff/*
+    '';
 
-  postInstall = lib.optionalString useP11kit ''
-    # Replace built-in trust with p11-kit connection
-    ln -sf ${p11-kit}/lib/pkcs11/p11-kit-trust${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libnssckbi${stdenv.hostPlatform.extensions.sharedLibrary}
-  '';
+    postInstall = lib.optionalString useP11kit ''
+      # Replace built-in trust with p11-kit connection
+      ln -sf ${p11-kit}/lib/pkcs11/p11-kit-trust${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libnssckbi${stdenv.hostPlatform.extensions.sharedLibrary}
+    '';
 
-  postFixup =
-    let
-      isCross = stdenv.hostPlatform != stdenv.buildPlatform;
-      nss = if isCross then buildPackages.nss.tools else "$out";
-    in
-    (lib.optionalString enableFIPS (
-      ''
-        for libname in freebl3 nssdbm3 softokn3
-        do libfile="$out/lib/lib$libname${stdenv.hostPlatform.extensions.sharedLibrary}"''
-      + (
-        if stdenv.hostPlatform.isDarwin then
-          ''
-            DYLD_LIBRARY_PATH=$out/lib:${nspr.out}/lib \
-          ''
-        else
-          ''
-            LD_LIBRARY_PATH=$out/lib:${nspr.out}/lib \
-          ''
-      )
+    postFixup =
+      let
+        isCross = stdenv.hostPlatform != stdenv.buildPlatform;
+        nss = if isCross then buildPackages.nss.tools else "$out";
+      in
+      (lib.optionalString enableFIPS (
+        ''
+          for libname in freebl3 nssdbm3 softokn3
+          do libfile="$out/lib/lib$libname${stdenv.hostPlatform.extensions.sharedLibrary}"''
+        + (
+          if stdenv.hostPlatform.isDarwin then
+            ''
+              DYLD_LIBRARY_PATH=$out/lib:${nspr.out}/lib \
+            ''
+          else
+            ''
+              LD_LIBRARY_PATH=$out/lib:${nspr.out}/lib \
+            ''
+        )
+        + ''
+              ${nss}/bin/shlibsign -v -i "$libfile"
+          done
+        ''
+      ))
       + ''
-            ${nss}/bin/shlibsign -v -i "$libfile"
-        done
-      ''
-    ))
-    + ''
-      moveToOutput bin "$tools"
-      moveToOutput bin/nss-config "$dev"
-      moveToOutput lib/libcrmf.a "$dev" # needed by firefox, for example
-      rm -f "$out"/lib/*.a
+        moveToOutput bin "$tools"
+        moveToOutput bin/nss-config "$dev"
+        moveToOutput lib/libcrmf.a "$dev" # needed by firefox, for example
+        rm -f "$out"/lib/*.a
 
-      runHook postInstall
-    '';
+        runHook postInstall
+      '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--override-filename"
-      "pkgs/development/libraries/nss/${filename}"
-      "--version-regex"
-      versionRegex
-    ];
-  };
+    passthru.updateScript = nix-update-script {
+      extraArgs = [
+        "--override-filename"
+        "pkgs/development/libraries/nss/${filename}"
+        "--version-regex"
+        versionRegex
+      ];
+    };
 
-  passthru.tests = {
-    pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
-  }
-  // lib.optionalAttrs (lib.versionOlder version nss_latest.version) {
-    inherit (nixosTests) firefox-esr;
-  }
-  // lib.optionalAttrs (lib.versionAtLeast version nss_latest.version) {
-    inherit (nixosTests) firefox;
-  };
+    passthru.tests = {
+      pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+    }
+    // lib.optionalAttrs (lib.versionOlder finalAttrs.version nss_latest.version) {
+      inherit (nixosTests) firefox-esr;
+    }
+    // lib.optionalAttrs (lib.versionAtLeast finalAttrs.version nss_latest.version) {
+      inherit (nixosTests) firefox;
+    };
 
-  __structuredAttrs = true;
+    __structuredAttrs = true;
 
-  meta = {
-    homepage = "https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSS";
-    description = "Set of libraries for development of security-enabled client and server applications";
-    changelog = "https://github.com/mozilla/nss/blob/master/doc/src/releases/nss_${underscoreVersion}.md";
-    maintainers = with lib.maintainers; [
-      hexa
-      ajs124
-    ];
-    license = lib.licenses.mpl20;
-    platforms = lib.platforms.all;
-    pkgConfigModules = [ "nss" ];
-  };
-}
+    meta = {
+      homepage = "https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSS";
+      description = "Set of libraries for development of security-enabled client and server applications";
+      changelog = "https://github.com/mozilla/nss/blob/master/doc/src/releases/nss_${underscoreVersion}.md";
+      maintainers = with lib.maintainers; [
+        hexa
+        ajs124
+      ];
+      license = lib.licenses.mpl20;
+      platforms = lib.platforms.all;
+      pkgConfigModules = [ "nss" ];
+    };
+  }
+)
