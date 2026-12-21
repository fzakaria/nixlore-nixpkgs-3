From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] librsvg: Remove gdk-pixbuf loader
Date: Mon, 21 Dec 2026 04:27:56 +0000
Message-ID: <605335.patch.5cbdcccd4ed6@nixpkgs.nixlore.dev>
In-Reply-To: <605335@nixpkgs.nixlore.dev>
References: <605335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605335/commits/5cbdcccd4ed62ed9c1dd40d0e8544d04cf8faa7b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is going to be provided by gdk-pixbuf itself via glycin.
Still keeping pixbuf in the C API as it is used by other projects.
---
 ...ibrsvg-libpixbufloader-install-names.patch | 25 ----------------
 pkgs/by-name/li/librsvg/package.nix           | 29 ++-----------------
 2 files changed, 2 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/li/librsvg/librsvg-libpixbufloader-install-names.patch

diff --git a/pkgs/by-name/li/librsvg/librsvg-libpixbufloader-install-names.patch b/pkgs/by-name/li/librsvg/librsvg-libpixbufloader-install-names.patch
deleted file mode 100644
index 81aecaad8abe..000000000000
--- a/pkgs/by-name/li/librsvg/librsvg-libpixbufloader-install-names.patch
+++ /dev/null
@@ -1,25 +0,0 @@
---- a/gdk-pixbuf-loader/meson_install.py
-+++ b/gdk-pixbuf-loader/meson_install.py
-@@ -13,6 +13,22 @@ if __name__ == '__main__':
-     argparse.add_argument('--cache-file', type=Path, metavar="PATH", help="module cache file to write")
-     argparse.add_argument('--show-cross-message', action='store_true', help="tell the user to run query-loaders manually")
-     args = argparse.parse_args()
-+    if sys.platform in ['darwin', 'ios']:
-+        modulepath = Path(args.moduledir).resolve()
-+        prefix = modulepath.parent.parent.parent
-+        location = modulepath
-+        if 'DESTDIR' in os.environ:
-+            location = Path(os.environ['DESTDIR']) / modulepath.relative_to('/')
-+        oldfilepath = location / 'libpixbufloader_svg.dylib'
-+        newfilename = 'libpixbufloader-svg.so'
-+        newfilepath = location / newfilename
-+        installfilepath = modulepath / 'libpixbufloader-svg.so'
-+        librsvgpath = prefix / 'librsvg-2.2.dylib'
-+        os.rename(oldfilepath.as_posix(), newfilepath.as_posix())
-+        subprocess.run(
-+            ['install_name_tool', '-id', installfilepath.as_posix(), newfilepath.as_posix()])
-+        subprocess.run(
-+            ['install_name_tool', '-change', '@rpath/librsvg-2.2.dylib', librsvgpath.as_posix(), newfilepath.as_posix()])
- 
-     if not(args.show_cross_message or (args.queryloaders and args.moduledir and args.cache_file)):
-         argparse.print_help()
diff --git a/pkgs/by-name/li/librsvg/package.nix b/pkgs/by-name/li/librsvg/package.nix
index eb1a9d56381e..8a14edc976ab 100644
--- a/pkgs/by-name/li/librsvg/package.nix
+++ b/pkgs/by-name/li/librsvg/package.nix
@@ -23,9 +23,6 @@
   gnome,
   vala,
   shared-mime-info,
-  # Requires building a cdylib and running a target binary
-  withPixbufLoader ?
-    !stdenv.hostPlatform.isStatic && stdenv.hostPlatform.emulatorAvailable buildPackages,
   withIntrospection ?
     lib.meta.availableOn stdenv.hostPlatform gobject-introspection
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
@@ -65,12 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-MfB9k1Da0/iWT9YTwxMJrBYP3vE9+sWd9v0ILeeNbo8=";
   };
 
-  patches = [
-    # Rebased copy of https://gitlab.gnome.org/GNOME/gtk-osx/-/blob/2c1492036ff92d1c87d7b7a4c3c5a7a3f042f825/patches/librsvg-libpixbufloader-install-names.patch.
-    # Fixes https://gitlab.gnome.org/GNOME/librsvg/-/work_items/1161.
-    ./librsvg-libpixbufloader-install-names.patch
-  ];
-
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
     name = "librsvg-deps-${finalAttrs.version}";
@@ -124,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     "-Dtriplet=${stdenv.hostPlatform.rust.rustcTarget}"
     (lib.mesonEnable "introspection" withIntrospection)
-    (lib.mesonEnable "pixbuf-loader" withPixbufLoader)
+    (lib.mesonEnable "pixbuf-loader" false)
     (lib.mesonEnable "vala" withIntrospection)
     (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
   ];
@@ -133,21 +124,11 @@ stdenv.mkDerivation (finalAttrs: {
   # Tests fail with imprecise rendering on i686.
   doCheck = !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isi686;
 
-  env = {
-    PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_QUERY_LOADERS = buildPackages.writeShellScript "gdk-pixbuf-loader-loaders-wrapped" ''
-      ${lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (stdenv.hostPlatform.emulator buildPackages)} ${lib.getDev gdk-pixbuf}/bin/gdk-pixbuf-query-loaders
-    '';
-  };
-
   postPatch = ''
     patchShebangs \
       meson/cargo_wrapper.py \
       meson/makedef.py \
       meson/query-rustc.py
-
-    # Fix thumbnailer path
-    substituteInPlace gdk-pixbuf-loader/librsvg.thumbnailer.in \
-      --replace-fail '@bindir@/gdk-pixbuf-thumbnailer' '${gdk-pixbuf}/bin/gdk-pixbuf-thumbnailer'
   '';
 
   preCheck = ''
@@ -162,13 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
     let
       emulator = stdenv.hostPlatform.emulator buildPackages;
     in
-    lib.optionalString withPixbufLoader ''
-      # Merge gdkpixbuf and librsvg loaders
-      GDK_PIXBUF=$out/${gdk-pixbuf.binaryDir}
-      cat ${lib.getLib gdk-pixbuf}/${gdk-pixbuf.binaryDir}/loaders.cache $GDK_PIXBUF/loaders.cache > $GDK_PIXBUF/loaders.cache.tmp
-      mv $GDK_PIXBUF/loaders.cache.tmp $GDK_PIXBUF/loaders.cache
-    ''
-    + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
       installShellCompletion --cmd rsvg-convert \
         --bash <(${emulator} $out/bin/rsvg-convert --completion bash) \
         --fish <(${emulator} $out/bin/rsvg-convert --completion fish) \
