From: "Asko Soukka" <asko.soukka@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: qt4: add required inputs
Date: Mon, 02 Nov 2015 07:42:28 +0000
Message-ID: <10788.patch.89f090ecc3e4@nixpkgs.nixlore.dev>
In-Reply-To: <10788@nixpkgs.nixlore.dev>
References: <10788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10788/commits/89f090ecc3e4301bf2e4cea08a79c37ad42d308b
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-4.x/4.8/default.nix | 12 +++++++++---
 pkgs/top-level/all-packages.nix                   |  1 +
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
index e4d1bae636cf..dcd67c618af2 100644
--- a/pkgs/development/libraries/qt-4.x/4.8/default.nix
+++ b/pkgs/development/libraries/qt-4.x/4.8/default.nix
@@ -11,6 +11,7 @@
 , docs ? false
 , examples ? false
 , demos ? false
+, AGL, ApplicationServices, Cocoa, libcxx
 }:
 
 with stdenv.lib;
@@ -122,14 +123,19 @@ stdenv.mkDerivation rec {
   buildInputs =
     [ cups # Qt dlopen's libcups instead of linking to it
       mysql.lib postgresql sqlite libjpeg libmng libtiff icu ]
-    ++ optionals gtkStyle [ gtk gdk_pixbuf ];
+    ++ optionals gtkStyle [ gtk gdk_pixbuf ]
+    ++ optionals stdenv.isDarwin [ AGL ApplicationServices Cocoa ];
 
   nativeBuildInputs = [ perl pkgconfig which ];
 
   enableParallelBuilding = false;
 
-  NIX_CFLAGS_COMPILE = optionalString stdenv.isDarwin
-    "-I${glib}/include/glib-2.0 -I${glib}/lib/glib-2.0/include";
+  NIX_CFLAGS_COMPILE = optionals stdenv.isDarwin [
+    "-mmacosx-version-min=10.7"
+    "-I${glib}/include/glib-2.0"
+    "-I${glib}/lib/glib-2.0/include"
+    "-I${libcxx}/include/c++/v1"
+  ];
 
   NIX_LDFLAGS = optionalString stdenv.isDarwin
     "-lglib-2.0";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 397d5775f620..61af4f8c180c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8054,6 +8054,7 @@ let
     # GNOME dependencies are not used unless gtkStyle == true
     mesa = mesa_noglu;
     inherit (pkgs.gnome) libgnomeui GConf gnome_vfs;
+    inherit (darwin.apple_sdk.frameworks) AGL ApplicationServices Cocoa;
     cups = if stdenv.isLinux then cups else null;
   };
 
