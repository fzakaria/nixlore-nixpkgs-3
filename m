From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] Change wrapping strategy
Date: Thu, 04 Jul 2019 22:53:30 +0000
Message-ID: <64319.patch.adbaa6bed87e@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319/commits/adbaa6bed87e23c92cbc312c2d175eb85b39e4c8
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/cling/default.nix            | 33 ++++++++-----------
 pkgs/development/interpreters/cling/flags.nix | 28 ++++++++++++++++
 2 files changed, 41 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/development/interpreters/cling/flags.nix

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index 6ffc51bf3b9b..1458274146d8 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -8,8 +8,8 @@
   fetchgit,
   makeWrapper,
   runCommand,
-  glibc,
   llvmPackages_5,
+  callPackage,
 
   # Provide flags to Cling to prevent it from looking for system include paths,
   # and pass it the paths to glibc and the LLVM C++
@@ -23,8 +23,7 @@
 let
   # For using cling as a library (i.e. with xeus-cling)
   clingFull = clangStdenv.mkDerivation rec {
-    pname = "cling";
-    version = "0.7";
+    name = "cling";
 
     src = fetchgit {
       url = "http://root.cern.ch/git/clang.git";
@@ -68,22 +67,6 @@ let
 
       make -j8
     '';
-
-    installPhase = ''
-      make install
-
-      if [[ ${toString isolate} ]]; then
-        wrapProgram $out/bin/cling \
-            --add-flags "-nostdinc -nostdinc++" \
-            --add-flags "-I $out/include" \
-            --add-flags "-I ${glibc.dev}/include" \
-            --add-flags "-I ${llvmPackages_5.libcxx}/include/c++/v1" \
-            --add-flags "-I $out/lib/clang/5.0.2/include" \
-            --add-flags "-L $out/lib" \
-            --add-flags "-L ${llvmPackages_5.libcxx}/lib" \
-            --add-flags "-l ${llvmPackages_5.libcxx}/lib/libc++.so"
-      fi
-    '';
   };
 
   # For using Cling as a standalone executable
@@ -103,6 +86,16 @@ let
     cp -r share/cling $out/share
   '';
 
+  baseCling = if standalone then clingStandalone else clingFull;
+
 in
 
-if standalone then clingStandalone else clingFull
+if isolate then
+  runCommand (if standalone then "cling-standalone-isolated" else "cling-full-isolated") {
+    buildInputs = [makeWrapper];
+  } ''
+    makeWrapper ${baseCling}/bin/cling $out/bin/cling \
+      --add-flags "${clangStdenv.lib.concatStringsSep " " (callPackage ./flags.nix {cling = baseCling;})}"
+  ''
+else
+  baseCling
diff --git a/pkgs/development/interpreters/cling/flags.nix b/pkgs/development/interpreters/cling/flags.nix
new file mode 100644
index 000000000000..bce1e2a4e9a9
--- /dev/null
+++ b/pkgs/development/interpreters/cling/flags.nix
@@ -0,0 +1,28 @@
+{cling, llvmPackages_5, glibc}:
+
+# This file contains a list of flags used to "isolate" a Cling installation.
+# This means
+# a) prevent it from searching for system include files and libs
+# b) provide it with the include files and libs it needs (C and C++ standard library)
+
+# This is provided as a separate file because it's handy to be able to be able to pass them
+# to tools that wrap Cling, particularly Jupyter kernels such as xeus-cling and the built-in
+# jupyter-cling-kernel.
+
+# Both of these use Cling as a library by linking against libclingJupyter.so, so the
+# makeWrapper approach to wrapping the binary doesn't work.
+# Thus, if you're packaging a Jupyter kernel, you either need to pass these flags as extra
+# args to xcpp (for xeus-cling) or put them in the environment variable CLING_OPTS
+# (for jupyter-cling-kernel)
+
+[
+  "-nostdinc"
+  "-nostdinc++"
+  "-I" "${cling}/include"
+  "-I" "${glibc.dev}/include"
+  "-I" "${llvmPackages_5.libcxx}/include/c++/v1"
+  "-I" "${cling}/lib/clang/5.0.2/include"
+  "-L" "${cling}/lib"
+  "-L" "${llvmPackages_5.libcxx}/lib"
+  "-l" "${llvmPackages_5.libcxx}/lib/libc++.so"
+]
