From: "David Grayson" <davidegrayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] GCC 5 package: temporary fix to get cross-compiling working
Date: Wed, 07 Sep 2016 06:24:32 +0000
Message-ID: <18386.patch.eeba679d5cd8@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386/commits/eeba679d5cd875e81c14a8c64b920876c98e9e79
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/5/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/5/default.nix b/pkgs/development/compilers/gcc/5/default.nix
index 08f10fe39ba1..ac3680738ec8 100644
--- a/pkgs/development/compilers/gcc/5/default.nix
+++ b/pkgs/development/compilers/gcc/5/default.nix
@@ -145,7 +145,8 @@ let version = "5.4.0";
         withFloat +
         withMode +
         (if crossMingw && crossStageStatic then
-          " --with-sysroot=${libcCross}/include" +
+          " --with-sysroot=${libcCross}" +
+          " --with-native-system-header-dir=/include" +
           " --with-gcc" +
           " --with-gnu-as" +
           " --with-gnu-ld" +
@@ -552,6 +553,6 @@ stdenv.mkDerivation ({
 # This is only here because it was here in previous commits and we
 # want to avoid a meaningless mass rebuild.  These variables get
 # overridden via crossAttrs in an actual cross-build.
-// { crossMingw = false; crossStageStatic = true; }
+// { crossMingw = false; inherit crossStageStatic; }
 
 )
