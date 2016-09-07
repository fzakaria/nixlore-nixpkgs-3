From: "David Grayson" <davidegrayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] gcc 5: Change the cross MinGW static-stage options back because GCC was having trouble finding the headers.
Date: Wed, 07 Sep 2016 06:24:34 +0000
Message-ID: <18386.patch.9cedf1b7a794@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386/commits/9cedf1b7a794e70706804b7239807f39c0a76ecb
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/5/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/5/default.nix b/pkgs/development/compilers/gcc/5/default.nix
index e3b1b7da962e..6a600a51dee1 100644
--- a/pkgs/development/compilers/gcc/5/default.nix
+++ b/pkgs/development/compilers/gcc/5/default.nix
@@ -149,8 +149,7 @@ let version = "5.4.0";
         withFloat +
         withMode +
         (if crossMingw && crossStageStatic then
-          " --with-sysroot=${libcCross}" +
-          " --with-native-system-header-dir=/include" +
+          " --with-headers=${libcCross}/include" +
           " --with-gcc" +
           " --with-gnu-as" +
           " --with-gnu-ld" +
