From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] gcc{6,7}: crossDarwin: don't enable LTO, don't double-enable objc/objc++
Date: Thu, 22 Mar 2018 02:55:03 +0000
Message-ID: <37606.patch.91b5fd52554e@nixpkgs.nixlore.dev>
In-Reply-To: <37606@nixpkgs.nixlore.dev>
References: <37606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37606/commits/91b5fd52554e1ce6c65dad7dadd15689bb06c9c7
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/6/default.nix | 17 ++++++++---------
 pkgs/development/compilers/gcc/7/default.nix | 17 ++++++++---------
 2 files changed, 16 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/compilers/gcc/6/default.nix b/pkgs/development/compilers/gcc/6/default.nix
index cf71f51627c9..37e12ce5cec0 100644
--- a/pkgs/development/compilers/gcc/6/default.nix
+++ b/pkgs/development/compilers/gcc/6/default.nix
@@ -340,22 +340,21 @@ stdenv.mkDerivation ({
       "--with-native-system-header-dir=${getDev stdenv.cc.libc}/include" ++
 
     # Basic configuration
+    optional (!crossDarwin) "--enable-lto" ++
     [
-      "--enable-lto"
       "--disable-libstdcxx-pch"
       "--without-included-gettext"
       "--with-system-zlib"
       "--enable-static"
       "--enable-languages=${
         concatStrings (intersperse ","
-          (  optional langC        "c"
-          ++ optional langCC       "c++"
-          ++ optional langFortran  "fortran"
-          ++ optional langJava     "java"
-          ++ optional langGo       "go"
-          ++ optional langObjC     "objc"
-          ++ optional langObjCpp   "obj-c++"
-          ++ optionals crossDarwin [ "objc" "obj-c++" ]
+          (  optional langC                       "c"
+          ++ optional langCC                      "c++"
+          ++ optional langFortran                 "fortran"
+          ++ optional langJava                    "java"
+          ++ optional langGo                      "go"
+          ++ optional (langObjC || crossDarwin)   "objc"
+          ++ optional (langObjCpp || crossDarwin) "obj-c++"
           )
         )
       }"
diff --git a/pkgs/development/compilers/gcc/7/default.nix b/pkgs/development/compilers/gcc/7/default.nix
index 8e7cd3d3fab8..af45bfc90831 100644
--- a/pkgs/development/compilers/gcc/7/default.nix
+++ b/pkgs/development/compilers/gcc/7/default.nix
@@ -338,22 +338,21 @@ stdenv.mkDerivation ({
       "--with-native-system-header-dir=${getDev stdenv.cc.libc}/include" ++
 
     # Basic configuration
+    optional (!crossDarwin) "--enable-lto" ++
     [
-      "--enable-lto"
       "--disable-libstdcxx-pch"
       "--without-included-gettext"
       "--with-system-zlib"
       "--enable-static"
       "--enable-languages=${
         concatStrings (intersperse ","
-          (  optional langC        "c"
-          ++ optional langCC       "c++"
-          ++ optional langFortran  "fortran"
-          ++ optional langJava     "java"
-          ++ optional langGo       "go"
-          ++ optional langObjC     "objc"
-          ++ optional langObjCpp   "obj-c++"
-          ++ optionals crossDarwin [ "objc" "obj-c++" ]
+          (  optional langC                       "c"
+          ++ optional langCC                      "c++"
+          ++ optional langFortran                 "fortran"
+          ++ optional langJava                    "java"
+          ++ optional langGo                      "go"
+          ++ optional (langObjC || crossDarwin)   "objc"
+          ++ optional (langObjCpp || crossDarwin) "obj-c++"
           )
         )
       }"
