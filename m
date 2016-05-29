From: "Aneesh Agrawal" <aneeshusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: stdenv: deprecate passing a string for configureFlags
Date: Sun, 29 May 2016 09:13:00 +0000
Message-ID: <15799.patch.9e7f6292ae34@nixpkgs.nixlore.dev>
In-Reply-To: <15799@nixpkgs.nixlore.dev>
References: <15799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15799/commits/9e7f6292ae3475d7bf3b99ee0da3b79404a35318
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, configureFlags can be passed as a string or a list.
Passing a string works OK for small cases but it becomes hard to manage
interspersing spaces between the flags with many options, and doesn't
match the semantics of each flag being a separate item.
Passing a list (of strings) is a better fit for the type of data, but
it currently relies on Nix's regular conversion to an environment
variable, which simply concatenates the contents with spaces.
This breaks if any of the configure flags themselves contain spaces.
configureFlagsArray was added as a way to get around this limitation,
but is unsatisfactory to use because items must be appended via bash
in a preConfigure hook.

So, update configureFlags to be more ergonomic:
  - Deprecate passing a string for configureFlags (require a list),
    and include helpful trace/abort messages.
  - Pass the list to the builder in a smarter way: instead of relying
    on Nix's conversion to a string, perform our own conversion by
    interspersing tabs. Tabs should be fairly rare in configureFlags;
    in case a literal tab needs to be passed, it must be given extra
    escapes:
    configureFlags = [ "--with-some-arg-with-a-\\\t-character" ]
    (The only alternative would require usage of eval.)
    This also fixes passing flags that contain spaces.
  - Make the list available during preConfigure as a bash array, so any
    dynamic modifications to the configure flags can be done there.

There are roughly 1500 uses of configureFlags at present, which is too
many to change all at one time, and it is a commonly used flag (e.g.
in packages outside of nixpkgs). So, use a generous deprecation
timetable: start warning in the next release (16.09), and convert to a
hard error in the release after that (17.03). Since we are mid-way
between releases, this gives 9 months and 1.5 releases for users to
upgrade; switching from strings to lists is not too hard.

These changes make also configureFlagsArray redundant. There are roughly
70 uses of configureFlagsArray at present, which is enough to remove all
at once (in a future patchset).

This is a WIP that I'm posting as an RFC; I've updated enough files
to be able to build bash successfully. More to come if this is
welcomed, but I'd like to get help with converting all the uses.
I'd also like to know which docs need to be updated.
---
 pkgs/development/compilers/gcc/5/default.nix  | 286 +++++++++---------
 .../development/interpreters/perl/default.nix |  11 +-
 pkgs/development/libraries/acl/default.nix    |  11 +-
 pkgs/development/libraries/attr/default.nix   |  10 +-
 .../libraries/freetype/default.nix            |   2 +-
 pkgs/development/libraries/gmp/4.3.2.nix      |   8 +-
 pkgs/development/libraries/icu/default.nix    |   4 +-
 pkgs/development/tools/misc/gnum4/default.nix |   2 +-
 pkgs/shells/bash/default.nix                  |  22 +-
 pkgs/stdenv/adapters.nix                      |  11 +-
 pkgs/stdenv/generic/default.nix               |  14 +-
 pkgs/stdenv/generic/setup.sh                  |  14 +-
 pkgs/tools/misc/coreutils/default.nix         |   2 +-
 pkgs/tools/text/groff/default.nix             |   2 +-
 14 files changed, 211 insertions(+), 188 deletions(-)

diff --git a/pkgs/development/compilers/gcc/5/default.nix b/pkgs/development/compilers/gcc/5/default.nix
index 9e0220ffc728..70e634d49f3b 100644
--- a/pkgs/development/compilers/gcc/5/default.nix
+++ b/pkgs/development/compilers/gcc/5/default.nix
@@ -105,19 +105,14 @@ let version = "5.3.0";
         gccFpu = stdenv.platform.gcc.fpu or null;
         gccFloat = stdenv.platform.gcc.float or null;
         gccMode = stdenv.platform.gcc.mode or null;
-        withArch = if gccArch != null then " --with-arch=${gccArch}" else "";
-        withCpu = if gccCpu != null then " --with-cpu=${gccCpu}" else "";
-        withAbi = if gccAbi != null then " --with-abi=${gccAbi}" else "";
-        withFpu = if gccFpu != null then " --with-fpu=${gccFpu}" else "";
-        withFloat = if gccFloat != null then " --with-float=${gccFloat}" else "";
-        withMode = if gccMode != null then " --with-mode=${gccMode}" else "";
-      in
-        withArch +
-        withCpu +
-        withAbi +
-        withFpu +
-        withFloat +
-        withMode;
+      in []
+        ++ optional (gccArch != null) "--with-arch=${gccArch}"
+        ++ optional (gccCpu != null) "--with-cpu=${gccCpu}"
+        ++ optional (gccAbi != null) "--with-abi=${gccAbi}"
+        ++ optional (gccFpu != null) "--with-fpu=${gccFpu}"
+        ++ optional (gccFloat != null) "--with-float=${gccFloat}"
+        ++ optional (gccMode != null) "--with-mode=${gccMode}"
+      ;
 
     /* Cross-gcc settings */
     crossMingw = cross != null && cross.libc == "msvcrt";
@@ -129,71 +124,69 @@ let version = "5.3.0";
         gccFpu = stdenv.cross.gcc.fpu or null;
         gccFloat = stdenv.cross.gcc.float or null;
         gccMode = stdenv.cross.gcc.mode or null;
-        withArch = if gccArch != null then " --with-arch=${gccArch}" else "";
-        withCpu = if gccCpu != null then " --with-cpu=${gccCpu}" else "";
-        withAbi = if gccAbi != null then " --with-abi=${gccAbi}" else "";
-        withFpu = if gccFpu != null then " --with-fpu=${gccFpu}" else "";
-        withFloat = if gccFloat != null then " --with-float=${gccFloat}" else "";
-        withMode = if gccMode != null then " --with-mode=${gccMode}" else "";
-      in
-        "--target=${cross.config}" +
-        withArch +
-        withCpu +
-        withAbi +
-        withFpu +
-        withFloat +
-        withMode +
-        (if crossMingw && crossStageStatic then
-          " --with-headers=${libcCross}/include" +
-          " --with-gcc" +
-          " --with-gnu-as" +
-          " --with-gnu-ld" +
-          " --with-gnu-ld" +
-          " --disable-shared" +
-          " --disable-nls" +
-          " --disable-debug" +
-          " --enable-sjlj-exceptions" +
-          " --enable-threads=win32" +
-          " --disable-win32-registry"
-          else if crossStageStatic then
-          " --disable-libssp --disable-nls" +
-          " --without-headers" +
-          " --disable-threads " +
-          " --disable-libgomp " +
-          " --disable-libquadmath" +
-          " --disable-shared" +
-          " --disable-libatomic " +  # libatomic requires libc
-          " --disable-decimal-float" # libdecnumber requires libc
-          else
-          (if crossDarwin then " --with-sysroot=${libcCross}/share/sysroot"
-           else                " --with-headers=${libcCross}/include") +
-          # Ensure that -print-prog-name is able to find the correct programs.
-          (stdenv.lib.optionalString (crossMingw || crossDarwin) (
-            " --with-as=${binutilsCross}/bin/${cross.config}-as" +
-            " --with-ld=${binutilsCross}/bin/${cross.config}-ld"
-          )) +
-          " --enable-__cxa_atexit" +
-          " --enable-long-long" +
-          (if crossMingw then
-            " --enable-threads=win32" +
-            " --enable-sjlj-exceptions" +
-            " --enable-hash-synchronization" +
-            " --disable-libssp" +
-            " --disable-nls" +
-            " --with-dwarf2" +
-            # I think noone uses shared gcc libs in mingw, so we better do the same.
-            # In any case, mingw32 g++ linking is broken by default with shared libs,
-            # unless adding "-lsupc++" to any linking command. I don't know why.
-            " --disable-shared" +
-            # To keep ABI compatibility with upstream mingw-w64
-            " --enable-fully-dynamic-string"
-            else (if cross.libc == "uclibc" then
-              # In uclibc cases, libgomp needs an additional '-ldl'
-              # and as I don't know how to pass it, I disable libgomp.
-              " --disable-libgomp" else "") +
-            " --enable-threads=posix" +
-            " --enable-nls" +
-            " --disable-decimal-float") # No final libdecnumber (it may work only in 386)
+      in [
+        "--target=${cross.config}"
+      ] ++ optional (gccArch != null) "--with-arch=${gccArch}"
+        ++ optional (gccCpu != null) "--with-cpu=${gccCpu}"
+        ++ optional (gccAbi != null) "--with-abi=${gccAbi}"
+        ++ optional (gccFpu != null) "--with-fpu=${gccFpu}"
+        ++ optional (gccFloat != null) "--with-float=${gccFloat}"
+        ++ optional (gccMode != null) "--with-mode=${gccMode}"
+        ++ (if crossMingw && crossStageStatic then [
+            "--with-headers=${libcCross}/include"
+            "--with-gcc"
+            "--with-gnu-as"
+            "--with-gnu-ld"
+            "--with-gnu-ld"
+            "--disable-shared"
+            "--disable-nls"
+            "--disable-debug"
+            "--enable-sjlj-exceptions"
+            "--enable-threads=win32"
+            "--disable-win32-registry"
+          ] else if crossStageStatic then [
+            "--disable-libssp"
+            "--disable-nls"
+            "--without-headers"
+            "--disable-threads "
+            "--disable-libgomp "
+            "--disable-libquadmath"
+            "--disable-shared"
+            "--disable-libatomic" # libatomic requires libc
+            "--disable-decimal-float" # libdecnumber requires libc
+          ] else [
+              "--enable-__cxa_atexit"
+              "--enable-long-long"
+            ] ++ (optionals (crossMingw || crossDarwin) [
+              "--with-as=${binutilsCross}/bin/${cross.config}-as"
+              "--with-ld=${binutilsCross}/bin/${cross.config}-ld"
+            ]) ++ (if crossDarwin
+              then [ "--with-sysroot=${libcCross}/share/sysroot" ]
+              else [ "--with-headers=${libcCross}/include" ]
+              # Ensure that -print-prog-name is able to find the correct programs.
+            ) ++ (if crossMingw then [
+                "--enable-threads=win32"
+                "--enable-sjlj-exceptions"
+                "--enable-hash-synchronization"
+                "--disable-libssp"
+                "--disable-nls"
+                "--with-dwarf2"
+                # I think noone uses shared gcc libs in mingw, so we better do the same.
+                # In any case, mingw32 g++ linking is broken by default with shared libs,
+                # unless adding "-lsupc++" to any linking command. I don't know why.
+                "--disable-shared"
+                # To keep ABI compatibility with upstream mingw-w64
+                "--enable-fully-dynamic-string"
+              ] else ([
+                "--enable-threads=posix"
+                "--enable-nls"
+                "--disable-decimal-float" # No final libdecnumber (it may work only in 386)
+              ] ++ (
+                # In uclibc cases, libgomp needs an additional '-ldl'
+                # and as I don't know how to pass it, I disable libgomp.
+                optional (cross.libc == "uclibc") "--disable-libgomp"
+              ))
+            )
           );
     stageNameAddon = if crossStageStatic then "-stage-static" else "-stage-final";
     crossNameAddon = if cross != null then "-${cross.config}" + stageNameAddon else "";
@@ -319,37 +312,18 @@ stdenv.mkDerivation ({
 
   dontDisableStatic = true;
 
-  configureFlags = "
-    ${if stdenv.isSunOS then
-      " --enable-long-long --enable-libssp --enable-threads=posix --disable-nls --enable-__cxa_atexit " +
-      # On Illumos/Solaris GNU as is preferred
-      " --with-gnu-as --without-gnu-ld "
-      else ""}
-    --enable-lto
-    ${if enableMultilib then "--enable-multilib --disable-libquadmath" else "--disable-multilib"}
-    ${if enableShared then "" else "--disable-shared"}
-    ${if enablePlugin then "--enable-plugin" else "--disable-plugin"}
-    ${optionalString (isl != null) "--with-isl=${isl}"}
-    ${if langJava then
-      "--with-ecj-jar=${javaEcj} " +
-
-      # Follow Sun's layout for the convenience of IcedTea/OpenJDK.  See
-      # <http://mail.openjdk.java.net/pipermail/distro-pkg-dev/2010-April/008888.html>.
-      "--enable-java-home --with-java-home=\${prefix}/lib/jvm/jre "
-      else ""}
-    ${if javaAwtGtk then "--enable-java-awt=gtk" else ""}
-    ${if langJava && javaAntlr != null then "--with-antlr-jar=${javaAntlr}" else ""}
-    --with-gmp=${gmp.dev}
-    --with-mpfr=${mpfr.dev}
-    --with-mpc=${libmpc}
-    ${if libelf != null then "--with-libelf=${libelf}" else ""}
-    --disable-libstdcxx-pch
-    --without-included-gettext
-    --with-system-zlib
-    --enable-static
-    --enable-languages=${
-      concatStrings (intersperse ","
-        (  optional langC        "c"
+  configureFlags = [
+    "--with-gmp=${gmp.dev}"
+    "--with-mpfr=${mpfr.dev}"
+    "--with-mpc=${libmpc}"
+    "--disable-libstdcxx-pch"
+    "--without-included-gettext"
+    "--with-system-zlib"
+    "--enable-static"
+    "--enable-lto"
+    (stdenv.lib.enableFeature enablePlugin "plugin")
+    "--enable-languages=${builtins.concatStringsSep "," ([]
+        ++ optional langC        "c"
         ++ optional langCC       "c++"
         ++ optional langFortran  "fortran"
         ++ optional langJava     "java"
@@ -359,18 +333,37 @@ stdenv.mkDerivation ({
         ++ optional langObjC     "objc"
         ++ optional langObjCpp   "obj-c++"
         ++ optionals crossDarwin [ "objc" "obj-c++" ]
-        )
-      )
-    }
-    ${if (stdenv ? glibc && cross == null)
-      then " --with-native-system-header-dir=${stdenv.glibc.dev}/include"
-      else ""}
-    ${if langAda then " --enable-libada" else ""}
-    ${if cross == null && stdenv.isi686 then "--with-arch=i686" else ""}
-    ${if cross != null then crossConfigureFlags else ""}
-    ${if !bootstrap then "--disable-bootstrap" else ""}
-    ${if cross == null then platformFlags else ""}
-  ";
+    )}"
+  ] ++ optional (!enableShared) "--disable-shared"
+    ++ optional (isl != null) "--with-isl=${isl}"
+    ++ optional (langJava && javaAntlr != null) "--with-antlr-jar=${javaAntlr}"
+    ++ optional (libelf != null) "--with-libelf=${libelf}"
+    ++ optional (stdenv ? glibc && cross == null) "--with-native-system-header-dir=${stdenv.glibc.dev}/include"
+    ++ optional langAda "--enable-libada"
+    ++ optional (cross == null && stdenv.isi686) "--with-arch=i686"
+    ++ optional (!bootstrap) "--disable-bootstrap"
+    ++ optional javaAwtGtk "--enable-java-awt=gtk"
+    ++ (optionals (cross != null) crossConfigureFlags)
+    ++ (optionals (cross == null) platformFlags)
+    ++ (if enableMultilib
+    then [ "--enable-multilib" "--disable-libquadmath" ]
+    else [ "--disable-multilib" ]
+  ) ++ (optionals langJava [
+      "--with-ecj-jar=${javaEcj}"
+      # Follow Sun's layout for the convenience of IcedTea/OpenJDK.  See
+      # <http://mail.openjdk.java.net/pipermail/distro-pkg-dev/2010-April/008888.html>.
+      "--enable-java-home"
+      "--with-java-home=\${prefix}/lib/jvm/jre"
+  ]) ++ (optionals stdenv.isSunOS [
+      "--enable-long-long"
+      "--enable-libssp"
+      "--enable-threads=posix"
+      "--disable-nls"
+      "--enable-__cxa_atexit"
+      # On Illumos/Solaris GNU as is preferred
+      "--with-gnu-as"
+      "--without-gnu-ld"
+  ]);
 
   targetConfig = if cross != null then cross.config else null;
 
@@ -389,11 +382,6 @@ stdenv.mkDerivation ({
     xgccAbi = stdenv.cross.gcc.abi or null;
     xgccFpu = stdenv.cross.gcc.fpu or null;
     xgccFloat = stdenv.cross.gcc.float or null;
-    xwithArch = if xgccArch != null then " --with-arch=${xgccArch}" else "";
-    xwithCpu = if xgccCpu != null then " --with-cpu=${xgccCpu}" else "";
-    xwithAbi = if xgccAbi != null then " --with-abi=${xgccAbi}" else "";
-    xwithFpu = if xgccFpu != null then " --with-fpu=${xgccFpu}" else "";
-    xwithFloat = if xgccFloat != null then " --with-float=${xgccFloat}" else "";
   in {
     AR = "${stdenv.cross.config}-ar";
     LD = "${stdenv.cross.config}-ld";
@@ -407,20 +395,15 @@ stdenv.mkDerivation ({
     # If we are making a cross compiler, cross != null
     NIX_CC_CROSS = if cross == null then "${stdenv.ccCross}" else "";
     dontStrip = true;
-    configureFlags = ''
-      ${if enableMultilib then "" else "--disable-multilib"}
-      ${if enableShared then "" else "--disable-shared"}
-      ${if langJava then "--with-ecj-jar=${javaEcj.crossDrv}" else ""}
-      ${if javaAwtGtk then "--enable-java-awt=gtk" else ""}
-      ${if langJava && javaAntlr != null then "--with-antlr-jar=${javaAntlr.crossDrv}" else ""}
-      --with-gmp=${gmp.crossDrv}
-      --with-mpfr=${mpfr.crossDrv}
-      --disable-libstdcxx-pch
-      --without-included-gettext
-      --with-system-zlib
-      --enable-languages=${
-        concatStrings (intersperse ","
-          (  optional langC        "c"
+    configureFlags = [
+      "--with-gmp=${gmp.crossDrv}"
+      "--with-mpfr=${mpfr.crossDrv}"
+      "--disable-libstdcxx-pch"
+      "--without-included-gettext"
+      "--with-system-zlib"
+      "--target=${stdenv.cross.config}"
+      "--enable-languages=${concatStringsSep "," (
+             optional langC        "c"
           ++ optional langCC       "c++"
           ++ optional langFortran  "fortran"
           ++ optional langJava     "java"
@@ -428,16 +411,19 @@ stdenv.mkDerivation ({
           ++ optional langVhdl     "vhdl"
           ++ optional langGo       "go"
           )
-        )
-      }
-      ${if langAda then " --enable-libada" else ""}
-      --target=${stdenv.cross.config}
-      ${xwithArch}
-      ${xwithCpu}
-      ${xwithAbi}
-      ${xwithFpu}
-      ${xwithFloat}
-    '';
+        }"
+    ] ++ optional (xgccArch != null) "--with-arch=${xgccArch}"
+      ++ optional (xgccCpu != null) "--with-cpu=${xgccCpu}"
+      ++ optional (xgccAbi != null) "--with-abi=${xgccAbi}"
+      ++ optional (xgccFpu != null) "--with-fpu=${xgccFpu}"
+      ++ optional (xgccFloat != null) "--with-float=${xgccFloat}"
+      ++ optional (!enableMultilib) "--disable-multilib"
+      ++ optional (!enableShared) "--disable-shared"
+      ++ optional langJava "--with-ecj-jar=${javaEcj.crossDrv}"
+      ++ optional javaAwtGtk "--enable-java-awt=gtk"
+      ++ optional (langJava && javaAntlr != null) "--with-antlr-jar=${javaAntlr.crossDrv}"
+      ++ optional (langAda) "--enable-libada"
+    ;
     buildFlags = "";
   };
 
diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
index 11a7acd617c7..b740b5c4d929 100644
--- a/pkgs/development/interpreters/perl/default.nix
+++ b/pkgs/development/interpreters/perl/default.nix
@@ -50,8 +50,8 @@ let
     # $out/lib/perl5 - this is the general default, but because $out
     # contains the string "perl", Configure would select $out/lib.
     # Miniperl needs -lm. perl needs -lrt.
-    configureFlags =
-      [ "-de"
+    configureFlags = [
+        "-de"
         "-Dcc=cc"
         "-Uinstallusrbinperl"
         "-Dinstallstyle=lib/perl5"
@@ -68,9 +68,10 @@ let
 
     enableParallelBuilding = true;
 
-    preConfigure =
-      ''
-        configureFlags="$configureFlags -Dprefix=$out -Dman1dir=$out/share/man/man1 -Dman3dir=$out/share/man/man3"
+    preConfigure = ''
+        configureFlags+=("-Dprefix=$out")
+        configureFlags+=("-Dman1dir=$out/share/man/man1")
+        configureFlags+=("-Dman3dir=$out/share/man/man3")
     '' + optionalString stdenv.isArm ''
       configureFlagsArray=(-Dldflags="-lm -lrt")
       '' + optionalString stdenv.isDarwin ''
diff --git a/pkgs/development/libraries/acl/default.nix b/pkgs/development/libraries/acl/default.nix
index 29b31a8b492c..3a2724a21bd5 100644
--- a/pkgs/development/libraries/acl/default.nix
+++ b/pkgs/development/libraries/acl/default.nix
@@ -20,7 +20,16 @@ stdenv.mkDerivation rec {
     sed -e '/^\/\//d' -i include/acl.h
   '';
 
-  configureFlags = "MAKE=make MSGFMT=msgfmt MSGMERGE=msgmerge XGETTEXT=xgettext ZIP=gzip ECHO=echo SED=sed AWK=gawk";
+  configureFlags = [
+    "MAKE=make"
+    "MSGFMT=msgfmt"
+    "MSGMERGE=msgmerge"
+    "XGETTEXT=xgettext"
+    "ZIP=gzip"
+    "ECHO=echo"
+    "SED=sed"
+    "AWK=gawk"
+  ];
 
   installTargets = "install install-lib install-dev";
 
diff --git a/pkgs/development/libraries/attr/default.nix b/pkgs/development/libraries/attr/default.nix
index 2bb5b2d25807..312a680cb7a2 100644
--- a/pkgs/development/libraries/attr/default.nix
+++ b/pkgs/development/libraries/attr/default.nix
@@ -12,7 +12,15 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ gettext ];
 
-  configureFlags = "MAKE=make MSGFMT=msgfmt MSGMERGE=msgmerge XGETTEXT=xgettext ECHO=echo SED=sed AWK=gawk";
+  configureFlags = [
+    "MAKE=make"
+    "MSGFMT=msgfmt"
+    "MSGMERGE=msgmerge"
+    "XGETTEXT=xgettext"
+    "ECHO=echo"
+    "SED=sed"
+    "AWK=gawk"
+  ];
 
   installTargets = "install install-lib install-dev";
 
diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
index 0548d1433b75..62cc461fd46d 100644
--- a/pkgs/development/libraries/freetype/default.nix
+++ b/pkgs/development/libraries/freetype/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     # FreeType requires GNU Make, which is not part of stdenv on FreeBSD.
     ++ optional (!stdenv.isLinux) gnumake;
 
-  configureFlags = "--disable-static --bindir=$(dev)/bin";
+  configureFlags = [ "--disable-static" "--bindir=$(dev)/bin" ];
 
   # from Gentoo, see https://bugzilla.redhat.com/show_bug.cgi?id=506840
   NIX_CFLAGS_COMPILE = "-fno-strict-aliasing";
diff --git a/pkgs/development/libraries/gmp/4.3.2.nix b/pkgs/development/libraries/gmp/4.3.2.nix
index 02d24d21900b..75290b336aa2 100644
--- a/pkgs/development/libraries/gmp/4.3.2.nix
+++ b/pkgs/development/libraries/gmp/4.3.2.nix
@@ -21,8 +21,12 @@ stdenv.mkDerivation rec {
     then "ln -sf configfsf.guess config.guess"
     else ''echo "Darwin host is `./config.guess`."'';
 
-  configureFlags = (if cxx then "--enable-cxx" else "--disable-cxx") +
-    stdenv.lib.optionalString stdenv.isDarwin " ac_cv_build=x86_64-apple-darwin13.4.0 ac_cv_host=x86_64-apple-darwin13.4.0";
+  configureFlags = with stdenv.lib; [
+    (enableFeature cxx "cxx")
+  ] ++ (optionals stdenv.isDarwin [
+    "ac_cv_build=x86_64-apple-darwin13.4.0"
+    "ac_cv_host=x86_64-apple-darwin13.4.0"
+  ]);
 
   # The test t-lucnum_ui fails (on Linux/x86_64) when built with GCC 4.8.
   # Newer versions of GMP don't have that issue anymore.
diff --git a/pkgs/development/libraries/icu/default.nix b/pkgs/development/libraries/icu/default.nix
index d2604b03f74f..dd1a05cf5abf 100644
--- a/pkgs/development/libraries/icu/default.nix
+++ b/pkgs/development/libraries/icu/default.nix
@@ -32,8 +32,8 @@ stdenv.mkDerivation ({
     sed -i -e "s|/bin/sh|${stdenv.shell}|" configure
   '';
 
-  configureFlags = "--disable-debug" +
-    stdenv.lib.optionalString (stdenv.isFreeBSD || stdenv.isDarwin) " --enable-rpath";
+  configureFlags = [ "--disable-debug" ]
+    ++ stdenv.lib.optional (stdenv.isFreeBSD || stdenv.isDarwin) "--enable-rpath";
 
   # remove dependency on bootstrap-tools in early stdenv build
   postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
diff --git a/pkgs/development/tools/misc/gnum4/default.nix b/pkgs/development/tools/misc/gnum4/default.nix
index eda98091fc64..1806dd1c4af2 100644
--- a/pkgs/development/tools/misc/gnum4/default.nix
+++ b/pkgs/development/tools/misc/gnum4/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   doCheck = false;
 
-  configureFlags = "--with-syscmd-shell=${stdenv.shell}";
+  configureFlags = [ "--with-syscmd-shell=${stdenv.shell}" ];
 
   # Upstream is aware of it; it may be in the next release.
   patches = [ ./s_isdir.patch ];
diff --git a/pkgs/shells/bash/default.nix b/pkgs/shells/bash/default.nix
index 0e3fc1d80690..ec953a126b2f 100644
--- a/pkgs/shells/bash/default.nix
+++ b/pkgs/shells/bash/default.nix
@@ -7,7 +7,7 @@ let
   version = "4.3";
   realName = "bash-${version}";
   shortName = "bash43";
-  baseConfigureFlags = if interactive then "--with-installed-readline" else "--disable-readline";
+  baseConfigureFlags = if interactive then [ "--with-installed-readline" ] else [ "--disable-readline" ];
   sha256 = "1m14s1f61mf6bijfibcjm9y6pkyvz6gibyl8p4hxq90fisi8gimg";
 
   inherit (stdenv.lib) optional optionalString;
@@ -49,15 +49,17 @@ stdenv.mkDerivation rec {
       ++ optional stdenv.isCygwin ./cygwin-bash-4.3.33-1.src.patch;
 
   crossAttrs = {
-    configureFlags = baseConfigureFlags +
-      " bash_cv_job_control_missing=nomissing bash_cv_sys_named_pipes=nomissing" +
-      optionalString stdenv.isCygwin ''
-        --without-libintl-prefix --without-libiconv-prefix
-        --with-installed-readline
-        bash_cv_dev_stdin=present
-        bash_cv_dev_fd=standard
-        bash_cv_termcap_lib=libncurses
-      '';
+    configureFlags = baseConfigureFlags ++ [
+      "bash_cv_job_control_missing=nomissing"
+      "bash_cv_sys_named_pipes=nomissing"
+    ] ++ stdenv.lib.optionals stdenv.isCygwin [
+      "--without-libintl-prefix"
+      "--without-libiconv-prefix"
+      "--with-installed-readline"
+      "bash_cv_dev_stdin=present"
+      "bash_cv_dev_fd=standard"
+      "bash_cv_termcap_lib=libncurses"
+    ];
   };
 
   configureFlags = baseConfigureFlags;
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 0b6707bf8b16..bb49e2d8fbad 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -34,9 +34,7 @@ rec {
   makeStaticBinaries = stdenv: stdenv //
     { mkDerivation = args: stdenv.mkDerivation (args // {
         NIX_CFLAGS_LINK = "-static";
-        configureFlags =
-          toString args.configureFlags or ""
-          + " --disable-shared"; # brrr...
+        configureFlags = (args.configureFlags or []) ++ [ "--disable-shared" ];
       });
       isStatic = true;
     };
@@ -47,9 +45,10 @@ rec {
   makeStaticLibraries = stdenv: stdenv //
     { mkDerivation = args: stdenv.mkDerivation (args // {
         dontDisableStatic = true;
-        configureFlags =
-          toString args.configureFlags or ""
-          + " --enable-static --disable-shared";
+        configureFlags = (args.configureFlags or []) ++ [
+          "--enable-static"
+          "--disable-shared"
+        ];
       });
     };
 
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index b2891030728f..1db736105ec9 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -173,8 +173,18 @@ let
         (removeAttrs attrs
           ["meta" "passthru" "crossAttrs" "pos"
            "__impureHostDeps" "__propagatedImpureHostDeps"
-           "sandboxProfile" "propagatedSandboxProfile"])
-        // (let
+           "sandboxProfile" "propagatedSandboxProfile"
+           "configureFlags"])
+        // (if builtins.hasAttr "configureFlags" attrs then {
+          configureFlags = if builtins.isList attrs.configureFlags
+            then builtins.concatStringsSep "\t" attrs.configureFlags
+            else (if lib.versionAtLeast lib.nixpkgsVersion "17.03"
+              then abort "${attrs.name}: configureFlags must be a list (since 17.03)."
+              else builtins.trace ''
+                ${attrs.name}: Passing a string for configureFlags is deprecated; use a list instead.
+                This will become a hard error in 17.03.
+              '' attrs.configureFlags);
+        } else {}) // (let
           computedSandboxProfile =
             lib.concatMap (input: input.__propagatedSandboxProfile or []) (extraBuildInputs ++ buildInputs ++ nativeBuildInputs);
           computedPropagatedSandboxProfile =
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index ce5feac3c66d..25f0eea1ed39 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -641,6 +641,10 @@ fixLibtool() {
 
 
 configurePhase() {
+    # Convert configureFlags into an array first
+    # so it can safely be modified by preConfigure
+    IFS="$(printf "\t")" read -a configureFlags <<< "$configureFlags"
+
     runHook preConfigure
 
     if [ -z "$configureScript" -a -x ./configure ]; then
@@ -655,26 +659,26 @@ configurePhase() {
     fi
 
     if [ -z "$dontAddPrefix" -a -n "$prefix" ]; then
-        configureFlags="${prefixKey:---prefix=}$prefix $configureFlags"
+        configureFlags+=("${prefixKey:---prefix=}$prefix")
     fi
 
     # Add --disable-dependency-tracking to speed up some builds.
     if [ -z "$dontAddDisableDepTrack" ]; then
         if [ -f "$configureScript" ] && grep -q dependency-tracking "$configureScript"; then
-            configureFlags="--disable-dependency-tracking $configureFlags"
+            configureFlags+=("--disable-dependency-tracking")
         fi
     fi
 
     # By default, disable static builds.
     if [ -z "$dontDisableStatic" ]; then
         if [ -f "$configureScript" ] && grep -q enable-static "$configureScript"; then
-            configureFlags="--disable-static $configureFlags"
+            configureFlags+=("--disable-static")
         fi
     fi
 
     if [ -n "$configureScript" ]; then
-        echo "configure flags: $configureFlags ${configureFlagsArray[@]}"
-        $configureScript $configureFlags "${configureFlagsArray[@]}"
+        echo "configure flags: ${configureFlags[@]} ${configureFlagsArray[@]}"
+        $configureScript ${configureFlags[@]} "${configureFlagsArray[@]}"
     else
         echo "no configure script, doing nothing"
     fi
diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index 1ad4f473e9d0..ef2dd9fb260d 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -30,7 +30,7 @@ let
     outputs = [ "out" "info" ];
 
     nativeBuildInputs = [ perl xz.bin ];
-    configureFlags = optionalString stdenv.isSunOS "ac_cv_func_inotify_init=no";
+    configureFlags = optional stdenv.isSunOS "ac_cv_func_inotify_init=no";
 
     buildInputs = [ gmp ]
       ++ optional aclSupport acl
diff --git a/pkgs/tools/text/groff/default.nix b/pkgs/tools/text/groff/default.nix
index 728e9de8b488..c7156efd521c 100644
--- a/pkgs/tools/text/groff/default.nix
+++ b/pkgs/tools/text/groff/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   # package. To avoid this issue, X11 support is explicitly disabled.
   # Note: If we ever want to *enable* X11 support, then we'll probably
   # have to pass "--with-appresdir", too.
-  configureFlags = "--without-x";
+  configureFlags = [ "--without-x" ];
 
   doCheck = true;
 
