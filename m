From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell-extensions-3.28 are broken on unstable
Date: Tue, 03 Apr 2018 12:40:52 +0000
Message-ID: <38377.c378235686@nixpkgs.nixlore.dev>
In-Reply-To: <38377@nixpkgs.nixlore.dev>
References: <38377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38377#issuecomment-378235686
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might want to add `gnome-shell-extensions` as a dependency to Tweaks so that it could work for non-bash users. Then we will need to fix the schemas:

1. Keep the schemas in `$out/share/glib-2.0/schemas` and find a hack similar to #36410 to add the schemas path to the extension.
2. Something like the following to put the schemas where extensions can find them and add symlink for Tweaks.
```diff
--- a/pkgs/desktops/gnome-3/core/gnome-shell-extensions/default.nix
+++ b/pkgs/desktops/gnome-3/core/gnome-shell-extensions/default.nix
@@ -21,6 +21,26 @@
   nativeBuildInputs = [ meson ninja pkgconfig gettext glib ];
   buildInputs = [ spidermonkey_52 ];
 
+  postInstall = let
+    extensionsWithSchemas = [
+      "auto-move-windows"
+      "example"
+      "native-window-placement"
+      "screenshot-window-sizer"
+      "user-theme"
+      "window-list"
+    ];
+  in ''
+    for e in ${stdenv.lib.concatStringsSep " " extensionsWithSchemas}; do
+      schemadir="$out/share/gnome-shell/extensions/''${e}@gnome-shell-extensions.gcampax.github.com/schemas"
+      mkdir "$schemadir"
+      mv "$out/share/glib-2.0/schemas/org.gnome.shell.extensions.''${e}.gschema.xml" "$schemadir"
+      glib-compile-schemas "$schemadir"
+    done
+    ln -s "$out/share/gnome-shell/extensions/user-theme@gnome-shell-extensions.gcampax.github.com/schemas/org.gnome.shell.extensions.user-theme.gschema.xml" $out/share/glib-2.0/schemas
+    glib-compile-schemas  $out/share/glib-2.0/schemas
+  '';
+
   mesonFlags = [ "-Dextension_set=all" ];
 
   meta = with stdenv.lib; {
```
3. The same thing as the second point but accomplished by patching `meson.build` files.
