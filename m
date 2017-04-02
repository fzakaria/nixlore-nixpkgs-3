From: "Cole Scott" <colescottsf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] Turns out the only broken part was my 'comment'
Date: Sun, 02 Apr 2017 22:23:09 +0000
Message-ID: <24578.patch.734448083d81@nixpkgs.nixlore.dev>
In-Reply-To: <24578@nixpkgs.nixlore.dev>
References: <24578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24578/commits/734448083d813595d5c9796cec1c1ac16e772d4c
X-GitHub-Login: colescott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../arm-frc-linux-gnueabi-gcc/default.nix     | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
index c4fdb700cb6f..6cf986c9b84a 100644
--- a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
+++ b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
@@ -1,5 +1,4 @@
-{stdenv, fetchurl
-}:
+{stdenv, fetchurl, arm-frc-linux-gnueabi-binutils, arm-frc-linux-gnueabi-eglibc, elfutils, libmpc}:
 
 stdenv.mkDerivation rec {
   _target = "arm-frc-linux-gnueabi";
@@ -12,15 +11,15 @@ stdenv.mkDerivation rec {
     sha256 = "6c11d292cd01b294f9f84c9a59c230d80e9e4a47e5c6355f046bb36d4f358092";
   };
 
-  buildInputs = [${_target}-binutils ${_target}-eglibc elfutils libmpc];
+  buildInputs = [arm-frc-linux-gnueabi-binutils arm-frc-linux-gnueabi-eglibc elfutils libmpc];
 
   patches =
   [
     ./minorSOname.patch
     ./no-nested-deprecated-warnings.patch
-  ]
+  ];
 
-  configureFlags = "
+  configureFlagsArray = ''
   --prefix=/usr
   --program-prefix=${_target}-
   --target=${_target}
@@ -39,17 +38,21 @@ stdenv.mkDerivation rec {
   --with-cpu=cortex-a9
   --with-float=softfp
   --with-fpu=vfp
-  --with-specs='%{save-temps: -fverbose-asm} %{funwind-tables|fno-unwind-tables|mabi=*|ffreestanding|nostdlib:;:-funwind-tables}' //TODO: FIX THIS SHIT
+  --with-specs='%{save-temps: -fverbose-asm} %{funwind-tables|fno-unwind-tables|mabi=*|ffreestanding|nostdlib:;:-funwind-tables}'
   --enable-lto
-  --with-pkgversion='GCC for FRC'
+  --with-pkgversion='GCC-for-FRC'
   --with-cloog
   --enable-poison-system-directories
   --enable-plugin
   --with-system-zlib
   --disable-libmudflap
-  ";
+  '';
 
-  buildFlags = "all-gcc all-target-libgcc all-target-libstdc++-v3";
+  buildFlags = ''
+    all-gcc all-target-libgcc all-target-libstdc++-v3
+  '';
 
-  installTargets = "install-gcc install-target-libgcc install-target-libstdc++-v3";
+  installTargets = ''
+    install-gcc install-target-libgcc install-target-libstdc++-v3
+  '';
 }
