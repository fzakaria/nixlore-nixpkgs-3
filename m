From: "Taylor \"Nekroze\" Lawson" <tlawson@nekroze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Added ldc package
Date: Fri, 20 May 2016 11:39:23 +0000
Message-ID: <15572.patch.b8dd887a4d52@nixpkgs.nixlore.dev>
In-Reply-To: <15572@nixpkgs.nixlore.dev>
References: <15572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15572/commits/b8dd887a4d52e19db208443845f837786aed100e
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ldc/default.nix    | 32 +++++++++++++++++++
 .../tools/build-managers/dub/default.nix      |  3 +-
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 35 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/compilers/ldc/default.nix

diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
new file mode 100644
index 000000000000..a3e63924661d
--- /dev/null
+++ b/pkgs/development/compilers/ldc/default.nix
@@ -0,0 +1,32 @@
+{stdenv, lib, fetchgit, cmake, libconfig, llvm, gcc6}:
+
+stdenv.mkDerivation rec {
+  name = "ldc-${version}";
+  version = "0.17.1";
+
+  src = fetchgit {
+    url = "https://github.com/ldc-developers/ldc.git";
+    rev = "refs/tags/v${version}";
+    sha256 = "1jbvl4iv7r50lxrdiqpdgp5b0kv3igy9sz12cyr3nkjs0fkr54sx";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [cmake libconfig llvm];
+
+  enableParallelBuilding = true;
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DCMAKE_CXX_FLAGS_RELEASE=-std=c++11"
+    "-DLLVM_ROOT_DIR=${llvm}"
+    "-DCMAKE_C_COMPILER=${gcc6}/bin/cc"
+    "-DCMAKE_CXX_COMPILER=${gcc6}/bin/g++"
+  ];
+
+  meta = {
+    description = "The LLVM-based D compiler.";
+    hompage = https://wiki.dlang.org/LDC;
+    downloadPage = https://github.com/ldc-developers/ldc;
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
index fecad0b7af93..8d18944b2876 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1322,6 +1322,8 @@ in
 
   dmd = callPackage ../development/compilers/dmd { };
 
+  ldc = callPackage ../development/compilers/ldc { };
+
   dmg2img = callPackage ../tools/misc/dmg2img { };
 
   docbook2odf = callPackage ../tools/typesetting/docbook2odf {
