From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] graalpython added and sulong linking problems fixed
Date: Tue, 28 Apr 2020 18:47:05 +0000
Message-ID: <86244.patch.a75126c34287@nixpkgs.nixlore.dev>
In-Reply-To: <86244@nixpkgs.nixlore.dev>
References: <86244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86244/commits/a75126c34287cd27f1f07c641ed0c966dcffe190
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/graalvm/ce/jvmci8.nix           |   1 +
 .../development/compilers/graalvm/ce/llvm.nix |   1 +
 pkgs/development/compilers/graalvm/ce/sdk.nix | 132 +++++++++++++-----
 .../compilers/graalvm/community-edition.nix   |  90 ++++--------
 .../graalvm/suites/graalpython/build.xml      |  62 ++++++++
 .../suites/graalpython/graalpython.nix        | 114 +++++++++++++++
 .../graalvm/suites/graalpython/setup.py.patch |  13 ++
 pkgs/top-level/all-packages.nix               |   8 +-
 8 files changed, 319 insertions(+), 102 deletions(-)
 create mode 100644 pkgs/development/compilers/graalvm/suites/graalpython/build.xml
 create mode 100644 pkgs/development/compilers/graalvm/suites/graalpython/graalpython.nix
 create mode 100644 pkgs/development/compilers/graalvm/suites/graalpython/setup.py.patch

diff --git a/pkgs/development/compilers/graalvm/ce/jvmci8.nix b/pkgs/development/compilers/graalvm/ce/jvmci8.nix
index dd5ec37d3f05..be6f3fe4a22a 100644
--- a/pkgs/development/compilers/graalvm/ce/jvmci8.nix
+++ b/pkgs/development/compilers/graalvm/ce/jvmci8.nix
@@ -247,3 +247,4 @@ stdenv.mkDerivation rec {
   dontStrip = true; # stripped javac crashes with "segmentaion fault"
   inherit (openjdk) meta;
 }
+
diff --git a/pkgs/development/compilers/graalvm/ce/llvm.nix b/pkgs/development/compilers/graalvm/ce/llvm.nix
index abc80a69fc4f..869a5850616b 100644
--- a/pkgs/development/compilers/graalvm/ce/llvm.nix
+++ b/pkgs/development/compilers/graalvm/ce/llvm.nix
@@ -47,3 +47,4 @@ in stdenv.mkDerivation rec {
   '';
   dontStrip = true;
 }
+
diff --git a/pkgs/development/compilers/graalvm/ce/sdk.nix b/pkgs/development/compilers/graalvm/ce/sdk.nix
index 243a13cfe92c..505d996b7a47 100644
--- a/pkgs/development/compilers/graalvm/ce/sdk.nix
+++ b/pkgs/development/compilers/graalvm/ce/sdk.nix
@@ -1,13 +1,13 @@
 { stdenv
 , lib
-, llvm
 , bash
+, callPackage
+, glibc
 , sdkVersion
 , graalVMSource
 , jvmci
 , openjdk
 , makeMxCache
-, makeMxGitCache
 , mx
 , ninja
 , python27withPackages
@@ -15,14 +15,15 @@
 , zlib
 }:
 
-stdenv.mkDerivation rec {
+let
+llvmHome = callPackage ./llvm.nix {};
+result = stdenv.mkDerivation rec {
   version = sdkVersion;
   pname = "sdk";
   src = graalVMSource;
   buildInputs = [
-    llvm mx ninja python27withPackages
+    mx ninja python27withPackages
     mercurial_4 jvmci zlib
-    stdenv.cc.bintools.libc.bin
   ];
 
   patches = [ ./mx_truffle.py.patch ./mx_compiler.py.patch ./sulong_llvm_setjmp.patch ];
@@ -48,7 +49,7 @@ stdenv.mkDerivation rec {
     chmod +w -R $NIX_BUILD_TOP/jvmci
 
     # replace truffle makefile
-    cp ${./truffle.make} /build/truffle.make
+    cp ${./truffle.make} $NIX_BUILD_TOP/truffle.make
     rm $sourceRoot/truffle/src/libffi/patches/others/0001-Add-mx-bootstrap-Makefile.patch
   '';
 
@@ -68,55 +69,120 @@ stdenv.mkDerivation rec {
                 '-H:MaxRuntimeCompileMethods=2800'
 
     substituteInPlace sulong/mx.sulong/suite.py \
-      --replace '<path:LLVM_TOOLCHAIN>' '${llvm}'
+      --replace '<path:LLVM_TOOLCHAIN>' '${llvmHome}'
 
     substituteInPlace sulong/mx.sulong/mx_sulong.py \
       --replace '#!/usr/bin/env bash' '#!${bash}/bin/bash'
 
-    substituteInPlace sulong/tests/com.oracle.truffle.llvm.tests.native/Makefile \
-      --replace '$(CLANG)' '$(CLANG) $(EXTRA_CFLAGS) -fuse-ld=lld -nostdlib'
+    substituteInPlace sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/Makefile \
+      --replace '$(EXTRA_CXXFLAGS)' "-nostdlib -I${llvmHome}/include/c++/v1"
 
-    substituteInPlace sulong/projects/com.oracle.truffle.llvm.libraries.mock/Makefile \
-      --replace '$(CLANG)' '$(CLANG) $(EXTRA_CFLAGS) -fuse-ld=lld -nostdlib'
+    substituteInPlace sulong/projects/com.oracle.truffle.llvm.toolchain.launchers/src/com/oracle/truffle/llvm/toolchain/launchers/common/Driver.java \
+      --replace 'getLLVMExecutable(exe).toString()' '"${llvmHome}/bin/" + exe'
 
-    substituteInPlace sulong/projects/com.oracle.truffle.llvm.libraries.native/Makefile \
-      --replace '$(CLANG)' '$(CLANG) $(EXTRA_CFLAGS) -fuse-ld=lld -nostdlib'
-
-    substituteInPlace sulong/tests/com.oracle.truffle.llvm.tests.tck.native/Makefile \
-      --replace '$(CLANG)' '$(CLANG) $(EXTRA_CFLAGS) -fuse-ld=lld -nostdlib'
+    # Always print compiler errors/warnings (this makes debugging in nix much more plesant)
+    substituteInPlace substratevm/src/com.oracle.svm.hosted/src/com/oracle/svm/hosted/c/codegen/CCompilerInvoker.java \
+      --replace '(String line : lines) {' '(String line : lines) {System.out.println(line);'
 
     patchShebangs substratevm/mx.substratevm/rebuild-images.sh
-  '';
 
-  EXTRA_CFLAGS = "-I${stdenv.cc.bintools.libc.dev}/include -I${llvm}/include";
+    # The patched llvm9 seems clueless about include locations
+    for mkfile in $(find sulong -type f -name Makefile); do
+      substituteInPlace $mkfile \
+        --replace '$(CLANG)' '$(CLANG) -I${glibc.dev}/include -fuse-ld=lld -nostdlib' || true
+      substituteInPlace $mkfile \
+        --replace '$(CLANGXX)' '$(CLANGXX) -I${glibc.dev}/include -fuse-ld=lld -nostdlib' || true
+    done
+  '';
 
   buildPhase = ''
+    export PATH=$PATH:${llvmHome}/bin
     export MX_GIT_CACHE='refcache'
-    export JAVA_HOME=/build/openjdk
+    export JAVA_HOME=$NIX_BUILD_TOP/openjdk
     export JVMCI_VERSION_CHECK='ignore'
     export JAVA_HOME=$NIX_BUILD_TOP/jvmci
 
-    cd vm
-    mx-internal \
-     --max-cpus 1 \
-     --dynamicimports substratevm,sulong,vm \
-     --suite compiler \
-     --suite sdk \
-     --suite vm \
-     --suite tools \
-     --suite regex \
-     --suite truffle \
-     --suite sulong \
-     build
+    ( cd vm
+      mx-internal \
+       --max-cpus 1 \
+       --dynamicimports substratevm,sulong,vm,regex \
+       --suite compiler \
+       --suite sdk \
+       --suite vm \
+       --suite tools \
+       --suite regex \
+       --suite truffle \
+       --suite sulong \
+       build )
   '';
 
   installPhase = ''
     mkdir -p $out
     rm -rf $MX_NIX_OUTPUT_ROOT/GRAALVM_*STAGE1*
     cp -rf $MX_NIX_OUTPUT_ROOT/GRAALVM*/graalvm-unknown*/{bin,include,jre,lib,release,share} $out
+    cp sulong/include/truffle.h $out/include
+
+    find $out/jre/lib/llvm/bin -type f -executable -exec patchelf \
+      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath ${lib.makeLibraryPath [ zlib stdenv.cc.cc.lib ((placeholder "out") + "/jre/lib/llvm")]} '{}' \;
+    find $out/jre/lib/llvm/lib -type f -name '*.so*' -exec patchelf \
+      --set-rpath ${lib.makeLibraryPath [ zlib stdenv.cc.cc.lib ((placeholder "out") + "/jre/lib/llvm")]} '{}' \;
+
+    # BUG workaround http://mail.openjdk.java.net/pipermail/graal-dev/2017-December/005141.html
+    substituteInPlace $out/jre/lib/security/java.security \
+      --replace file:/dev/random    file:/dev/./urandom \
+      --replace NativePRNGBlocking  SHA1PRNG
+
+    # copy static and dynamic libraries needed for static compilation
+    cp -rf ${glibc}/lib/* $out/jre/lib/svm/clibraries/linux-amd64/
+    cp ${glibc.static}/lib/* $out/jre/lib/svm/clibraries/linux-amd64/
+    cp ${zlib.static}/lib/libz.a $out/jre/lib/svm/clibraries/linux-amd64/libz.a
   '';
 
-  preFixup = jvmci.preFixup;
+  preFixup = jvmci.preFixup + ''
+    cat <<EOF >> $out/nix-support/setup-hook
+    if [ -z "\''${GRAALVM_HOME-}" ]; then export GRAALVM_HOME=$out; fi
+    EOF
+  '';
   postFixup = openjdk.postFixup or null;
   dontStrip = true; # stripped javac crashes with "segmentaion fault"
-}
+
+  enableParallelBuilding = true;
+  passthru.home = result;
+  passthru.jre = "${result}/jre";
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    echo ${lib.escapeShellArg ''
+      public class HelloWorld {
+        public static void main(String[] args) {
+          System.out.println("Hello World");
+        }
+      }
+    ''} > HelloWorld.java
+    $out/bin/javac HelloWorld.java
+
+    # run on JVM with Graal Compiler
+    $out/bin/java -XX:+UnlockExperimentalVMOptions -XX:+EnableJVMCI -XX:+UseJVMCICompiler HelloWorld
+    $out/bin/java -XX:+UnlockExperimentalVMOptions -XX:+EnableJVMCI -XX:+UseJVMCICompiler HelloWorld | fgrep 'Hello World'
+
+    # Ahead-Of-Time compilation
+    $out/bin/native-image --no-server HelloWorld
+    ./helloworld
+    ./helloworld | fgrep 'Hello World'
+
+    # Ahead-Of-Time compilation with --static
+    $out/bin/native-image --no-server --static HelloWorld
+    ./helloworld
+    ./helloworld | fgrep 'Hello World'
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/oracle/graal;
+    description = "High-Performance Polyglot VM";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ volth hlolli ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" /*"aarch64-linux"*/ ];
+  };
+}; in result
+
diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
index a8fe6a0dd72a..951682469298 100644
--- a/pkgs/development/compilers/graalvm/community-edition.nix
+++ b/pkgs/development/compilers/graalvm/community-edition.nix
@@ -1,49 +1,13 @@
 { stdenv
-, callPackage
-, Cocoa
-, CoreFoundation
-, Foundation
-, JavaNativeFoundation
-, JavaRuntimeSupport
-, JavaVM
-, bash
-, bzip2
-, curl
-, ed
-, fetchFromGitHub
-, fetchgit
-, fetchurl
-, fetchzip
-, gcc
-, gfortran
-, git
-, glibc
-, icu
 , lib
-, libiconv
-, libobjc
-, libresolv
-, lzma
-, makeWrapper
-, mercurial_4
-, newScope
-, ninja
+, callPackage
+, darwin
 , openjdk8
-, openjdk11
-, openssl
-, pcre
-, perl
 , python27
-, readline
-, ruby
-, rsync
-, setJavaClassPath
-, unzip
-, which
-, writeScriptBin
-, xcodebuild
-, zlib
-, pkgs
+, fetchgit
+, fetchurl
+, fetchFromGitHub
+, fetchpatch
 }:
 let
   sdkVersion = "20.0.0";
@@ -81,31 +45,33 @@ let
     };
   };
   python27withPackages = python27.withPackages (ps: [ ninja-syntax ]);
-  llvm-sulong = callPackage ./ce/llvm.nix {};
-  # https://github.com/graalvm/openjdk8-jvmci-builder/issues/11#issuecomment-542195999
-  # openjdk8Static = openjdk8.override { static = true; };
-  callPackageGraal8 = newScope ({
-    openjdk = openjdk8.override { static = true; };
-    inherit stdenv sdkVersion fetchFromGitHub
-      makeMxCache makeMxGitCache graalVMSource
-      python27withPackages ninja mercurial_4 bash;
-  }
-  );
+  openjdk8Static = openjdk8.override { static = true; };
 in
 rec {
   graalvm8Packages = rec {
-    mx = callPackageGraal8 ./ce/mx.nix {
-      inherit makeWrapper fetchzip;
+    mx = callPackage ./ce/mx.nix { inherit python27withPackages; };
+    jvmci8 = callPackage ./ce/jvmci8.nix {
+      openjdk = openjdk8Static;
+      inherit mx makeMxCache;
+      inherit (darwin) libobjc;
+      inherit (darwin.apple_sdk.frameworks)
+        CoreFoundation Foundation JavaNativeFoundation
+        JavaVM JavaRuntimeSupport Cocoa;
+      # inherit libobjc CoreFoundation Foundation
+      #   JavaNativeFoundation JavaRuntimeSupport JavaVM
+      #   xcodebuild Cocoa
+      # libresolv
+      # inherit (darwin) libiconv libobjc;
     };
-    jvmci = callPackageGraal8 ./ce/jvmci8.nix {
-      inherit mx setJavaClassPath;
-      inherit libobjc CoreFoundation Foundation
-        JavaNativeFoundation JavaRuntimeSupport JavaVM
-        xcodebuild Cocoa;
+    sdk = callPackage ./ce/sdk.nix {
+      inherit mx sdkVersion graalVMSource makeMxCache python27withPackages;
+      jvmci = jvmci8;
     };
-    sdk = callPackageGraal8 ./ce/sdk.nix {
-      inherit jvmci mx;
-      llvm = llvm-sulong;
+
+    graalpython = callPackage ./suites/graalpython/graalpython.nix {
+      inherit sdkVersion;
+      graalvm = sdk;
     };
   };
 }
+
diff --git a/pkgs/development/compilers/graalvm/suites/graalpython/build.xml b/pkgs/development/compilers/graalvm/suites/graalpython/build.xml
new file mode 100644
index 000000000000..67b0adc5c2c1
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/suites/graalpython/build.xml
@@ -0,0 +1,62 @@
+<project>
+    <target name="graalpython-launcher-compile">
+        <mkdir dir="target/classes"/>
+        <javac srcdir="graalpython/com.oracle.graal.python.shell/src"
+               destdir="target/classes"
+               classpath="${java.class.path}:graalpython/com.oracle.graal.python.shell/src"
+               encoding="UTF-8"
+               includeantruntime="false"
+               debug="true" />
+    </target>
+    <target name="graalpython-launcher-jar">
+        <mkdir dir="target/jar"/>
+        <jar destfile="target/jar/graalpython-launcher.jar" basedir="target/classes">
+             <archives>
+                 <zips>
+                     <restrict>
+                         <path path="${java.class.path}"/>
+                         <name name="*/sulong-toolchain-launchers.jar"/>
+                     </restrict>
+                     <restrict>
+                         <path path="${java.class.path}"/>
+                         <name name="*/launcher-common.jar"/>
+                     </restrict>
+                 </zips>
+             </archives>
+        </jar>
+    </target>
+    <target name="graalpython-antlr-compile">
+        <java classname="org.antlr.v4.Tool"
+              classpath="${java.class.path}"
+              fork="true">
+            <arg value="-package" />
+            <arg value="com.oracle.graal.python.parser.antlr" />
+            <arg value="-o" />
+            <arg value="graalpython/com.oracle.graal.python/src/com/oracle/graal/python/parser/antlr"/>
+            <arg value="graalpython/com.oracle.graal.python/src/com/oracle/graal/python/parser/antlr/Python3.g4"/>
+        </java>
+    </target>
+    <target name="graalpython-compile">
+        <delete dir="target/classes"/>
+        <mkdir dir="target/classes"/>
+        <javac srcdir="graalpython/com.oracle.graal.python/src"
+               destdir="target/classes"
+               classpath="target/jar/graalpython-launcher.jar:graalpython/com.oracle.graal.python/src:${java.class.path}"
+               encoding="UTF-8"
+               includeantruntime="false"
+               debug="false"
+               fork="true" />
+    </target>
+    <target name="graalpython-jar">
+        <jar destfile="target/jar/graalpython.jar" basedir="target/classes">
+            <archives>
+                 <zips>
+                     <restrict>
+                         <path path="${java.class.path}"/>
+                         <name name="*org_tukaani_xz-1.8.jar"/>
+                     </restrict>
+                 </zips>
+            </archives>
+        </jar>
+    </target>
+</project>
diff --git a/pkgs/development/compilers/graalvm/suites/graalpython/graalpython.nix b/pkgs/development/compilers/graalvm/suites/graalpython/graalpython.nix
new file mode 100644
index 000000000000..606bec2d4909
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/suites/graalpython/graalpython.nix
@@ -0,0 +1,114 @@
+{ stdenv
+, glibc
+, ant
+, lib
+, bzip2
+, graalvm
+, sdkVersion
+, fetchFromGitHub
+, fetchMavenArtifact
+, fetchurl
+, python38
+}:
+
+let mavenDeps = [
+  (fetchurl {
+    url = "https://lafo.ssw.uni-linz.ac.at/pub/graal-external-deps/antlr-4.7.2-complete.jar";
+    sha256 = "1d40nfkq3ws8g4ksx4gj6l6m2l9j4b605q6sf68z5vvmg5nkhlk8";
+  })
+  (fetchMavenArtifact {
+    version = "1.8";
+    artifactId = "xz";
+    groupId = "org.tukaani";
+    sha256 = "0pgzi9afka6bl2zzbckxj60wx4g4hkzwnkxh8kkcpw73dyrn8ycc";
+  })];
+
+in stdenv.mkDerivation rec {
+  version = sdkVersion;
+  pname = "graalpython";
+  src = fetchFromGitHub {
+    owner = "graalvm";
+    repo = "graalpython";
+    rev = "vm-${version}";
+    sha256 = "0g70zn2vq8j5lxq1zs5w1ndvsxd1jkydxpnjm82b1lvidi69pqrb";
+  };
+
+  mavenDepsCp = builtins.concatStringsSep ":" (builtins.map (p: p.jar or p) mavenDeps);
+
+  buildInputs = [
+    graalvm ant
+  ];
+
+  GRAALVM_BUILD_FLAGS = builtins.concatStringsSep " " [
+    "-Dpolyglot.python.CatchAllExceptions=true"
+    "-Dpolyglot.python.WithThread=true"
+    "-Dorg.graalvm.launcher.relative.home=jre/languages/python/bin/graalpython"
+    "-Dpolyglot.python.CAPI=${placeholder "out"}/jre/languages/python"
+    "-Dpolyglot.python.CoreHome=${placeholder "out"}/jre/languages/python/lib-graalpython"
+    "-Dpolyglot.python.StdLibHome=${placeholder "out"}/jre/languages/python/lib-python/3"
+    "-Dpolyglot.python.Executable=graalpython"
+  ];
+
+  patches = [ ./setup.py.patch ];
+
+  postPatch = ''
+    substituteInPlace graalpython/lib-python/3/distutils/sysconfig_graalpython.py \
+      --replace "g['LDSHARED_LINUX'] = " "g['LDSHARED_LINUX'] = '${graalvm}/jre/languages/llvm/native/bin/graalvm-native-ld -shared ' #" \
+      --replace 'cc_cmd = cc' 'cc_cmd = "${graalvm}/jre/languages/llvm/native/bin/graalvm-native-clang -I${glibc.dev}/include"'
+  '';
+
+  buildPhase = ''
+    export CLASSPATH=''${CLASSPATH-}:${builtins.concatStringsSep ":" [
+      "${graalvm}/jre/languages/llvm/sulong-api.jar"
+      "${graalvm}/jre/lib/graalvm/sulong-toolchain-launchers.jar"
+      "${graalvm}/jre/lib/graalvm/launcher-common.jar"
+      "${graalvm}/jre/lib/truffle/truffle-api.jar"
+      "${graalvm}/jre/lib/truffle/truffle-dsl-processor.jar"
+      mavenDepsCp
+    ]}
+
+    cp ${ ./build.xml } build.xml
+
+    ant graalpython-launcher-compile
+    ant graalpython-launcher-jar
+    ant graalpython-antlr-compile
+    ${python38}/bin/python graalpython/com.oracle.graal.python.parser.antlr/postprocess.py \
+      graalpython/com.oracle.graal.python/src/com/oracle/graal/python/parser/antlr/*.java
+    ant graalpython-compile
+    ant graalpython-jar
+
+    mkdir -p $out/jre/languages/python
+    cp -r graalpython//com.oracle.graal.python.cext/include $out/jre/languages/python
+    ln -sf ${graalvm}/include/truffle.h $out/jre/languages/python/include
+    ln -sf ${bzip2.dev}/include/bzlib.h $out/jre/languages/python/include
+
+    cp target/jar/*.jar $out/jre/languages/python
+    cp -r graalpython/lib-graalpython $out/jre/languages/python
+    cp -r graalpython/lib-python $out/jre/languages/python
+
+    cd graalpython/com.oracle.graal.python.cext
+
+    export CLASSPATH=''${CLASSPATH-}:${builtins.concatStringsSep ":" [
+      "$out/jre/languages/python/graalpython-launcher.jar"
+      "$out/jre/languages/python/graalpython.jar"
+    ]}
+
+    java -cp $CLASSPATH ${GRAALVM_BUILD_FLAGS} \
+      -Dtruffle.class.path.append=$out/jre/languages/python/graalpython.jar \
+      com.oracle.graal.python.shell.GraalPythonMain \
+      --experimental-options=true \
+      -v -S setup.py $out/jre/languages/python/lib
+
+    native-image  -cp $CLASSPATH ${GRAALVM_BUILD_FLAGS} \
+      --language:llvm --language:regex -H:+AddAllCharsets \
+      --initialize-at-build-time=com.oracle.graal.python,com.oracle.truffle.regex,org.antlr.v4,jline,org.fusesource \
+      com.oracle.graal.python.shell.GraalPythonMain \
+      $out/jre/languages/python/bin/graalpython
+  '';
+
+  installPhase = ''
+    mkdir -p $out/{bin,lib}
+    ln -s $out/jre/languages/python/bin/graalpython $out/bin/graalpython
+    ln -s $out/jre/languages/python/lib/* $out/lib
+  '';
+}
diff --git a/pkgs/development/compilers/graalvm/suites/graalpython/setup.py.patch b/pkgs/development/compilers/graalvm/suites/graalpython/setup.py.patch
new file mode 100644
index 000000000000..07889ed5b0dc
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/suites/graalpython/setup.py.patch
@@ -0,0 +1,13 @@
+diff --git a/graalpython/com.oracle.graal.python.cext/setup.py b/graalpython/com.oracle.graal.python.cext/setup.py
+index 397459c21..14b33d5f5 100644
+--- a/graalpython/com.oracle.graal.python.cext/setup.py
++++ b/graalpython/com.oracle.graal.python.cext/setup.py
+@@ -223,7 +223,7 @@ builtin_exts = (
+     NativeBuiltinModule("_mmap"),
+     NativeBuiltinModule("_struct"),
+     # the above modules are more core, we need them first to deal with later, more complex modules with dependencies
+-    NativeBuiltinModule("_bz2", deps=[Bzip2Depedency("bz2", "bzip2==1.0.8", "BZIP2")], extra_link_args=["-Wl,-rpath,%s/../lib/%s/" % (relative_rpath, SOABI)]),
++    NativeBuiltinModule("_bz2"),
+ )
+ 
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f09b4ff49a38..dc6f88600e0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8711,13 +8711,7 @@ in
   jre = jre8;
   jre_headless = jre8_headless;
 
-  inherit (callPackages ../development/compilers/graalvm/community-edition.nix {
-    gcc = if stdenv.targetPlatform.isDarwin then gcc8 else gcc;
-    inherit (darwin.apple_sdk.frameworks)
-      CoreFoundation Foundation JavaNativeFoundation
-      JavaVM JavaRuntimeSupport Cocoa;
-    inherit (darwin) libiconv libobjc libresolv;
-  }) graalvm8Packages;
+  inherit (callPackages ../development/compilers/graalvm/community-edition.nix { }) graalvm8Packages;
 
   inherit (callPackages ../development/compilers/graalvm/enterprise-edition.nix { })
     graalvm8-ee
