From: "Emil Rangden" <emil.rangden@chas.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] context-free-art: new package
Date: Fri, 15 Nov 2013 19:43:17 +0000
Message-ID: <1222.patch.1c0631e5103b@nixpkgs.nixlore.dev>
In-Reply-To: <1222@nixpkgs.nixlore.dev>
References: <1222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1222/commits/1c0631e5103b889c316afc963187fad51ac27218
X-GitHub-Login: monocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/context-free-art/default.nix     | 26 +++++++++++++++++++
 .../graphics/context-free-art/fix.patch       | 23 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/applications/graphics/context-free-art/default.nix
 create mode 100644 pkgs/applications/graphics/context-free-art/fix.patch

diff --git a/pkgs/applications/graphics/context-free-art/default.nix b/pkgs/applications/graphics/context-free-art/default.nix
new file mode 100644
index 000000000000..0866fbe3c919
--- /dev/null
+++ b/pkgs/applications/graphics/context-free-art/default.nix
@@ -0,0 +1,26 @@
+{ fetchurl, stdenv, flex, bison, libpng, ffmpeg }: 
+
+stdenv.mkDerivation rec {
+  version = "3.0.5";
+  name = "context-free-${version}";
+
+  src = fetchurl {
+    url = "http://www.contextfreeart.org/download/ContextFreeSource3.0.5.tgz";
+    sha256 = "00pilz369wp47bzxsr46mpq6bib82swgvxjjb1va77qnlk6j2vrp";
+  };
+  
+  buildInputs = [flex bison libpng ffmpeg ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp cfdg $out/bin/
+  '';
+
+  patches = [ ./fix.patch ];
+
+  meta = {
+    license = stdenv.lib.licenses.gpl2;
+    description = "Context Free is a program that generates images from written instructions";
+    homepage = http://contextfreeart.org/index.html;
+  };
+}
diff --git a/pkgs/applications/graphics/context-free-art/fix.patch b/pkgs/applications/graphics/context-free-art/fix.patch
new file mode 100644
index 000000000000..be2c096a26ef
--- /dev/null
+++ b/pkgs/applications/graphics/context-free-art/fix.patch
@@ -0,0 +1,23 @@
+diff -Naur a/Makefile b/Makefile
+--- a/Makefile	2013-11-15 18:34:13.549117569 +0100
++++ b/Makefile	2013-11-15 18:34:26.022423584 +0100
+@@ -23,7 +23,7 @@
+ # Library directories for FFmpeg and libpng
+ #
+ 
+-LIB_DIRS = $(FFMPEG_DIR)/lib /usr/local/lib
++LIB_DIRS = $(FFMPEG_DIR)/lib ${libpng}/lib
+ 
+ #
+ # Sources and Objects
+diff -Naur a/src-common/cfdg.l b/src-common/cfdg.l
+--- a/src-common/cfdg.l	2013-11-15 18:52:30.278780349 +0100
++++ b/src-common/cfdg.l	2013-11-15 18:53:04.503611752 +0100
+@@ -30,6 +30,7 @@
+ 
+ %{
+     #define YY_NO_UNISTD_H
++    #include <stdio.h>
+     #include "builder.h"
+     #include "scanner.h"
+     #include "astexpression.h"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aab9415294d0..6e2f685bf3ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7519,6 +7519,10 @@ let
     desktopName = "Conkeror";
   };
 
+  context_free = callPackage ../applications/graphics/context-free-art {
+    ffmpeg = ffmpeg_1;
+  };
+
   cuneiform = builderDefsPackage (import ../tools/graphics/cuneiform) {
     inherit cmake patchelf;
     imagemagick = imagemagick;
