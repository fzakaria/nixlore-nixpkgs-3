From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xlife: fall back to the fixed font
Date: Tue, 15 Dec 2026 02:52:41 +0000
Message-ID: <602615.patch.27ad7d7a1d3e@nixpkgs.nixlore.dev>
In-Reply-To: <602615@nixpkgs.nixlore.dev>
References: <602615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602615/commits/27ad7d7a1d3e4933da8b82cee32d4087a1e0fbc3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../xl/xlife/fallback-to-fixed-font.patch     | 66 +++++++++++++++++++
 pkgs/by-name/xl/xlife/package.nix             |  5 ++
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/xl/xlife/fallback-to-fixed-font.patch

diff --git a/pkgs/by-name/xl/xlife/fallback-to-fixed-font.patch b/pkgs/by-name/xl/xlife/fallback-to-fixed-font.patch
new file mode 100644
index 000000000000..fc2bf2b30831
--- /dev/null
+++ b/pkgs/by-name/xl/xlife/fallback-to-fixed-font.patch
@@ -0,0 +1,66 @@
+Fall back to the X server's built-in "fixed" font when 9x15 and courier are
+missing (Xwayland and Xvfb have no core fonts by default), and take the text
+metrics from the font that was loaded.
+
+--- a/defs.h
++++ b/defs.h
+@@ -43,13 +43,18 @@
+ /*#define SMALLFONT*/
+ #ifndef SMALLFONT
+ #define NORMALFONT "9x15"
+-#define FONTHEIGHT 15
+-#define FONTWIDTH 9
++#define NORMALFONTHEIGHT 15
++#define NORMALFONTWIDTH 9
+ #else
+ #define NORMALFONT "8x13"
+-#define FONTHEIGHT 13
+-#define FONTWIDTH 8
++#define NORMALFONTHEIGHT 13
++#define NORMALFONTWIDTH 8
+ #endif
++
++/* size of the main font that was loaded */
++#define FONTHEIGHT fontheight
++#define FONTWIDTH fontwidth
++extern int fontheight, fontwidth;
+ 
+ #ifndef VFREQ
+ #define VFREQ 0
+--- a/data.c
++++ b/data.c
+@@ -60,6 +60,7 @@
+ unsigned long fcolor, bcolor;
+ XEvent event;
+ XFontStruct *nfont, *cfont;
++int fontheight = NORMALFONTHEIGHT, fontwidth = NORMALFONTWIDTH;
+ GC ntextgc, itextgc, cellgc[MAXCOLORS], xorgc, invgc;
+ KeySym ks;
+ 
+--- a/main.c
++++ b/main.c
+@@ -1067,10 +1067,12 @@
+    XFontStruct *f;
+    char fontspec[80];
+    if (f = XLoadQueryFont(disp, NORMALFONT)) return f;
+-   sprintf(fontspec, "-*-courier-medium-r-*--%d-*-*-*-*-*-*-*", FONTHEIGHT);
++   sprintf(fontspec, "-*-courier-medium-r-*--%d-*-*-*-*-*-*-*", NORMALFONTHEIGHT);
+    if (f = XLoadQueryFont(disp, fontspec)) return f;
+-   sprintf(fontspec, "-*-courier-*-r-*--%d-*-*-*-*-*-*-*", FONTHEIGHT);
++   sprintf(fontspec, "-*-courier-*-r-*--%d-*-*-*-*-*-*-*", NORMALFONTHEIGHT);
+    if (f = XLoadQueryFont(disp, fontspec)) return f;
++   /* built into every X server */
++   if (f = XLoadQueryFont(disp, "fixed")) return f;
+    return 0;
+ }
+ 
+@@ -1261,6 +1263,9 @@
+     xorgc = XCreateGC(disp, mainw, GCForeground | GCFunction, &xgcv);
+     if (!(nfont = selectmainfont()))
+        fatal("Can't load font\n");
++    fontwidth = nfont->max_bounds.width;
++    fontheight = nfont->ascent + nfont->descent;
++    inputlength = maxwidth/FONTWIDTH;
+     XSetFont(disp, ntextgc, nfont->fid);
+     XSetFont(disp, itextgc, nfont->fid);
+     XSetFont(disp, cellgc[LOADW_BG], nfont->fid);
diff --git a/pkgs/by-name/xl/xlife/package.nix b/pkgs/by-name/xl/xlife/package.nix
index b2d88068415c..aef36c276bfc 100644
--- a/pkgs/by-name/xl/xlife/package.nix
+++ b/pkgs/by-name/xl/xlife/package.nix
@@ -31,6 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
     patch -p1 < ../xlife6.7.5to6.7.6.patch
   '';
 
+  patches = [
+    # Xwayland has no core fonts by default
+    ./fallback-to-fixed-font.patch
+  ];
+
   postPatch = ''
     substituteInPlace Imakefile \
       --replace-fail /usr/share/xlife $out/share/xlife
