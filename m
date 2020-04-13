From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] groff: fix build with clang 9
Date: Mon, 13 Apr 2020 13:40:44 +0000
Message-ID: <85151.patch.fea14daf16d9@nixpkgs.nixlore.dev>
In-Reply-To: <85151@nixpkgs.nixlore.dev>
References: <85151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85151/commits/fea14daf16d972cc7b16274e82a47a01c9afe30e
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    make[1]: Entering directory '/private/tmp/nix-build-groff-1.22.4.drv-0/groff-1.22.4'
      CXX      src/devices/grodvi/dvi.o
      CXX      src/libs/libdriver/input.o
      CXX      src/libs/libdriver/printer.o
      AR       libdriver.a
      CXX      src/libs/libgroff/libgroff_a-assert.o
    In file included from src/libs/libgroff/assert.cpp:20:
    In file included from /nix/store/z25l6l358gcf0slg81rw8xxs3sjnghwc-libc++-9.0.0/include/c++/v1/stdlib.h:100:
    ./lib/math.h:38:3: error: "Please include config.h first."
     #error "Please include config.h first."
      ^
    ./lib/math.h:40:1: error: unknown type name '_GL_INLINE_HEADER_BEGIN'
    _GL_INLINE_HEADER_BEGIN
---
 pkgs/tools/text/groff/default.nix    |  6 +++---
 pkgs/tools/text/groff/libcxx-9.patch | 13 +++++++++++++
 2 files changed, 16 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/tools/text/groff/libcxx-9.patch

diff --git a/pkgs/tools/text/groff/default.nix b/pkgs/tools/text/groff/default.nix
index 8c98a4aba465..7f9497c6c173 100644
--- a/pkgs/tools/text/groff/default.nix
+++ b/pkgs/tools/text/groff/default.nix
@@ -20,9 +20,9 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = false;
 
-  patches = [
-    ./0001-Fix-cross-compilation-by-looking-for-ar.patch
-  ];
+  patches = [ ./0001-Fix-cross-compilation-by-looking-for-ar.patch ]
+    # Based on https://svnweb.freebsd.org/ports?view=revision&revision=512436
+    ++ stdenv.lib.optional stdenv.cc.isClang ./libcxx-9.patch;
 
   postPatch = stdenv.lib.optionalString (psutils != null) ''
     substituteInPlace src/preproc/html/pre-html.cpp \
diff --git a/pkgs/tools/text/groff/libcxx-9.patch b/pkgs/tools/text/groff/libcxx-9.patch
new file mode 100644
index 000000000000..eea8da9bc93c
--- /dev/null
+++ b/pkgs/tools/text/groff/libcxx-9.patch
@@ -0,0 +1,13 @@
+diff --git a/lib/math.in.h b/lib/math.in.h
+index c30fc20..6b3715c 100644
+--- a/lib/math.in.h
++++ b/lib/math.in.h
+@@ -34,7 +34,7 @@
+ #endif
+ 
+ #ifndef _GL_INLINE_HEADER_BEGIN
+- #error "Please include config.h first."
++# include <config.h>
+ #endif
+ _GL_INLINE_HEADER_BEGIN
+ #ifndef _GL_MATH_INLINE
