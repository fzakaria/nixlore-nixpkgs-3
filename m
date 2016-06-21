From: "Silvio Frischknecht" <github@lupux.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus: fix #16292
Date: Tue, 21 Jun 2016 14:49:54 +0000
Message-ID: <16399.patch.d607d8493a50@nixpkgs.nixlore.dev>
In-Reply-To: <16399@nixpkgs.nixlore.dev>
References: <16399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16399/commits/d607d8493a5059e2776b0319caaa453aada74e28
X-GitHub-Login: yokto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change environmental variable in wrapper
    GDK_PIXBUF_MODULE_FILE -> GDK_PIXBUF_MODULEDIR
https://developer.gnome.org/gdk-pixbuf/unstable/gdk-pixbuf-query-loaders.html
---
 pkgs/tools/inputmethods/ibus/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/ibus/wrapper.nix b/pkgs/tools/inputmethods/ibus/wrapper.nix
index 690043791b20..b8dc7d59c756 100644
--- a/pkgs/tools/inputmethods/ibus/wrapper.nix
+++ b/pkgs/tools/inputmethods/ibus/wrapper.nix
@@ -23,7 +23,7 @@ let
 
     for prog in ibus ibus-daemon ibus-setup; do
         wrapProgram "$out/bin/$prog" \
-          --prefix GDK_PIXBUF_MODULE_FILE : ${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache \
+          --prefix GDK_PIXBUF_MODULEDIR : ${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0 \
           --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH:$out/lib/girepository-1.0" \
           --prefix GIO_EXTRA_MODULES : "${dconf}/lib/gio/modules" \
           --set IBUS_COMPONENT_PATH "$out/share/ibus/component/" \
