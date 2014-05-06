From: "James Cook" <james.cook@utoronto.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libXft: patched to compile with freetype 2.5.3
Date: Tue, 06 May 2014 19:47:26 +0000
Message-ID: <2546.patch.718a347d4503@nixpkgs.nixlore.dev>
In-Reply-To: <2546@nixpkgs.nixlore.dev>
References: <2546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2546/commits/718a347d45036f3f596bd9016a6af68e809b75c3
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/xorg/libXft_freetype_2.5.3.patch      | 19 +++++++++++++++++++
 pkgs/servers/x11/xorg/overrides.nix           |  1 +
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/servers/x11/xorg/libXft_freetype_2.5.3.patch

diff --git a/pkgs/servers/x11/xorg/libXft_freetype_2.5.3.patch b/pkgs/servers/x11/xorg/libXft_freetype_2.5.3.patch
new file mode 100644
index 000000000000..10c7c536af9f
--- /dev/null
+++ b/pkgs/servers/x11/xorg/libXft_freetype_2.5.3.patch
@@ -0,0 +1,19 @@
+From macports.  See http://trac.macports.org/ticket/41578
+
+--- a/src/xftglyphs.c.orig	2012-06-02 11:36:35.000000000 -0500
++++ b/src/xftglyphs.c	2013-11-28 01:39:49.000000000 -0600
+@@ -21,10 +21,10 @@
+  */
+ 
+ #include "xftint.h"
+-#include <freetype/ftoutln.h>
+-#include <freetype/ftlcdfil.h>
+-
+-#include <freetype/ftsynth.h>
++#include <ft2build.h>
++#include FT_OUTLINE_H
++#include FT_LCD_FILTER_H
++#include FT_SYNTHESIS_H
+ 
+ /*
+  * Validate the memory info for a font
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 3f591cb7c0e3..6261f95506dc 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -111,6 +111,7 @@ in
   libXft = attrs: attrs // {
     propagatedBuildInputs = [ xorg.libXrender args.freetype args.fontconfig ];
     preConfigure = setMalloc0ReturnsNullCrossCompiling;
+    patches = [ ./libXft_freetype_2.5.3.patch ];
   };
 
   libXext = attrs: attrs // {
