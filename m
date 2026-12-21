From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libheif: Remove gdk-pixbuf loader
Date: Mon, 21 Dec 2026 04:27:54 +0000
Message-ID: <605335.patch.f7da6aab4ee3@nixpkgs.nixlore.dev>
In-Reply-To: <605335@nixpkgs.nixlore.dev>
References: <605335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605335/commits/f7da6aab4ee3d1b8b3a34b43c7a9501448a19ea2
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is going to be provided by gdk-pixbuf itself via glycin.
---
 pkgs/by-name/li/libheif/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libheif/package.nix b/pkgs/by-name/li/libheif/package.nix
index 89222dcb3e7b..272adf08e242 100644
--- a/pkgs/by-name/li/libheif/package.nix
+++ b/pkgs/by-name/li/libheif/package.nix
@@ -11,7 +11,6 @@
   libpng,
   libjpeg,
   libaom,
-  gdk-pixbuf,
 
   # for passthru.tests
   gimp,
@@ -54,16 +53,16 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libjpeg
     libaom
-    gdk-pixbuf
   ];
 
-  # Fix installation path for gdk-pixbuf module
-  env.PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_MODULEDIR = "${placeholder "lib"}/${gdk-pixbuf.moduleDir}";
+  cmakeFlags = [
+    # Thumbnailer provided by glycin-thumbnailers, heif support by gdk-pixbuf itself.
+    "-DWITH_GDK_PIXBUF=OFF"
+  ];
 
   postInstall = ''
-    substituteInPlace $out/share/thumbnailers/heif.thumbnailer \
-      --replace-fail "TryExec=heif-thumbnailer" "TryExec=$bin/bin/heif-thumbnailer" \
-      --replace-fail "Exec=heif-thumbnailer" "Exec=$bin/bin/heif-thumbnailer"
+    # Use glycin-thumbnailers package instead.
+    rm $out/share/thumbnailers/heif.thumbnailer
   '';
 
   # Wrong include path in .cmake.  It's a bit difficult to patch because of special characters.
