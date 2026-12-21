From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gdk-pixbuf: Switch to glycin
Date: Mon, 21 Dec 2026 04:27:58 +0000
Message-ID: <605335.patch.b92f10c9eced@nixpkgs.nixlore.dev>
In-Reply-To: <605335@nixpkgs.nixlore.dev>
References: <605335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605335/commits/b92f10c9eced6b8fb365f5ee4859e19bcf0a5dc7
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires glycin-loaders at runtime?

Removes `qtif` and `icns` support since those are not supported by glycin and keeping them would defeat the point of switching to glycin (sandboxing).

Also disable `legacy-xpm`. `xpm` format support using the standard API will be handled by glycin but we will break `gdk_pixbuf_new_from_xpm_data` at runtime since it does not support using glycin. Thankfully, it is not used much.
---
 pkgs/by-name/gd/gdk-pixbuf/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gd/gdk-pixbuf/package.nix b/pkgs/by-name/gd/gdk-pixbuf/package.nix
index 86177444dd6a..2bf0bb80c46c 100644
--- a/pkgs/by-name/gd/gdk-pixbuf/package.nix
+++ b/pkgs/by-name/gd/gdk-pixbuf/package.nix
@@ -11,9 +11,8 @@
   docutils,
   gi-docgen,
   glib,
-  libtiff,
-  libjpeg,
-  libpng,
+  libglycin,
+  glycin-loaders,
   gnome,
   doCheck ? false,
   makeWrapper,
@@ -66,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     # for man pages
     docutils
+    # Only need png loader for generating tests/resources.gresource.xml
+    (glycin-loaders.override { enabledLoaders = [ "image-rs" ]; })
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     fixDarwinDylibNames
@@ -75,22 +76,26 @@ stdenv.mkDerivation (finalAttrs: {
     gobject-introspection
   ];
 
+  buildInputs = [
+    libglycin
+  ];
+
   propagatedBuildInputs = [
     glib
-    libtiff
-    libjpeg
-    libpng
   ];
 
   mesonFlags = [
-    # https://gitlab.archlinux.org/archlinux/packaging/packages/gdk-pixbuf2/-/work_items/13
-    "-Dlegacy_xpm=enabled"
     "-Dgio_sniffing=false"
     "-Dandroid=disabled"
-    "-Dglycin=disabled"
+    "-Dglycin=enabled"
+    "-Dgif=disabled"
+    "-Djpeg=disabled"
+    "-Dtiff=disabled"
+    "-Dpng=disabled"
+    "-Dthumbnailer=disabled"
     (lib.mesonBool "documentation" withIntrospection)
     (lib.mesonEnable "introspection" withIntrospection)
-    (lib.mesonEnable "others" true)
+    (lib.mesonEnable "others" false)
   ]
   ++ lib.optionals stdenv.hostPlatform.isStatic [
     "-Dbuiltin_loaders=all"
