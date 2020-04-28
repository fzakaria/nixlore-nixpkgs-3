From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] graaljs-js added
Date: Tue, 28 Apr 2020 18:47:06 +0000
Message-ID: <86244.patch.ff00a45b1ab3@nixpkgs.nixlore.dev>
In-Reply-To: <86244@nixpkgs.nixlore.dev>
References: <86244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86244/commits/ff00a45b1ab3ce3f1b36de4e16ebeecc59d9e61e
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/graalvm/ce/graal-mxcache.nix    |   9 +
 pkgs/development/compilers/graalvm/ce/sdk.nix |  17 +-
 .../compilers/graalvm/community-edition.nix   |   7 +-
 .../graalvm/suites/graaljs/build-js.xml       | 112 ++++++++++
 .../graalvm/suites/graaljs/graaljs.nix        | 194 ++++++++++++++++++
 5 files changed, 325 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/development/compilers/graalvm/suites/graaljs/build-js.xml
 create mode 100644 pkgs/development/compilers/graalvm/suites/graaljs/graaljs.nix

diff --git a/pkgs/development/compilers/graalvm/ce/graal-mxcache.nix b/pkgs/development/compilers/graalvm/ce/graal-mxcache.nix
index ea9480473cba..9f8f57f68154 100644
--- a/pkgs/development/compilers/graalvm/ce/graal-mxcache.nix
+++ b/pkgs/development/compilers/graalvm/ce/graal-mxcache.nix
@@ -35,7 +35,16 @@
   rec { sha1 = "53acc3692e0f67f3b4a4e5fa5b4a5a1de1aa7947"; name = "LLVM_PLATFORM_SPECIFIC_SHADOWED_${sha1}/llvm-platform-specific-shadowed.jar"; url = https://lafo.ssw.uni-linz.ac.at/pub/graal-external-deps/native-image/llvm-shadowed-9.0.0-1.5.2-linux-x86_64.jar; }
   rec { sha1 = "f2d365a8d432d6b2127acda19c5d3418126db9b0"; name = "LLVM_WRAPPER_SHADOWED_${sha1}/llvm-wrapper-shadowed.jar"; url = https://lafo.ssw.uni-linz.ac.at/pub/graal-external-deps/native-image/llvm-shadowed-9.0.0-1.5.2.jar; }
   rec { sha1 = "0801daf22b189bbd9d515614a2b79c92af225d56"; name = "LLVM_WRAPPER_SHADOWED_${sha1}/llvm-wrapper-shadowed.sources.jar"; url = https://lafo.ssw.uni-linz.ac.at/pub/graal-external-deps/native-image/llvm-shadowed-9.0.0-1.5.2-sources.jar; }
+  rec { sha1 = "c556821b83878d3a327bc07dedc1bf2998f99a8f"; name = "TruffleJSON_${sha1}/trufflejson.jar"; url = "https://lafo.ssw.uni-linz.ac.at/pub/graal-external-deps/trufflejson-20180813.jar"; }
+  rec { sha1 = "7d28e2828bfe2ac04dcb8779aded934ac7dc1e52"; name = "NanoHTTPD_${sha1}/nanohttpd.jar"; url = "https://lafo.ssw.uni-linz.ac.at/pub/graal-external-deps/nanohttpd-2.3.2-efb2ebf85a2b06f7c508aba9eaad5377e3a01e81.jar"; }
+  rec { sha1 = "a8f5b9e7387e00a57d31be320a8246a7c8128aa4"; name = "NanoHTTPD-WebSocket_${sha1}/nanohttpd-websocket.jar"; url = "https://lafo.ssw.uni-linz.ac.at/pub/graal-external-deps/nanohttpd-websocket-2.3.2-efb2ebf85a2b06f7c508aba9eaad5377e3a01e81.jar"; }
+  rec { sha1 = "e6e60889b7211a80b21052a249bd7e0f88f79fee"; name = "Java-WebSocket_${sha1}/java-websocket.jar"; url = "https://repo1.maven.org/maven2/org/java-websocket/Java-WebSocket/1.3.9/Java-WebSocket-1.3.9.jar"; }
+  rec { sha1 = "d67fe31e2dbed0ef912edf57274b89cc1145f376"; name = "VISUALVM_COMMON_${sha1}/visualvm-common.tar.gz"; url = "https://lafo.ssw.uni-linz.ac.at/pub/graal-external-deps/visualvm/visualvm-20-6.tar.gz"; }
+  rec { sha1 = "59082db9e4c5a3e1fff58c9c4d7870ace5410bdb"; name = "JDK11_LIBMUSL_STATIC_LIBS_${sha1}/jdk11-libmusl-static-libs.tar.gz"; url = "https://lafo.ssw.uni-linz.ac.at/pub/graal-external-deps/jdk-static-libs/labsjdk-ce-11.0.6-jvmci-20.0-b02-musl-static-libs.tar.gz"; }
+
+
 ] ++ lib.optionals stdenv.isLinux [
   rec { sha1 = "99376a9944e2dfac27087df54c31915f29c6d47e"; name = "LLVM_ORG_${sha1}/llvm-org.tar.gz"; url = https://lafo.ssw.uni-linz.ac.at/pub/llvm-org/llvm-llvmorg-9.0.0-4-g9cf46c329d-bgf06552bd84-linux-amd64.tar.gz; }
   rec { sha1 = "d585d7165e658eade76c384d3bf0695560c2bf3a"; name = "LLVM_ORG_COMPILER_RT_LINUX_${sha1}/llvm-org-compiler-rt-linux.tar.gz"; url = https://lafo.ssw.uni-linz.ac.at/pub/llvm-org/compiler-rt-llvmorg-9.0.0-4-g9cf46c329d-bgf06552bd84-linux-amd64.tar.gz; }
+  rec { sha1 = "9f137c26eeacf49aaf9abac5303cb4cb285c5e32"; name = "VISUALVM_PLATFORM_SPECIFIC_${sha1}/visualvm-platform-specific.tar.gz"; url = "https://lafo.ssw.uni-linz.ac.at/pub/graal-external-deps/visualvm/visualvm-20-6-linux-amd64.tar.gz"; }
 ]
diff --git a/pkgs/development/compilers/graalvm/ce/sdk.nix b/pkgs/development/compilers/graalvm/ce/sdk.nix
index 505d996b7a47..cb58cdc88c10 100644
--- a/pkgs/development/compilers/graalvm/ce/sdk.nix
+++ b/pkgs/development/compilers/graalvm/ce/sdk.nix
@@ -64,6 +64,9 @@ result = stdenv.mkDerivation rec {
       --replace "exec \"\''${location}/<jre_bin>/java\"" \
                 "exec \''${location}/../../../../bin/java"
 
+    substituteInPlace sdk/mx.sdk/mx_sdk_vm_impl.py \
+      --replace 'use_relpath=True' 'use_relpath=False'
+
     substituteInPlace truffle/mx.truffle/macro-truffle.properties \
       --replace '-H:MaxRuntimeCompileMethods=1400' \
                 '-H:MaxRuntimeCompileMethods=2800'
@@ -103,17 +106,8 @@ result = stdenv.mkDerivation rec {
     export JAVA_HOME=$NIX_BUILD_TOP/jvmci
 
     ( cd vm
-      mx-internal \
-       --max-cpus 1 \
-       --dynamicimports substratevm,sulong,vm,regex \
-       --suite compiler \
-       --suite sdk \
-       --suite vm \
-       --suite tools \
-       --suite regex \
-       --suite truffle \
-       --suite sulong \
-       build )
+      mx-internal --max-cpus 1 --dynamicimports compiler,vm,regex,tools,truffle,sdk,substratevm,sulong build
+    )
   '';
 
   installPhase = ''
@@ -185,4 +179,3 @@ result = stdenv.mkDerivation rec {
     platforms = [ "x86_64-linux" "x86_64-darwin" /*"aarch64-linux"*/ ];
   };
 }; in result
-
diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
index 951682469298..5e9b8f372aca 100644
--- a/pkgs/development/compilers/graalvm/community-edition.nix
+++ b/pkgs/development/compilers/graalvm/community-edition.nix
@@ -49,6 +49,7 @@ let
 in
 rec {
   graalvm8Packages = rec {
+    majorVersion = 8;
     mx = callPackage ./ce/mx.nix { inherit python27withPackages; };
     jvmci8 = callPackage ./ce/jvmci8.nix {
       openjdk = openjdk8Static;
@@ -67,11 +68,13 @@ rec {
       inherit mx sdkVersion graalVMSource makeMxCache python27withPackages;
       jvmci = jvmci8;
     };
-
     graalpython = callPackage ./suites/graalpython/graalpython.nix {
       inherit sdkVersion;
       graalvm = sdk;
     };
+    graaljs = callPackage ./suites/graaljs/graaljs.nix {
+      inherit sdkVersion mx;
+      graalvm = sdk;
+    };
   };
 }
-
diff --git a/pkgs/development/compilers/graalvm/suites/graaljs/build-js.xml b/pkgs/development/compilers/graalvm/suites/graaljs/build-js.xml
new file mode 100644
index 000000000000..6df0c042d264
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/suites/graaljs/build-js.xml
@@ -0,0 +1,112 @@
+<project>
+    <property name="ant.build.javac.source" value="1.8"/>
+    <property name="ant.build.javac.target" value="1.8"/>
+    <target name="js-launcher">
+        <mkdir dir="target/classes"/>
+        <javac srcdir="src/com.oracle.truffle.js.shell/src"
+               destdir="target/classes"
+               classpath="${java.class.path}:src/com.oracle.truffle.js.shell/src"
+               encoding="UTF-8"
+               includeantruntime="false"
+               fork="true"
+               debug="true" />
+        <mkdir dir="target/jar"/>
+        <jar destfile="target/jar/graaljs-launcher.jar" basedir="target/classes">
+            <manifest>
+                <attribute name="Main-Class" value="com.oracle.truffle.js.shell.JSLauncher"/>
+            </manifest>
+        </jar>
+    </target>
+    <target name="js-factory">
+        <delete dir="target/classes"/>
+        <mkdir dir="target/classes"/>
+        <javac srcdir="src/com.oracle.truffle.js.factory.processor/src"
+               destdir="target/classes"
+               classpath="${java.class.path}"
+               encoding="UTF-8"
+               includeantruntime="false"
+               fork="true"
+               debug="true" >
+            <src path="src/com.oracle.truffle.js.annotations/src"/>
+            <src path="src/com.oracle.truffle.js.codec/src"/>
+        </javac>
+        <mkdir dir="target/jar"/>
+        <mkdir dir="target/classes/META-INF/services"/>
+        <copy file="src/com.oracle.truffle.js.factory.processor/src/META-INF/services/javax.annotation.processing.Processor"
+              todir="target/classes/META-INF/services" />
+        <jar destfile="target/jar/graaljs-factory-processor.jar" basedir="target/classes" />
+    </target>
+    <target name="js-scriptengine">
+        <delete dir="target/classes"/>
+        <mkdir dir="target/classes"/>
+        <javac srcdir="src/com.oracle.truffle.js.scriptengine/src"
+               destdir="target/classes"
+               classpath="${java.class.path}"
+               encoding="UTF-8"
+               includeantruntime="false"
+               fork="true"
+               debug="true" />
+        <mkdir dir="target/classes/META-INF/services"/>
+        <echo file="target/classes/META-INF/services/javax.script.ScriptEngineFactory"
+              append="true"
+              message="com.oracle.truffle.js.scriptengine.GraalJSEngineFactory" />
+        <jar
+            destfile="target/jar/graaljs-scriptengine.jar"
+            basedir="target/classes"
+            />
+    </target>
+    <target name="js-graaljs">
+        <delete dir="target/classes"/>
+        <mkdir dir="target/classes"/>
+        <javac
+            destdir="target/classes"
+            classpath="${java.class.path}:target/classes:target/jar/graaljs-scriptengine.jar:target/jar/graaljs-factory-processor.jar"
+            includeantruntime="false"
+            fork="true"
+            debug="true">
+            <src path="src/com.oracle.truffle.js/src"/>
+            <src path="src/com.oracle.js.parser/src"/>
+            <src path="src/com.oracle.truffle.js.parser/src"/>
+            <src path="src/com.oracle.truffle.js.runtime.doubleconv/src"/>
+            <src path="src/com.oracle.truffle.regex.nashorn/src"/>
+            <src path="src/com.oracle.truffle.js.runtime.doubleconv/src" />
+            <compilerarg line="-J-Xms2g -J-Xmx2g" />
+            <compilerarg line="-Xmaxerrs 10000" />
+        </javac>
+        <echo file="target/classes/META-INF/services/com.oracle.truffle.js.runtime.Evaluator"
+              append="true"
+              message="com.oracle.truffle.js.parser.GraalJSEvaluator" />
+        <jar destfile="target/jar/graaljs.jar" basedir="target/classes" />
+    </target>
+    <target name="truffle-js-jdk8">
+        <delete dir="target/classes"/>
+        <mkdir dir="target/classes"/>
+        <javac srcdir="src/com.oracle.truffle.js.jdk8/src"
+               destdir="target/classes"
+               classpath="${java.class.path}:target/jar/graaljs.jar:target/jar/graaljs-scriptengine.jar:target/jar/graaljs-factory-processor.jar:"
+               encoding="UTF-8"
+               includeantruntime="false"
+               fork="true"
+               debug="true" />
+        <jar
+            destfile="target/jar/truffle-js-jdk8.jar"
+            basedir="target/classes"
+            />
+    </target>
+
+    <target name="truffle-js-snapshot-tool">
+        <delete dir="target/classes"/>
+        <mkdir dir="target/classes"/>
+        <javac srcdir="src/com.oracle.truffle.js.snapshot/src"
+               destdir="target/classes"
+               classpath="${java.class.path}:target/jar/graaljs.jar:target/jar/graaljs-scriptengine.jar:target/jar/graaljs-factory-processor.jar:"
+               encoding="UTF-8"
+               includeantruntime="false"
+               fork="true"
+               debug="true" />
+        <jar
+            destfile="target/jar/truffle-js-snapshot-tool.jar"
+            basedir="target/classes"
+            />
+    </target>
+</project>
diff --git a/pkgs/development/compilers/graalvm/suites/graaljs/graaljs.nix b/pkgs/development/compilers/graalvm/suites/graaljs/graaljs.nix
new file mode 100644
index 000000000000..478c81d6ab78
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/suites/graaljs/graaljs.nix
@@ -0,0 +1,194 @@
+{ stdenv
+, glibc
+, ant
+, lib
+, bzip2
+, graalvm
+, sdkVersion
+, mx
+, fetchFromGitHub
+, fetchMavenArtifact
+, fetchurl
+}:
+
+let
+ mavenDeps = {
+  icu4j = (fetchMavenArtifact {
+    version = "66.1";
+    artifactId = "icu4j";
+    groupId = "com.ibm.icu";
+    sha256 = "06hgh1ndj7gfnh60bknglbcv32g1nx4qsjagfxbw7mkzys9skk2x";
+  });
+  asm = (fetchMavenArtifact {
+    version = "7.1";
+    artifactId = "asm";
+    groupId = "org.ow2.asm";
+    sha256 = "1pnlb1ick32bihpzc599xl9ppd07qhls6pm0xaqwrj9cdlmzmcja";
+  });
+  asm-tree = (fetchMavenArtifact {
+    version = "7.1";
+    artifactId = "asm-tree";
+    groupId = "org.ow2.asm";
+    sha256 = "0wq0n7py73ylp59305wbnp3rc1jklacqr9d2ghfcflha1ci2ps60";
+  });
+  asm-analysis = (fetchMavenArtifact {
+    version = "7.1";
+    artifactId = "asm-analysis";
+    groupId = "org.ow2.asm";
+    sha256 = "0p5534jni1fb8nlls4g40fvqxv8rksax2yphf0jjmnv3398w04j6";
+  });
+  asm-commons = (fetchMavenArtifact {
+    version = "7.1";
+    artifactId = "asm-commons";
+    groupId = "org.ow2.asm";
+    sha256 = "0n6kxicikl5v1r5fqj4xw25c4nac6wbkpggapy2lv67iv24h8ng5";
+  });
+  asm-util = (fetchMavenArtifact {
+    version = "7.1";
+    artifactId = "asm-util";
+    groupId = "org.ow2.asm";
+    sha256 = "06jdqxhgbb6abilnliyl4mf1x1ia9829qcpjvh1i1blnfm8qai52";
+  });
+  jackson-core = (fetchMavenArtifact {
+    version = "2.8.6";
+    artifactId = "jackson-core";
+    groupId = "com.fasterxml.jackson.core";
+    sha256 = "17yal2yvq274ck65hrcj6ghc1dh47zcb7s14xzlxxak6vh3xda0h";
+  });
+  jackson-annotations = (fetchMavenArtifact {
+    version = "2.8.6";
+    artifactId = "jackson-annotations";
+    groupId = "com.fasterxml.jackson.core";
+    sha256 = "1y3kwzdg1kl6aj4rmaglyygfnsijzbd6mihmw2ivsx0i6q7mimwj";
+  });
+  jackson-databind = (fetchMavenArtifact {
+    version = "2.8.6";
+    artifactId = "jackson-databind";
+    groupId = "com.fasterxml.jackson.core";
+    sha256 = "18xs9fn8mpvkg4p223ghdzn254r10bzyiaifdbwg3a7m5z51694j";
+  });
+};
+
+in stdenv.mkDerivation rec {
+  version = sdkVersion;
+  pname = "graaljs";
+  src = fetchFromGitHub {
+    owner = "graalvm";
+    repo = "graaljs";
+    rev = "vm-${version}";
+    sha256 = "1zzp1dg0g4p5gfns17hxn9dkmmxdr33ifyjqw6pxbjy8lhsjsigp";
+  };
+
+  mavenDepsCp = builtins.concatStringsSep ":" (builtins.map (p: p.jar or p) (builtins.attrValues mavenDeps));
+
+  buildInputs = [
+    graalvm ant mx
+  ];
+
+  patches = [];
+
+  buildPhase = ''
+    export CLASSPATH=''${CLASSPATH-}:${builtins.concatStringsSep ":" [
+      "${graalvm}/jre/lib/graal/graal-compiler-match-processor.jar"
+      "${graalvm}/jre/lib/graal/graal-nodeinfo-processor.jar"
+      "${graalvm}/jre/lib/graal/graal-options-processor.jar"
+      "${graalvm}/jre/lib/graal/graal-processor-common.jar"
+      "${graalvm}/jre/lib/graal/graal-replacements-processor.jar"
+      "${graalvm}/jre/lib/graal/graal-serviceprovider-processor.jar"
+      "${graalvm}/jre/lib/graalvm/launcher-common.jar"
+      "${graalvm}/jre/lib/truffle/locator.jar"
+      "${graalvm}/jre/lib/truffle/truffle-api.jar"
+      "${graalvm}/jre/lib/truffle/truffle-dsl-processor.jar"
+      "${graalvm}/jre/lib/truffle/truffle-tck.jar"
+      "${graalvm}/jre/languages/regex/tregex.jar"
+      "${graalvm}/jre/lib/boot/graal-sdk.jar"
+      "${graalvm}/jre/lib/ext/nashorn.jar"
+      mavenDepsCp
+    ]}
+
+    ## GRAAL-JS ##
+
+    cp ${ ./build-js.xml } build.xml
+    ant js-launcher
+    ant js-factory
+    ant js-scriptengine
+    ant js-graaljs
+    ant truffle-js-jdk8
+    ant truffle-js-snapshot-tool
+
+    mkdir -p $out/jre/languages/js
+    mkdir -p $out/jre/lib/boot
+    cp ${mavenDeps.asm-analysis.jar} $out/jre/languages/js/asm-analysis.jar
+    cp ${mavenDeps.asm-commons.jar} $out/jre/languages/js/asm-commons.jar
+    cp ${mavenDeps.asm-tree.jar} $out/jre/languages/js/asm-tree.jar
+    cp ${mavenDeps.asm-util.jar} $out/jre/languages/js/asm-util.jar
+    cp ${mavenDeps.asm.jar} $out/jre/languages/js/asm.jar
+    cp ${mavenDeps.icu4j.jar} $out/jre/languages/js/icu4j.jar
+    cp target/jar/graaljs-launcher.jar $out/jre/languages/js
+    cp target/jar/graaljs.jar $out/jre/languages/js
+    cp target/jar/graaljs-scriptengine.jar $out/jre/lib/boot
+    cp target/jar/truffle-js-snapshot-tool.jar $out/jre/languages/js
+    cp target/jar/truffle-js-jdk*.jar $out/jre/languages/js
+    cp src/com.oracle.truffle.js/src/com/oracle/truffle/js/runtime/resources/*.json \
+      $out/jre/languages/js
+
+    export TRUFFLE_JARS=${builtins.concatStringsSep ":" [
+      "$out/jre/languages/js/graaljs.jar"
+      "$out/jre/languages/js/graaljs-launcher.jar"
+      "$out/jre/languages/js/asm-analysis.jar"
+      "$out/jre/languages/js/asm-commons.jar"
+      "$out/jre/languages/js/asm-tree.jar"
+      "$out/jre/languages/js/asm-util.jar"
+      "$out/jre/languages/js/asm.jar"
+      "$out/jre/languages/js/icu4j.jar"
+    ]}
+
+   export IMAGE_CLASSPATH=''${TRUFFLE_JARS-}:${builtins.concatStringsSep ":" [
+     "${graalvm}/jre/languages/regex/tregex.jar"
+     "${graalvm}/jre/lib/graalvm/launcher-common.jar"
+     "${graalvm}/jre/lib/graal/graal-compiler-match-processor.jar"
+     "${graalvm}/jre/lib/graal/graal-nodeinfo-processor.jar"
+     "${graalvm}/jre/lib/graal/graal-options-processor.jar"
+     "${graalvm}/jre/lib/graal/graal-processor-common.jar"
+     "${graalvm}/jre/lib/graal/graal-replacements-processor.jar"
+     "${graalvm}/jre/lib/graal/graal-serviceprovider-processor.jar"
+     "${graalvm}/jre/lib/truffle/locator.jar"
+     "${graalvm}/jre/lib/truffle/truffle-api.jar"
+     "${graalvm}/jre/lib/truffle/truffle-dsl-processor.jar"
+     "${graalvm}/jre/lib/boot/graal-sdk.jar"
+     "${graalvm}/jre/lib/ext/nashorn.jar"
+   ]}
+
+    native-image -cp $out/jre/languages/js:$IMAGE_CLASSPATH \
+      -J-Xmx3G -H:MaxRuntimeCompileMethods=9000 \
+      -Djvmci.class.path.append=$out/jre/lib/boot/graaljs-scriptengine.jar \
+      -Djvmci.class.path.append=${graalvm}/jre/lib/boot/graal-sdk.jar \
+      -Dtruffle.class.path.append=$out/jre/lib/boot/graaljs-scriptengine.jar \
+      -Dtruffle.class.path.append=$out/jre/languages/js/graaljs.jar \
+      -Dtruffle.class.path.append=$out/jre/languages/js/graaljs-launcher.jar \
+      -Dtruffle.class.path.append=$out/jre/languages/js/icu4j.jar \
+      -Dtruffle.class.path.append=$out/jre/languages/js/asm.jar \
+      -Dtruffle.class.path.append=$out/jre/languages/js/asm-analysis.jar \
+      -Dtruffle.class.path.append=$out/jre/languages/js/asm-commons.jar \
+      -Dtruffle.class.path.append=$out/jre/languages/js/asm-util.jar \
+      -Dtruffle.class.path.append=$out/jre/languages/js/asm-tree.jar \
+      -Dpolyglot.image-build-time.PreinitializeContexts=js \
+      --language:regex -H:+AddAllCharsets \
+      -H:IncludeResourceBundles=jline.console.completer.CandidateListCompletionHandler \
+      -H:Path=$out/jre/languages/js \
+      -H:ReflectionConfigurationResources=./reflect-config.json \
+      -H:ResourceConfigurationResources=./resource-config.json \
+      --initialize-at-build-time=com.oracle.truffle.js,com.oracle.js.parser,com.oracle.truffle.trufflenode,com.oracle.truffle.regex \
+      --initialize-at-run-time=com.ibm.icu,com.oracle.js.parser.ECMAErrors \
+      com.oracle.truffle.js.shell.JSLauncher \
+      $out/jre/languages/js/bin/js
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    ln -s $out/jre/languages/js/bin/js $out/bin/js
+    # {builtins.concatStringsSep ";" (builtins.map (x: "cp -rf {x.jar} $out/jre/languages/js/{x.name}.jar") mavenDeps)}
+  '';
+
+  dontStrip = true;
+}
