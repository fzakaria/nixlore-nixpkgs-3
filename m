From: "EvilBoi123" <muhammadalif3003@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gcc: fix msp430 to use -Os instead of -O2, and add fortify and fortify3 to msp430 specific as an unsupported flags
Date: Thu, 10 Dec 2026 05:23:39 +0000
Message-ID: <600167.patch.bd7093329e8d@nixpkgs.nixlore.dev>
In-Reply-To: <600167@nixpkgs.nixlore.dev>
References: <600167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600167/commits/bd7093329e8d4f842fda0d019221e7338ea10fcb
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/extra-target-flags.nix | 5 ++++-
 pkgs/development/compilers/gcc/default.nix                   | 4 ++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/common/extra-target-flags.nix b/pkgs/development/compilers/gcc/common/extra-target-flags.nix
index 665e55ffbacf..9b180ccbd125 100644
--- a/pkgs/development/compilers/gcc/common/extra-target-flags.nix
+++ b/pkgs/development/compilers/gcc/common/extra-target-flags.nix
@@ -5,6 +5,7 @@
   libcCross,
   threadsCross,
   hostIsTarget,
+  targetPlatform,
 }:
 
 {
@@ -13,11 +14,13 @@
   # ({C,CXX,LD}FLAGS_FOR_{BUILD,TARGET}, etc...) at some point.
   EXTRA_FLAGS_FOR_TARGET =
     let
+      # This is quite hardcoded for msp430, if there is better way be my guest.
+      optFlag = if targetPlatform.isMsp430 then "-Os" else "-O2";
       mkFlags =
         dep:
         lib.optionals (!hostIsTarget && dep != null) (
           [
-            "-O2 -idirafter ${lib.getDev dep}${dep.incdir or "/include"}"
+            "${optFlag} -idirafter ${lib.getDev dep}${dep.incdir or "/include"}"
           ]
           ++ lib.optionals (!withoutTargetLibc) [
             "-B${lib.getLib dep}${dep.libdir or "/lib"}"
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index db707c392269..01d415f8acbb 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -410,6 +410,10 @@ pipe
             !(targetPlatform.isLinux && targetPlatform.isx86_64 && targetPlatform.libc == "glibc")
           ) "shadowstack"
           ++ optional (!(targetPlatform.isLinux && targetPlatform.isAarch64)) "pacret"
+          ++ optionals (targetPlatform.isMsp430) [
+            "fortify"
+            "fortify3"
+          ]
           ++ optionals langFortran [
             "fortify"
             "format"
