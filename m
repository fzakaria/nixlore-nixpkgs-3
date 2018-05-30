From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] castxml can't find it
Date: Wed, 30 May 2018 17:07:38 +0000
Message-ID: <41264.patch.2eff123b0c85@nixpkgs.nixlore.dev>
In-Reply-To: <41264@nixpkgs.nixlore.dev>
References: <41264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41264/commits/2eff123b0c85180e2185935b3e16428854caaf6a
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/networking/ns3/default.nix    |  8 +++++++-
 pkgs/development/python-modules/cxxfilt/default.nix | 12 +++++++++++-
 pkgs/development/tools/castxml/default.nix          |  4 +++-
 pkgs/top-level/all-packages.nix                     | 13 +++++++++++--
 4 files changed, 32 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/science/networking/ns3/default.nix b/pkgs/development/libraries/science/networking/ns3/default.nix
index 085a75cd3636..4d5355341eaf 100644
--- a/pkgs/development/libraries/science/networking/ns3/default.nix
+++ b/pkgs/development/libraries/science/networking/ns3/default.nix
@@ -55,7 +55,13 @@ stdenv.mkDerivation rec {
     ++ stdenv.lib.optional enableDoxygen [ doxygen graphviz imagemagick ]
     ++ stdenv.lib.optional withManual [ dia tetex ghostscript texlive.combined.scheme-medium ];
 
-  propagatedBuildInputs = [ gcc6 pythonEnv ];
+  propagatedBuildInputs = [
+    stdenv.cc
+    # gcc6
+    pythonEnv
+  ];
+
+
 
   postPatch = ''
     patchShebangs ./waf
diff --git a/pkgs/development/python-modules/cxxfilt/default.nix b/pkgs/development/python-modules/cxxfilt/default.nix
index 9c72677a8c6f..d6f689cace2f 100644
--- a/pkgs/development/python-modules/cxxfilt/default.nix
+++ b/pkgs/development/python-modules/cxxfilt/default.nix
@@ -10,8 +10,18 @@ buildPythonPackage rec {
     sha256 = "1mkxiaw8p9vwmk7np63hjnmkb327454jyrg8lcfbwfahmqk1zi3v";
   };
 
+
+  # see https://github.com/NixOS/nixpkgs/issues/7307
+  patchPhase = stdenv.lib.optionalString stdenv.isLinux ''
+      substituteInPlace cxxfilt/__init__.py --replace \
+        "find_any_library('c')" "'${stdenv.glibc}/lib/libc.so.6'"
+
+      substituteInPlace cxxfilt/__init__.py --replace \
+        "find_any_library('c++', 'stdc++')" "'${stdenv.cc.cc.lib}/lib/libstdc++.so.6'"
+  '';
+
+
   buildInputs = [ setuptools_scm ];
-  # propagatedBuildInputs = [ cxxfilt pygccxml ];
 
   checkInputs = [ pytest ];
 
diff --git a/pkgs/development/tools/castxml/default.nix b/pkgs/development/tools/castxml/default.nix
index aea94633bae3..c0587ee50d78 100644
--- a/pkgs/development/tools/castxml/default.nix
+++ b/pkgs/development/tools/castxml/default.nix
@@ -28,7 +28,9 @@ stdenv.mkDerivation rec {
     llvmPackages.llvm
   ] ++ stdenv.lib.optionals withMan [ pythonPackages.sphinx ];
 
-  propagatedbuildInputs = [ llvmPackages.libclang ];
+  propagatedbuildInputs = [ llvmPackages.libclang
+    llvmPackages.libcxx
+  ];
 
   # 97% tests passed, 96 tests failed out of 2866
   # mostly because it checks command line and nix append -isystem and all
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77de52c22a24..21a1f92e2d0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -112,7 +112,9 @@ with pkgs;
 
   buildMaven = callPackage ../build-support/build-maven.nix {};
 
-  castxml = callPackage ../development/tools/castxml { };
+  castxml = callPackage ../development/tools/castxml {
+     stdenv = clangStdenv;
+  };
 
   cmark = callPackage ../development/libraries/cmark { };
 
@@ -21716,7 +21718,14 @@ with pkgs;
 
   megam = callPackage ../applications/science/misc/megam { };
 
-  ns-3 = callPackage ../development/libraries/science/networking/ns3 { };
+  ns-3 = callPackage ../development/libraries/science/networking/ns3 {
+    # generates
+#/nix/store/ng5kbr6kmh979qaachifbsbblydrcmqc-gcc-7.3.0/include/c++/7.3.0/ext/hash_map:60:10: fatal error: 'backward_warning.h' file not found
+##include "backward_warning.h"
+#         ^~~~~~~~~~~~~~~~~~~~
+
+#        stdenv = clangStdenv;
+  };
 
   root = callPackage ../applications/science/misc/root {
     inherit (darwin.apple_sdk.frameworks) Cocoa OpenGL;
