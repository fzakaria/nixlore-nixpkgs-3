From: "Taylor \"Nekroze\" Lawson" <tlawson@nekroze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Added ldc-calypso package
Date: Fri, 20 May 2016 11:46:50 +0000
Message-ID: <15574.patch.cc91d802f942@nixpkgs.nixlore.dev>
In-Reply-To: <15574@nixpkgs.nixlore.dev>
References: <15574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15574/commits/cc91d802f942b0a132d63ff26b05bc43b768e503
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ldc/calypso.nix    | 36 +++++++++++++++++++
 .../tools/build-managers/dub/default.nix      |  3 +-
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 39 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/compilers/ldc/calypso.nix

diff --git a/pkgs/development/compilers/ldc/calypso.nix b/pkgs/development/compilers/ldc/calypso.nix
new file mode 100644
index 000000000000..4c9d76b8465a
--- /dev/null
+++ b/pkgs/development/compilers/ldc/calypso.nix
@@ -0,0 +1,36 @@
+{stdenv, lib, fetchgit, cmake, libconfig, llvm_36, gcc6}:
+
+stdenv.mkDerivation rec {
+  name = "ldc-calypso-${version}";
+  version = "0.17.1";
+
+  src = fetchgit {
+    url = "https://github.com/Syniurge/Calypso.git";
+    rev = "af189b9da8520f872fe8c034a8f42e793a06cbb9";
+    sha256 = "1y36dvdcikbdxlvn0dy22rdpm0ps6f0vrw3qsw0vh9f318jsv21i";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [cmake libconfig llvm_36];
+
+  enableParallelBuilding = true;
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DCMAKE_CXX_FLAGS_RELEASE=-std=c++11"
+    "-DLLVM_ROOT_DIR=${llvm_36}"
+    "-DCMAKE_C_COMPILER=${gcc6}/bin/cc"
+    "-DCMAKE_CXX_COMPILER=${gcc6}/bin/g++"
+  ];
+
+  postInstall = ''
+    cp $out/bin/ldc2 $out/bin/ldc2-calypso
+  '';
+
+  meta = {
+    description = "LDC fork to experiment direct interfacing with C++.";
+    hompage = https://github.com/Syniurge/Calypso;
+    priority = 10;
+    platforms = stdenv.lib.platforms.unix;
+    license = stdenv.lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
index 5394829a8308..abd9fb59f6e8 100644
--- a/pkgs/development/tools/build-managers/dub/default.nix
+++ b/pkgs/development/tools/build-managers/dub/default.nix
@@ -11,8 +11,7 @@ stdenv.mkDerivation {
     owner = "D-Programming-Language";
   };
 
-  buildInputs = [ curl ];
-  propagatedBuildInputs = [ gcc dmd ];
+  buildInputs = [ curl gcc dmd ];
 
   buildPhase = ''
       # Avoid that the version file is overwritten
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fecad0b7af93..f8f6b225e0be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1322,6 +1322,8 @@ in
 
   dmd = callPackage ../development/compilers/dmd { };
 
+  ldc-calypso = callPackage ../development/compilers/ldc/calypso.nix { };
+
   dmg2img = callPackage ../tools/misc/dmg2img { };
 
   docbook2odf = callPackage ../tools/typesetting/docbook2odf {
