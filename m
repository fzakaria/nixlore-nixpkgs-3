From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] doc: Remove explicit calls to "runHook" from the documentation
Date: Tue, 20 Oct 2026 10:27:32 +0000
Message-ID: <576327.patch.8c598cbf627b@nixpkgs.nixlore.dev>
In-Reply-To: <576327@nixpkgs.nixlore.dev>
References: <576327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576327/commits/8c598cbf627bd6671a1bef7da394af0b1a6edc67
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous rule of adding explicit runHook when overriding phases is
now reversed:

 - Hooks are run automatically now by stdenv.
 - Explicit "runHook" calls are deprecated.
 - There is a temporary work-around that makes sure that explicit
   "runHook" doesn't cause hooks to run twice.

In short: "runHook" is now implementation detail of stdenv, normal
packages don't need to know about it.
---
 doc/doc-support/lib-function-docs.nix         |  4 +-
 doc/doc-support/package.nix                   | 12 +++---
 doc/hooks/memcached-test-hook.section.md      | 13 ------
 doc/hooks/postgresql-test-hook.section.md     | 11 -----
 doc/hooks/redis-test-hook.section.md          | 13 ------
 doc/languages-frameworks/agda.section.md      |  4 --
 doc/languages-frameworks/dlang.section.md     |  2 -
 .../emscripten.section.md                     | 31 +-------------
 doc/languages-frameworks/java.section.md      | 10 -----
 .../javascript.section.md                     |  4 --
 doc/languages-frameworks/lisp.section.md      |  4 --
 doc/languages-frameworks/maven.section.md     | 40 -------------------
 doc/languages-frameworks/python.section.md    |  4 --
 doc/languages-frameworks/swift.section.md     | 12 ------
 doc/languages-frameworks/texlive.section.md   | 14 -------
 doc/packages/weechat.section.md               |  4 --
 doc/stdenv/stdenv.chapter.md                  | 10 -----
 pkgs/README.md                                |  1 -
 18 files changed, 9 insertions(+), 184 deletions(-)

diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
index 855cd6d0e3da..665ed5ec4f0b 100644
--- a/doc/doc-support/lib-function-docs.nix
+++ b/doc/doc-support/lib-function-docs.nix
@@ -20,8 +20,8 @@ stdenvNoCC.mkDerivation {
   '';
 
   installPhase = ''
-    runHook preInstall
+    runHook preInstall # /ci/pinned.json
 
-    runHook postInstall
+    runHook postInstall # /ci/pinned.json
   '';
 }
diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index 27b3e28db6f3..12aaa12831a1 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -123,18 +123,18 @@ stdenvNoCC.mkDerivation (
     '';
 
     buildPhase = ''
-      runHook preBuild
+      runHook preBuild # /ci/pinned.json
 
       nixos-render-docs manual html \
         ${lib.escapeShellArgs args} \
         manual.md \
         out/index.html
 
-      runHook postBuild
+      runHook postBuild # /ci/pinned.json
     '';
 
     installPhase = ''
-      runHook preInstall
+      runHook preInstall # /ci/pinned.json
 
       dest="$out/share/doc/nixpkgs"
       mkdir -p "$(dirname "$dest")"
@@ -149,7 +149,7 @@ stdenvNoCC.mkDerivation (
       echo "doc manual $dest index.html" >> $out/nix-support/hydra-build-products
       echo "doc manual $dest nixpkgs-manual.epub" >> $out/nix-support/hydra-build-products
 
-      runHook postInstall
+      runHook postInstall # /ci/pinned.json
     '';
 
     passthru = {
@@ -181,7 +181,7 @@ stdenvNoCC.mkDerivation (
         pname = "nixpkgs-manual-locations";
 
         buildPhase = ''
-          runHook preBuild
+          runHook preBuild # /ci/pinned.json
 
           nixos-render-docs manual html \
             ${lib.escapeShellArgs args} \
@@ -189,7 +189,7 @@ stdenvNoCC.mkDerivation (
             manual.md \
             out/index.html > "$out"
 
-          runHook postBuild
+          runHook postBuild # /ci/pinned.json
         '';
 
         dontInstall = true;
diff --git a/doc/hooks/memcached-test-hook.section.md b/doc/hooks/memcached-test-hook.section.md
index 6575d33b7e05..d0a38521df0c 100644
--- a/doc/hooks/memcached-test-hook.section.md
+++ b/doc/hooks/memcached-test-hook.section.md
@@ -13,19 +13,6 @@ stdenv.mkDerivation {
 }
 ```
 
-If you use a custom `checkPhase`, remember to add the `runHook` calls:
-```nix
-{
-  checkPhase = ''
-    runHook preCheck
-
-    # ... your tests
-
-    runHook postCheck
-  '';
-}
-```
-
 ## Variables {#sec-memcachedTestHook-variables}
 
 Bash-only variables:
diff --git a/doc/hooks/postgresql-test-hook.section.md b/doc/hooks/postgresql-test-hook.section.md
index 96917192c521..e91f1f880f95 100644
--- a/doc/hooks/postgresql-test-hook.section.md
+++ b/doc/hooks/postgresql-test-hook.section.md
@@ -20,17 +20,6 @@ stdenv.mkDerivation {
 }
 ```
 
-If you use a custom `checkPhase`, remember to add the `runHook` calls:
-```nix
-checkPhase ''
-  runHook preCheck
-
-  # ... your tests
-
-  runHook postCheck
-''
-```
-
 ## Variables {#sec-postgresqlTestHook-variables}
 
 The hook logic will read a number of variables and set them to a default value if unset or empty.
diff --git a/doc/hooks/redis-test-hook.section.md b/doc/hooks/redis-test-hook.section.md
index 3f5b0ba737d1..cfcce2026dd3 100644
--- a/doc/hooks/redis-test-hook.section.md
+++ b/doc/hooks/redis-test-hook.section.md
@@ -17,19 +17,6 @@ stdenv.mkDerivation {
 }
 ```
 
-If you use a custom `checkPhase`, remember to add the `runHook` calls:
-```nix
-{
-  checkPhase = ''
-    runHook preCheck
-
-    # ... your tests
-
-    runHook postCheck
-  '';
-}
-```
-
 ## Variables {#sec-redisTestHook-variables}
 
 The hook logic will read the following variables and set them to a default value if unset or empty.
diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
index 9f19229fac05..c86ae7aa1d3b 100644
--- a/doc/languages-frameworks/agda.section.md
+++ b/doc/languages-frameworks/agda.section.md
@@ -216,12 +216,8 @@ mkDerivation {
   libraryName = "IAL-1.3";
 
   buildPhase = ''
-    runHook preBuild
-
     patchShebangs find-deps.sh
     make
-
-    runHook postBuild
   '';
 }
 ```
diff --git a/doc/languages-frameworks/dlang.section.md b/doc/languages-frameworks/dlang.section.md
index 34106e5cce14..693d0ce113f2 100644
--- a/doc/languages-frameworks/dlang.section.md
+++ b/doc/languages-frameworks/dlang.section.md
@@ -35,9 +35,7 @@ buildDubPackage rec {
   ];
 
   installPhase = ''
-    runHook preInstall
     install -Dm755 btdu -t $out/bin
-    runHook postInstall
   '';
 }
 ```
diff --git a/doc/languages-frameworks/emscripten.section.md b/doc/languages-frameworks/emscripten.section.md
index aaf464e878c7..c0b183fe5b09 100644
--- a/doc/languages-frameworks/emscripten.section.md
+++ b/doc/languages-frameworks/emscripten.section.md
@@ -48,36 +48,23 @@ One advantage is that when `pkgs.zlib` is updated, it will automatically update
   configurePhase = ''
     # FIXME: Some tests require writing at $HOME
     HOME=$TMPDIR
-    runHook preConfigure
 
     #export EMCC_DEBUG=2
     emconfigure ./configure --prefix=$out --shared
-
-    runHook postConfigure
   '';
 
   dontStrip = true;
   outputs = [ "out" ];
 
   buildPhase = ''
-    runHook preBuild
-
     emmake make
-
-    runHook postBuild
   '';
 
   installPhase = ''
-    runHook preInstall
-
     emmake make install
-
-    runHook postInstall
   '';
 
   checkPhase = ''
-    runHook preCheck
-
     echo "================= testing zlib using node ================="
 
     echo "Compiling a custom test"
@@ -96,8 +83,6 @@ One advantage is that when `pkgs.zlib` is updated, it will automatically update
       echo "it seems to work! very good."
     fi
     echo "================= /testing zlib using node ================="
-
-    runHook postCheck
   '';
 
   postPatch = pkgs.lib.optionalString pkgs.stdenv.hostPlatform.isDarwin ''
@@ -145,8 +130,6 @@ pkgs.buildEmscriptenPackage {
   };
 
   configurePhase = ''
-    runHook preConfigure
-
     rm -f fastXmlLint.js*
     # a fix for ERROR:root:For asm.js, TOTAL_MEMORY must be a multiple of 16MB, was 234217728
     # https://gitlab.com/odfplugfest/xmlmirror/issues/8
@@ -156,16 +139,10 @@ pkgs.buildEmscriptenPackage {
     sed -e "s/\$(JSONC_LDFLAGS) \$(ZLIB_LDFLAGS) \$(LIBXML20_LDFLAGS)/\$(JSONC_LDFLAGS) \$(LIBXML20_LDFLAGS) \$(ZLIB_LDFLAGS) /g" -i Makefile.emEnv
     # https://gitlab.com/odfplugfest/xmlmirror/issues/11
     sed -e "s/-o fastXmlLint.js/-s EXTRA_EXPORTED_RUNTIME_METHODS='[\"ccall\", \"cwrap\"]' -o fastXmlLint.js/g" -i Makefile.emEnv
-
-    runHook postConfigure
   '';
 
   buildPhase = ''
-    runHook preBuild
-
     make -f Makefile.emEnv
-
-    runHook postBuild
   '';
 
   outputs = [
@@ -174,8 +151,6 @@ pkgs.buildEmscriptenPackage {
   ];
 
   installPhase = ''
-    runHook preInstall
-
     mkdir -p $out/share
     mkdir -p $doc/share/${name}
 
@@ -189,14 +164,10 @@ pkgs.buildEmscriptenPackage {
     cp *.json $out/share
     cp *.rng $out/share
     cp README.md $doc/share/${name}
-
-    runHook postInstall
   '';
 
   checkPhase = ''
-    runHook preCheck
-
-    runHook postCheck
+    ...
   '';
 }
 ```
diff --git a/doc/languages-frameworks/java.section.md b/doc/languages-frameworks/java.section.md
index cffa3779ea7d..6be7378af30a 100644
--- a/doc/languages-frameworks/java.section.md
+++ b/doc/languages-frameworks/java.section.md
@@ -18,18 +18,12 @@ stdenv.mkDerivation {
   ];
 
   buildPhase = ''
-    runHook preBuild
     ant # build the project using ant
-    runHook postBuild
   '';
 
   installPhase = ''
-    runHook preInstall
-
     # copy generated jar file(s) to an appropriate location in $out
     install -Dm644 build/foo.jar $out/share/java/foo.jar
-
-    runHook postInstall
   '';
 }
 ```
@@ -69,13 +63,9 @@ script to run it using a JRE. You can use `makeWrapper` for this:
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
-    runHook preInstall
-
     mkdir -p $out/bin
     makeWrapper ${lib.getExe jre} $out/bin/foo \
       --add-flags "-cp $out/share/java/foo.jar org.foo.Main"
-
-    runHook postInstall
   '';
 }
 ```
diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index eb4e5587a3b1..46e26eaeb172 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -443,11 +443,7 @@ For these projects, build with `pnpm --filter=<pnpm workspace name> build`, beca
 ```nix
 {
   buildPhase = ''
-    runHook preBuild
-
     pnpm --filter=@astrojs/language-server build
-
-    runHook postBuild
   '';
 }
 ```
diff --git a/doc/languages-frameworks/lisp.section.md b/doc/languages-frameworks/lisp.section.md
index bf5aa50bf6b9..57fb7718d15c 100644
--- a/doc/languages-frameworks/lisp.section.md
+++ b/doc/languages-frameworks/lisp.section.md
@@ -57,11 +57,7 @@ Such a Lisp can be now used e.g. to compile your sources:
 ```nix
 {
   buildPhase = ''
-    runHook preBuild
-
     ${lib.getExe sbcl'} --load my-build-file.lisp
-
-    runHook postBuild
   '';
 }
 ```
diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
index 9733d75484d9..65861891f71c 100644
--- a/doc/languages-frameworks/maven.section.md
+++ b/doc/languages-frameworks/maven.section.md
@@ -33,15 +33,11 @@ maven.buildMavenPackage (finalAttrs: {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
-    runHook preInstall
-
     mkdir -p $out/bin $out/share/jd-cli
     install -Dm644 jd-cli/target/jd-cli.jar $out/share/jd-cli
 
     makeWrapper ${lib.getExe jre} $out/bin/jd-cli \
       --add-flags "-jar $out/share/jd-cli/jd-cli.jar"
-
-    runHook postInstall
   '';
 
   meta = {
@@ -205,15 +201,11 @@ maven_4.buildMavenPackage (finalAttrs: {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
-    runHook preInstall
-
     mkdir -p $out/bin $out/share/jd-cli
     install -Dm644 jd-cli/target/jd-cli.jar $out/share/jd-cli
 
     makeWrapper ${lib.getExe jre} $out/bin/jd-cli \
       --add-flags "-jar $out/share/jd-cli/jd-cli.jar"
-
-    runHook postInstall
   '';
 
   meta = {
@@ -358,24 +350,16 @@ stdenv.mkDerivation {
   buildInputs = [ maven ];
   src = ./.; # or fetchFromGitHub, cleanSourceWith, etc
   buildPhase = ''
-    runHook preBuild
-
     mvn package -Dmaven.repo.local=$out
-
-    runHook postBuild
   '';
 
   # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
   installPhase = ''
-    runHook preInstall
-
     find $out -type f \
       -name \*.lastUpdated -or \
       -name resolver-status.properties -or \
       -name _remote.repositories \
       -delete
-
-    runHook postInstall
   '';
 
   # don't do any fixup
@@ -431,20 +415,12 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ maven ];
 
   buildPhase = ''
-    runHook preBuild
-
     echo "Using repository ${repository}"
     mvn --offline -Dmaven.repo.local=${repository} package;
-
-    runHook postBuild
   '';
 
   installPhase = ''
-    runHook preInstall
-
     install -Dm644 target/${finalAttrs.pname}-${finalAttrs.version}.jar $out/share/java
-
-    runHook postInstall
   '';
 })
 ```
@@ -504,17 +480,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ maven ];
 
   buildPhase = ''
-    runHook preBuild
-
     echo "Using repository ${repository}"
     mvn --offline -Dmaven.repo.local=${repository} package;
-
-    runHook postBuild
   '';
 
   installPhase = ''
-    runHook preInstall
-
     mkdir -p $out/bin
 
     classpath=$(find ${repository} -name "*.jar" -printf ':%h/%f');
@@ -524,8 +494,6 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper ${lib.getExe jre} $out/bin/maven-demo \
           --add-flags "-classpath $out/share/java/maven-demo-${finalAttrs.version}.jar:''${classpath#:}" \
           --add-flags "Main"
-
-    runHook postInstall
   '';
 })
 ```
@@ -598,17 +566,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ maven ];
 
   buildPhase = ''
-    runHook preBuild
-
     echo "Using repository ${repository}"
     mvn --offline -Dmaven.repo.local=${repository} package;
-
-    runHook postBuild
   '';
 
   installPhase = ''
-    runHook preInstall
-
     mkdir -p $out/bin
 
     # create a symbolic link for the repository directory
@@ -619,8 +581,6 @@ stdenv.mkDerivation (finalAttrs: {
     # this should be the paths from the dependency derivation
     makeWrapper ${lib.getExe jre} $out/bin/maven-demo \
           --add-flags "-jar $out/share/java/maven-demo-${finalAttrs.version}.jar"
-
-    runHook postInstall
   '';
 })
 ```
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 84acebb5ed5f..acc4350c3e5f 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1362,11 +1362,7 @@ test run would be:
 {
   nativeCheckInputs = [ pytest ];
   checkPhase = ''
-    runHook preCheck
-
     pytest
-
-    runHook postCheck
   '';
 }
 ```
diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
index 8f986586f56c..75da2e4e5627 100644
--- a/doc/languages-frameworks/swift.section.md
+++ b/doc/languages-frameworks/swift.section.md
@@ -143,24 +143,16 @@ stdenv.mkDerivation (finalAttrs: {
   # The helper provides a configure snippet that will prepare all dependencies
   # in the correct place, where SwiftPM expects them.
   configurePhase = ''
-    runHook preConfigure
-
     ${generated.configure}
-
-    runHook postConfigure
   '';
 
   installPhase = ''
-    runHook preInstall
-
     # This is a special function that invokes swiftpm to find the location
     # of the binaries it produced.
     binPath="$(swiftpmBinPath)"
     # Now perform any installation steps.
     mkdir -p $out/bin
     cp $binPath/myproject $out/bin/
-
-    runHook postInstall
   '';
 })
 ```
@@ -194,16 +186,12 @@ A special function `swiftpmMakeMutable` is available to replace the symlink with
 ```nix
 {
   configurePhase = ''
-    runHook preConfigure
-
     ${generated.configure}
 
     # Replace the dependency symlink with a writable copy.
     swiftpmMakeMutable swift-crypto
     # Now apply a patch.
     patch -p1 -d .build/checkouts/swift-crypto -i ${./some-fix.patch}
-
-    runHook postConfigure
   '';
 }
 ```
diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
index 391cb48633c3..0e10b1328ecc 100644
--- a/doc/languages-frameworks/texlive.section.md
+++ b/doc/languages-frameworks/texlive.section.md
@@ -69,9 +69,7 @@ There is a TeX Live packaging that lives entirely under attribute `texlive`.
     inherit (finalAttrs.src) pname version;
 
     installPhase = ''
-      runHook preInstall
       install -Dm644 $src/fonts/opentype/nowacki/iwona/*.otf -t $out/share/fonts/opentype
-      runHook postInstall
     '';
   })
   ```
@@ -118,13 +116,9 @@ let
     ];
 
     unpackPhase = ''
-      runHook preUnpack
-
       for _src in $srcs; do
         cp "$_src" $(stripHash "$_src")
       done
-
-      runHook postUnpack
     '';
 
     nativeBuildInputs = [
@@ -146,20 +140,14 @@ let
     dontConfigure = true;
 
     buildPhase = ''
-      runHook preBuild
-
       # Generate the style files
       latex foiltex.ins
 
       # Generate the documentation
       latexmk -pdf foiltex.dtx
-
-      runHook postBuild
     '';
 
     installPhase = ''
-      runHook preInstall
-
       path="$tex/tex/latex/foiltex"
       mkdir -p "$path"
       cp *.{cls,def,clo,sty} "$path/"
@@ -167,8 +155,6 @@ let
       path="$texdoc/doc/tex/latex/foiltex"
       mkdir -p "$path"
       cp *.pdf "$path/"
-
-      runHook postInstall
     '';
 
     meta = {
diff --git a/doc/packages/weechat.section.md b/doc/packages/weechat.section.md
index 60e99302879a..6ba6a188522a 100644
--- a/doc/packages/weechat.section.md
+++ b/doc/packages/weechat.section.md
@@ -112,13 +112,9 @@ stdenv.mkDerivation {
     "bar.lua"
   ];
   installPhase = ''
-    runHook preInstall
-
     mkdir $out/share
     cp foo.py $out/share
     cp bar.lua $out/share
-
-    runHook postInstall
   '';
 }
 ```
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index c8bb535b30d7..17b21e23d7b9 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -58,20 +58,12 @@ stdenv.mkDerivation {
   # ...
 
   buildPhase = ''
-    runHook preBuild
-
     gcc foo.c -o foo
-
-    runHook postBuild
   '';
 
   installPhase = ''
-    runHook preInstall
-
     mkdir -p $out/bin
     cp foo $out/bin
-
-    runHook postInstall
   '';
 }
 ```
@@ -598,8 +590,6 @@ This generic command either invokes a script at *buildCommandPath*, or a *buildC
 
 Each phase can be overridden in its entirety either by setting the environment variable `namePhase` to a string containing some shell commands to be executed, or by redefining the shell function `namePhase`. The former is convenient to override a phase from the derivation, while the latter is convenient from a build script. However, typically one only wants to *add* some commands to a phase, e.g. by defining `postInstall` or `preFixup`, as skipping some of the default actions may have unexpected consequences. The default script for each phase is defined in the file `pkgs/stdenv/generic/setup.sh`.
 
-When overriding a phase, for example `installPhase`, it is important to start with `runHook preInstall` and end it with `runHook postInstall`, otherwise `preInstall` and `postInstall` will not be run. Even if you don't use them directly, it is good practice to do so anyways for downstream users who would want to add a `postInstall` by overriding your derivation.
-
 While inside an interactive `nix-shell`, if you wanted to run all phases in the order they would be run in an actual build, you can invoke `genericBuild` yourself.
 
 ### Controlling phases {#ssec-controlling-phases}
diff --git a/pkgs/README.md b/pkgs/README.md
index d3df20135db7..f26063d1b72d 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -1273,7 +1273,6 @@ Sample template for a new package review is provided below.
 - [ ] source is fetched using the appropriate function
 - [ ] the motives for any special packaging choices are documented
 - [ ] the list of `phases` is not overridden
-- [ ] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
 - [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
 - [ ] patches that are remotely available are fetched rather than vendored
 
