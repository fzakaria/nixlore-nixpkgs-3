From: "Sophia Donataccio" <srdqty@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] mlton: adds mlton version 20180207
Date: Fri, 03 Aug 2018 01:59:10 +0000
Message-ID: <44386.patch.a130228fe87c@nixpkgs.nixlore.dev>
In-Reply-To: <44386@nixpkgs.nixlore.dev>
References: <44386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44386/commits/a130228fe87c06a75f2f19343caea6905f611388
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mlton/default.nix  | 10 +++++-
 .../compilers/mlton/from-git-source.nix       | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 3 files changed, 44 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/compilers/mlton/from-git-source.nix

diff --git a/pkgs/development/compilers/mlton/default.nix b/pkgs/development/compilers/mlton/default.nix
index a0662cd18a31..b32a817e20ac 100644
--- a/pkgs/development/compilers/mlton/default.nix
+++ b/pkgs/development/compilers/mlton/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchFromGitHub, patchelf, gmp }:
+{ stdenv, fetchurl, fetchgit, patchelf, gmp }:
 rec {
   mlton20130715 = import ./20130715.nix {
     inherit stdenv fetchurl patchelf gmp;
@@ -7,4 +7,12 @@ rec {
   mlton20180207Binary = import ./20180207-binary.nix {
     inherit stdenv fetchurl patchelf gmp;
   };
+
+  mlton20180207 = import ./from-git-source.nix {
+    mltonBootstrap = mlton20180207Binary;
+    version = "20180207";
+    rev = "on-20180207-release";
+    sha256 = "00rdd2di5x1dzac64il9z05m3fdzicjd3226wwjyynv631jj3q2a";
+    inherit stdenv fetchgit gmp;
+  };
 }
diff --git a/pkgs/development/compilers/mlton/from-git-source.nix b/pkgs/development/compilers/mlton/from-git-source.nix
new file mode 100644
index 000000000000..6678335b4b9c
--- /dev/null
+++ b/pkgs/development/compilers/mlton/from-git-source.nix
@@ -0,0 +1,33 @@
+{ fetchgit
+, gmp
+, mltonBootstrap
+, url ? "https://github.com/mlton/mlton"
+, rev
+, sha256
+, stdenv
+, version
+}:
+
+stdenv.mkDerivation {
+  name = "mlton-${version}";
+
+  src = fetchgit {
+    inherit url rev sha256;
+  };
+
+  buildInputs = [mltonBootstrap gmp];
+
+  preBuild = ''
+    makeFlagsArray=(
+      MLTON_VERSION="${version} ${rev}"
+      CC="$(type -p cc)"
+      PREFIX="$out"
+      WITH_GMP_INC_DIR="${gmp.dev}/include"
+      WITH_GMP_LIB_DIR="${gmp}/lib"
+      )
+  '';
+
+  doCheck = true;
+
+  meta = import ./meta.nix;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 539b84abd4e0..a221c194a246 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7164,7 +7164,8 @@ with pkgs;
 
   inherit (callPackage ../development/compilers/mlton {})
     mlton20130715
-    mlton20180207Binary;
+    mlton20180207Binary
+    mlton20180207;
 
   mlton = mlton20130715;
 
