From: "Eric Kow" <eric.kow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin gnuplot: configure --without-x
Date: Sun, 03 Nov 2013 17:45:40 +0000
Message-ID: <1166.patch.608a4c206c40@nixpkgs.nixlore.dev>
In-Reply-To: <1166@nixpkgs.nixlore.dev>
References: <1166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1166/commits/608a4c206c40849831320d1e8cefcd5648a59529
X-GitHub-Login: kowey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the native aqua driver on Mac, and avoid depending on X11-related
libs.

Also do not depend on Emacs. It's not clear to me why Emacs is needed
to build gnuplot, and including it seems to make us pull in gtk+
---
 pkgs/tools/graphics/gnuplot/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index 23d57f5b6521..ce055c61f5aa 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -24,15 +24,19 @@ stdenv.mkDerivation rec {
     sha256 = "1xd7gqdhlk7k1p9yyqf9vkk811nadc7m4si0q3nb6cpv4pxglpyz";
   };
 
+  withX = libX11 != null && !stdenv.isDarwin;
+
   buildInputs =
-    [ zlib gd texinfo readline emacs lua texLive libX11 libXt libXpm libXaw
+    [ zlib gd texinfo readline lua texLive
       pango cairo pkgconfig makeWrapper ]
+    ++ stdenv.lib.optionals (!stdenv.isDarwin) [ emacs ]
+    ++ stdenv.lib.optionals withX              [ libX11 libXpm libXt libXaw ]
     # compiling with wxGTK causes a malloc (double free) error on darwin
     ++ stdenv.lib.optional (!stdenv.isDarwin) wxGTK;
 
-  configureFlags = if libX11 != null then ["--with-x"] else ["--without-x"];
+  configureFlags = if withX then ["--with-x"] else ["--without-x"];
 
-  postInstall = stdenv.lib.optionalString (libX11 != null) ''
+  postInstall = stdenv.lib.optionalString withX ''
     wrapProgram $out/bin/gnuplot \
        --prefix PATH : '${gnused}/bin' \
        --prefix PATH : '${coreutils}/bin' \
