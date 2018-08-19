From: "Jona Stubbe" <nixos@crystalgamma.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] gcc, glibc: properly handle __float128
Date: Sun, 19 Aug 2018 15:27:56 +0000
Message-ID: <45340.patch.70a11c624af0@nixpkgs.nixlore.dev>
In-Reply-To: <45340@nixpkgs.nixlore.dev>
References: <45340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45340/commits/70a11c624af093599abf33035475c1151c86023a
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/7/default.nix | 4 ++++
 pkgs/development/compilers/gcc/8/default.nix | 4 ++++
 pkgs/development/libraries/glibc/common.nix  | 4 +---
 3 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/gcc/7/default.nix b/pkgs/development/compilers/gcc/7/default.nix
index b67d2f2cc34b..22b1c50ce0b2 100644
--- a/pkgs/development/compilers/gcc/7/default.nix
+++ b/pkgs/development/compilers/gcc/7/default.nix
@@ -331,6 +331,10 @@ stdenv.mkDerivation ({
     ]
     ++ optional (targetPlatform == hostPlatform && targetPlatform.libc == "musl") "--disable-libsanitizer"
     ++ optional (targetPlatform.isAarch64) "--enable-fix-cortex-a53-843419"
+    ++ optionals (targetPlatform.isPower && targetPlatform.libc == "glibc") [
+      "--with-long-double-128"
+      "--enable-softfloat"
+    ]
   ;
 
   targetConfig = if targetPlatform != hostPlatform then targetPlatform.config else null;
diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
index 5d7be1637834..263dc4b9fc9a 100644
--- a/pkgs/development/compilers/gcc/8/default.nix
+++ b/pkgs/development/compilers/gcc/8/default.nix
@@ -317,6 +317,10 @@ stdenv.mkDerivation ({
       "--with-gnu-as" "--without-gnu-ld"
     ]
     ++ optional (targetPlatform == hostPlatform && targetPlatform.libc == "musl") "--disable-libsanitizer"
+    ++ optionals (targetPlatform.isPower && targetPlatform.libc == "glibc") [
+      "--with-long-double-128"
+      "--enable-softfloat"
+    ]
   ;
 
   targetConfig = if targetPlatform != hostPlatform then targetPlatform.config else null;
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index d80e1febf86e..8b4a213aae05 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -158,9 +158,7 @@ stdenv.mkDerivation ({
   };
 
   # Remove absolute paths from `configure' & co.; build out-of-tree.
-  preConfigure = (if hostPlatform != buildPlatform && hostPlatform.isPower && hostPlatform.isLittleEndian then ''
-    sed 's/-mfloat128/-mfloat128-type -mfloat128/g' -i sysdeps/powerpc/powerpc64le/configure
-  '' else "") + ''
+  preConfigure = ''
     export PWD_P=$(type -tP pwd)
     for i in configure io/ftwtest-sh; do
         # Can't use substituteInPlace here because replace hasn't been
