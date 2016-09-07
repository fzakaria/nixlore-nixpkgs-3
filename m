From: "David Grayson" <davidegrayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] GCC 5: Use --with-sysroot instead of --with-headers for cross-compilers.
Date: Wed, 07 Sep 2016 06:24:31 +0000
Message-ID: <18386.patch.bf0cda3ca85c@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386/commits/bf0cda3ca85ce4e73734cd5a0776a9e8697f6958
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GCC 5 documentation says that --with-headers is obsolete and
deprecated in favor of --with-sysroot.  Also, this seems to fix a
problem I was having where the configure script could not find glibc's
limit.h, so it did not add the administrivia at the top and bottom of
include-fixed/limits.h which tell it to #include_next the real
limits.h, which resulted in limits.h defining the wrong value for
MB_LEN_MAX, which caused an error while cross-building coreutils.
---
 pkgs/development/compilers/gcc/5/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/5/default.nix b/pkgs/development/compilers/gcc/5/default.nix
index 72fe6a7e01fc..08f10fe39ba1 100644
--- a/pkgs/development/compilers/gcc/5/default.nix
+++ b/pkgs/development/compilers/gcc/5/default.nix
@@ -145,7 +145,7 @@ let version = "5.4.0";
         withFloat +
         withMode +
         (if crossMingw && crossStageStatic then
-          " --with-headers=${libcCross}/include" +
+          " --with-sysroot=${libcCross}/include" +
           " --with-gcc" +
           " --with-gnu-as" +
           " --with-gnu-ld" +
@@ -167,7 +167,8 @@ let version = "5.4.0";
           " --disable-decimal-float" # libdecnumber requires libc
           else
           (if crossDarwin then " --with-sysroot=${getLib libcCross}/share/sysroot"
-           else                " --with-headers=${getDev libcCross}/include") +
+           else                " --with-sysroot=${getDev libcCross}" +
+                               " --with-native-system-header-dir=/include") +
           # Ensure that -print-prog-name is able to find the correct programs.
           (stdenv.lib.optionalString (crossMingw || crossDarwin) (
             " --with-as=${binutilsCross}/bin/${cross.config}-as" +
