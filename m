From: "Jona Stubbe" <nixos@crystalgamma.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] gcc: add/update __float128 flags
Date: Sun, 19 Aug 2018 15:27:59 +0000
Message-ID: <45340.patch.e7453cbecf65@nixpkgs.nixlore.dev>
In-Reply-To: <45340@nixpkgs.nixlore.dev>
References: <45340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45340/commits/e7453cbecf65a9f9c99e10e43335a41369334074
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/7/default.nix        | 2 +-
 pkgs/development/compilers/gcc/8/default.nix        | 2 +-
 pkgs/development/compilers/gcc/snapshot/default.nix | 4 ++++
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/7/default.nix b/pkgs/development/compilers/gcc/7/default.nix
index d81766e3370d..8f28a77b7434 100644
--- a/pkgs/development/compilers/gcc/7/default.nix
+++ b/pkgs/development/compilers/gcc/7/default.nix
@@ -326,7 +326,7 @@ stdenv.mkDerivation ({
     ]
     ++ optional (targetPlatform == hostPlatform && targetPlatform.libc == "musl") "--disable-libsanitizer"
     ++ optional (targetPlatform.isAarch64) "--enable-fix-cortex-a53-843419"
-    ++ optionals (targetPlatform.isPower && targetPlatform.libc == "glibc") [
+    ++ optionals (targetPlatform.isPower && targetPlatform.libc == "glibc" && targetPlatform.is64bit && target.isLittleEndian) [
       "--with-long-double-128"
       "--enable-softfloat"
     ]
diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
index 263dc4b9fc9a..77e1f25d636b 100644
--- a/pkgs/development/compilers/gcc/8/default.nix
+++ b/pkgs/development/compilers/gcc/8/default.nix
@@ -317,7 +317,7 @@ stdenv.mkDerivation ({
       "--with-gnu-as" "--without-gnu-ld"
     ]
     ++ optional (targetPlatform == hostPlatform && targetPlatform.libc == "musl") "--disable-libsanitizer"
-    ++ optionals (targetPlatform.isPower && targetPlatform.libc == "glibc") [
+    ++ optionals (targetPlatform.isPower && targetPlatform.libc == "glibc" && targetPlatform.is64bit && target.isLittleEndian) [
       "--with-long-double-128"
       "--enable-softfloat"
     ]
diff --git a/pkgs/development/compilers/gcc/snapshot/default.nix b/pkgs/development/compilers/gcc/snapshot/default.nix
index 124fdbcdf9d4..927eae658184 100644
--- a/pkgs/development/compilers/gcc/snapshot/default.nix
+++ b/pkgs/development/compilers/gcc/snapshot/default.nix
@@ -284,6 +284,10 @@ stdenv.mkDerivation ({
       # On Illumos/Solaris GNU as is preferred
       "--with-gnu-as" "--without-gnu-ld"
     ]
+    ++ optionals (targetPlatform.isPower && targetPlatform.libc == "glibc" && targetPlatform.is64bit && target.isLittleEndian) [
+      "--with-long-double-128"
+      "--enable-softfloat"
+    ]
   ;
 
   targetConfig = if targetPlatform != hostPlatform then targetPlatform.config else null;
