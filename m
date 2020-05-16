From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix graalvm-19.2.1 build * fix xcode build related bug on darwin * print graalvm-native build log by default * fix graal-nodejs runner shortcut
Date: Sat, 16 May 2020 17:06:20 +0000
Message-ID: <87958.patch.f7406f98da4c@nixpkgs.nixlore.dev>
In-Reply-To: <87958@nixpkgs.nixlore.dev>
References: <87958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87958/commits/f7406f98da4c75c3e01f25e2990934a6f2c53955
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/graalvm/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
index b3066b3098cb..16c2bb92de5c 100644
--- a/pkgs/development/compilers/graalvm/default.nix
+++ b/pkgs/development/compilers/graalvm/default.nix
@@ -310,6 +310,8 @@ in rec {
       # darwin: https://github.com/oracle/graal/issues/1816
       substituteInPlace src/share/vm/code/compiledIC.cpp \
         --replace 'entry == false' '*entry == false'
+      substituteInPlace make/bsd/makefiles/saproc.make \
+        --replace 'shell xcrun --show-sdk-path' 'shell echo'
     '';
     hardeningDisable = [ "fortify" ];
     NIX_CFLAGS_COMPILE = toString (lib.optional stdenv.isDarwin [
@@ -410,8 +412,9 @@ in rec {
       substituteInPlace substratevm/src/com.oracle.svm.hosted/src/com/oracle/svm/hosted/image/CCLinkerInvocation.java \
         --replace 'cmd.add("-v");' 'cmd.add("-v"); cmd.add("-L${zlib}/lib");'
 
-      # For debugging native-image build, add this replace statement on CCompilerInvoker.java
-      # --replace '(String line : lines) {' '(String line : lines) {System.out.println("DEBUG: " + line);'
+      # Always print compiler errors/warnings (this makes debugging in nix much more plesant)
+      substituteInPlace substratevm/src/com.oracle.svm.hosted/src/com/oracle/svm/hosted/c/codegen/CCompilerInvoker.java \
+        --replace '(String line : lines) {' '(String line : lines) {System.out.println(line);'
       ${if stdenv.isLinux then ''
           substituteInPlace substratevm/src/com.oracle.svm.hosted/src/com/oracle/svm/hosted/c/codegen/CCompilerInvoker.java \
             --replace 'command.add(Platform.includedIn(Platform.WINDOWS.class) ? "CL" : "gcc");' \
@@ -468,8 +471,10 @@ in rec {
         export NIX_ENFORCE_PURITY=0
       ''}
       ( cd vm
-        mx-internal -v --suite sdk --suite compiler --suite vm --suite tools --suite regex --suite truffle \
-                       --dynamicimports /substratevm,/sulong,graal-js,graalpython,fastr,truffleruby build
+        mx-internal -v --max-cpus 1 \
+          --suite sdk --suite compiler --suite vm --suite tools --suite regex --suite truffle \
+          --dynamicimports substratevm,sulong,graal-js,graal-nodejs,graalpython,fastr,truffleruby \
+          build
       )
     '';
 
