From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stdenv: set soname for libraries to absolute path
Date: Thu, 16 Aug 2018 08:36:24 +0000
Message-ID: <45105.patch.9061f5d5abb1@nixpkgs.nixlore.dev>
In-Reply-To: <45105@nixpkgs.nixlore.dev>
References: <45105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45105/commits/9061f5d5abb1aab25df9a33f989d85870328f133
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #24844
---
 pkgs/build-support/setup-hooks/set-soname.sh     | 8 ++++++++
 pkgs/development/compilers/gcc/6/default.nix     | 2 ++
 pkgs/development/libraries/glibc/common.nix      | 2 ++
 pkgs/development/tools/misc/binutils/default.nix | 1 +
 pkgs/stdenv/generic/default.nix                  | 1 +
 5 files changed, 14 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/set-soname.sh

diff --git a/pkgs/build-support/setup-hooks/set-soname.sh b/pkgs/build-support/setup-hooks/set-soname.sh
new file mode 100644
index 000000000000..5a408905e8ae
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/set-soname.sh
@@ -0,0 +1,8 @@
+[[ -z "$noAbsoluteSoname" ]] && fixupOutputHooks+=(_doAbsoluteSoname)
+
+_doAbsoluteSoname() {
+    echo "Making sonames absolute"
+    if test -d "$prefix" ; then
+        find "$prefix" -type f '(' -name "lib*.so.*" -or -name 'lib*.so' ')' -not -name 'ld*' -exec patchelf --set-soname {} {} ';'
+    fi
+}
diff --git a/pkgs/development/compilers/gcc/6/default.nix b/pkgs/development/compilers/gcc/6/default.nix
index 0fb390758954..060b8123c185 100644
--- a/pkgs/development/compilers/gcc/6/default.nix
+++ b/pkgs/development/compilers/gcc/6/default.nix
@@ -162,6 +162,8 @@ stdenv.mkDerivation ({
 
   builder = ../builder.sh;
 
+  noAbsoluteSoname = true;
+
   src = fetchurl {
     url = "mirror://gnu/gcc/gcc-${version}/gcc-${version}.tar.xz";
     sha256 = "1m0lr7938lw5d773dkvwld90hjlcq2282517d1gwvrfzmwgg42w5";
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 8b4a213aae05..8a6c18140278 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -145,6 +145,8 @@ stdenv.mkDerivation ({
   # prevent a retained dependency on the bootstrap tools in the stdenv-linux
   # bootstrap.
   BASH_SHELL = "/bin/sh";
+
+  noAbsoluteSoname = true;
 }
 
 // (removeAttrs args [ "withLinuxHeaders" "withGd" ]) //
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 890ff7b64a91..ddc895b8900e 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -78,6 +78,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ zlib ];
 
   inherit noSysDirs;
+  noAbsoluteSoname = true;
 
   preConfigure = ''
     # Clear the default library search path.
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 2eac9e58daa6..a7d0d33686ab 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -47,6 +47,7 @@ let
       ../../build-support/setup-hooks/compress-man-pages.sh
       ../../build-support/setup-hooks/strip.sh
       ../../build-support/setup-hooks/patch-shebangs.sh
+      ../../build-support/setup-hooks/set-soname.sh
     ]
       # FIXME this on Darwin; see
       # https://github.com/NixOS/nixpkgs/commit/94d164dd7#commitcomment-22030369
