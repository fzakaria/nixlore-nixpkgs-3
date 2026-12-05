From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] mcst.lcc: fix c++ compilation a second time
Date: Sat, 05 Dec 2026 09:45:06 +0000
Message-ID: <597868.patch.020471c9b13c@nixpkgs.nixlore.dev>
In-Reply-To: <597868@nixpkgs.nixlore.dev>
References: <597868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597868/commits/020471c9b13cfd78476e6081c753b9afed3d1546
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205094506.BLauLkeH_zJVZbfJ05iiChBnPFmumrE7E7XMYk7-oyo@z>

---
 pkgs/development/mcst/lcc/default.nix | 75 +++++++--------------------
 1 file changed, 18 insertions(+), 57 deletions(-)

diff --git a/pkgs/development/mcst/lcc/default.nix b/pkgs/development/mcst/lcc/default.nix
index be3c4cd8910f..01479debbe05 100644
--- a/pkgs/development/mcst/lcc/default.nix
+++ b/pkgs/development/mcst/lcc/default.nix
@@ -284,7 +284,6 @@ let
     outputs = [
       "out"
       "lib"
-      "libcxx"
     ];
 
     patches = [
@@ -306,13 +305,14 @@ let
       let
         argsCommon =
           "INSTALL_DIR_LIB=$lib/lib "
+          + "J=$NIX_BUILD_CORES "
           + "LCC=${lcc-bootstrap}/bin/e2k-unknown-linux-gnu-lcc "
           + "LXX=${lcc-bootstrap}/bin/e2k-unknown-linux-gnu-l++ "
           + "CPP=${lcc-bootstrap}/bin/e2k-unknown-linux-gnu-cpp "
           + "LD=${lcc-bootstrap}/bin/e2k-unknown-linux-gnu-ld "
           + ''CFLAGS="-Wno-bad-macro-redef" CXXFLAGS="-Wno-bad-macro-redef"'';
         args = "${argsCommon} INSTALL_DIR_INCLUDE=$out/include";
-        argsCxx = "${argsCommon} INSTALL_DIR_INCLUDE=$libcxx/include";
+        argsCxx = "${argsCommon} INSTALL_DIR_INCLUDE=$out/include/c++/11";
       in
       /* bash */ ''
         # To add always-present options to the compiler passed
@@ -323,30 +323,16 @@ let
           --replace-fail "/bin/bash" "${runtimeShell}"
 
         mkdir -p $out/lib
-
-        for step in \
-          "lib/compiler_rt-11.1.0/build.sh ${args}" \
-          "lib/GNU/build_libgcc.sh STAGE=1 ${args}" \
-          "lib/GNU/build_libgcc.sh STAGE=2 ${args}" \
-          "lib/GNU/build_libgcc.sh STAGE=3 ${args}" \
-          "lib/GNU/build_libquadmath.sh ${args}" \
-          "lib/GNU/build_libstdc++.sh ${argsCxx}"; do
-          bash $step
-          rm -rf TMP-INSTALL _log build
-        done
-
-        mkdir -p $libcxx/nix-support
-
-        echo "-isystem $libcxx/include -isystem $libcxx/include/e2k-mcst-linux-gnu/ptr64" > $libcxx/nix-support/libcxx-cxxflags
-        echo "-L$lib/lib -rpath $lib/lib -lstdc++" > $libcxx/nix-support/libcxx-ldflags
+        mkdir -p $out/include/c++/11
+
+        bash lib/compiler_rt-11.1.0/build.sh ${args}
+        bash lib/GNU/build_libgcc.sh STAGE=1 ${args}
+        bash lib/GNU/build_libgcc.sh STAGE=2 ${args}
+        bash lib/GNU/build_libgcc.sh STAGE=3 ${args}
+        bash lib/GNU/build_libquadmath.sh ${args}
+        bash lib/GNU/build_libstdc++.sh ${argsCxx}
       '';
 
-    # HACK to stop fixupPhase from messing
-    # with my precious include/
-    preFixup = ''
-      moveToOutput() { :; }
-    '';
-
     meta = with lib; {
       homepage = "https://dev.mcst.ru/";
       description = "Elbrus libraries for ${sources.archName}";
@@ -363,35 +349,6 @@ let
     };
   };
 
-  # Here we include lcc-libs, but it is still "unwrapped"
-  # as it doesn't have the bintools or glibc
-  lcc-unwrapped = symlinkJoin {
-    name = "mcst-lcc";
-    paths = [ lcc-base ];
-    nativeBuildInputs = [ makeWrapper ];
-    postBuild = ''
-      wrapProgram $out/bin/l++ \
-        --add-flags "-L${lcc-libs.lib}/lib/" \
-        --add-flags "-isystem ${lcc-libs}/include/" \
-        --add-flags "-isystem ${lcc-libs}/include/e2k-mcst-linux-gnu/ptr64/" \
-        --add-flags "-isystem ${lcc-libs.libcxx}/include/" \
-        --add-flags "-isystem ${lcc-libs.libcxx}/include/e2k-mcst-linux-gnu/ptr64/"
-
-      for prog in $out/bin/{lcc,cpp,lfortran}; do
-        wrapProgram $prog \
-          --add-flags "-L${lcc-libs.lib}/lib/" \
-          --add-flags "-isystem ${lcc-libs}/include/" \
-          --add-flags "-isystem ${lcc-libs}/include/e2k-mcst-linux-gnu/ptr64/"
-      done
-    '';
-    passthru = {
-      hardeningUnsupportedFlags = lcc-base.hardeningUnsupportedFlags;
-      targetPrefix = lcc-base.targetPrefix;
-      isGNU = lcc-base.isGNU;
-    };
-    meta = lcc-base.meta;
-  };
-
   libc = mcst.glibc;
 
   bintools = wrapBintoolsWith {
@@ -402,11 +359,16 @@ let
   lcc =
     (wrapCCWith {
       inherit bintools libc;
-      cc = lcc-unwrapped;
-      libcxx = lcc-libs.libcxx;
+      cc = lcc-base;
+      libcxx = lcc-libs;
       extraBuildCommands = ''
         echo "-B ${bintools}/bin/e2k-unknown-linux-gnu-" >> $out/nix-support/cc-cflags
-        echo "-L${lcc-libs.lib}/lib -rpath ${lcc-libs.lib}/lib" >> $out/nix-support/cc-ldflags
+        echo "-isystem ${lcc-libs}/include -isystem ${lcc-libs}/include/e2k-mcst-linux-gnu/ptr64" >> $out/nix-support/cc-cflags
+
+        echo "-isystem ${lcc-libs}/include/c++/11 -isystem ${lcc-libs}/include/c++/11/e2k-mcst-linux-gnu/ptr64" >> $out/nix-support/libcxx-cxxflags
+
+        echo "-L${lcc-libs.lib}/lib" >> $out/nix-support/cc-ldflags
+        echo "-L${lcc-libs.lib}/lib -lstdc++" >> $out/nix-support/libcxx-ldflags
 
         wrapProgram $out/bin/e2k-unknown-linux-gnu-cpp \
           --add-flags -E
@@ -424,7 +386,6 @@ in
     bintools-bootstrap
     lcc-bootstrap
     lcc-libs
-    lcc-unwrapped
     bintools
     lcc
     ;
