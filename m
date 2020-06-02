From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-gtk fails to start (ValueError: Namespace Notify not available)
Date: Tue, 02 Jun 2020 19:30:50 +0000
Message-ID: <62747.c637760227@nixpkgs.nixlore.dev>
In-Reply-To: <62747@nixpkgs.nixlore.dev>
References: <62747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62747#issuecomment-637760227
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this any more, libnotify is added to `GI_TYPELIB_PATH` by the wrapper:

```
/nix/store/0lfpnvv38s1sb4daqfsva183w4xpdl66-gtk+3-3.24.20/lib/girepository-1.0
/nix/store/6rxanvhn8hyvbj30jcxl0yfsv3cs6h37-librsvg-2.48.4/lib/girepository-1.0
/nix/store/gc0q6wbniz1znf3m4bdl80i194q7v4q3-gobject-introspection-1.64.1/lib/girepository-1.0
/nix/store/ja85v8i7345cydqa69zsy1xglvxdb898-pango-1.44.7/lib/girepository-1.0
/nix/store/v88zn7n1505aabi9baxixmnnzyrxs9x7-gdk-pixbuf-2.40.0/lib/girepository-1.0
/nix/store/vgg099k0pkn80h8qh8pk7vznz3jkbw7p-atk-2.36.0/lib/girepository-1.0
/nix/store/9pq1zn8q4r89g4h4rfgf1psxhkbg0bml-libnotify-0.7.9/lib/girepository-1.0
```

If I disable `strictDeps`:

```patch
diff --git a/pkgs/applications/networking/syncthing-gtk/default.nix b/pkgs/applications/networking/syncthing-gtk/default.nix
index cf1e053dd53..76d2b7a380e 100644
--- a/pkgs/applications/networking/syncthing-gtk/default.nix
+++ b/pkgs/applications/networking/syncthing-gtk/default.nix
@@ -33,6 +33,8 @@ buildPythonApplication rec {
     dateutil pyinotify pygobject3 bcrypt
   ];
 
+  strictDeps = false; # https://github.com/NixOS/nixpkgs/issues/56943
+
   patches = [
     (substituteAll {
       src = ./paths.patch;
```

Some extra paths are added but they do not seem to be necessary:

```
/nix/store/knj16f2s51s87ma61gzfm5ycrjfsq11k-gsettings-desktop-schemas-3.36.1/lib/girepository-1.0
/nix/store/310hfxmvmai7xravkpg5zj6pa433acni-libdbusmenu-gtk3-16.04.0/lib/girepository-1.0
/nix/store/lkm8lm653xlq11xfsc1gqj9iq2aqkb1r-libappindicator-gtk3-12.10.0/lib/girepository-1.0
/nix/store/0lfpnvv38s1sb4daqfsva183w4xpdl66-gtk+3-3.24.20/lib/girepository-1.0
/nix/store/6rxanvhn8hyvbj30jcxl0yfsv3cs6h37-librsvg-2.48.4/lib/girepository-1.0
/nix/store/gc0q6wbniz1znf3m4bdl80i194q7v4q3-gobject-introspection-1.64.1/lib/girepository-1.0
/nix/store/ja85v8i7345cydqa69zsy1xglvxdb898-pango-1.44.7/lib/girepository-1.0
/nix/store/v88zn7n1505aabi9baxixmnnzyrxs9x7-gdk-pixbuf-2.40.0/lib/girepository-1.0
/nix/store/vgg099k0pkn80h8qh8pk7vznz3jkbw7p-atk-2.36.0/lib/girepository-1.0
/nix/store/9pq1zn8q4r89g4h4rfgf1psxhkbg0bml-libnotify-0.7.9/lib/girepository-1.0
/nix/store/knj16f2s51s87ma61gzfm5ycrjfsq11k-gsettings-desktop-schemas-3.36.1/lib/girepository-1.0
/nix/store/310hfxmvmai7xravkpg5zj6pa433acni-libdbusmenu-gtk3-16.04.0/lib/girepository-1.0
/nix/store/lkm8lm653xlq11xfsc1gqj9iq2aqkb1r-libappindicator-gtk3-12.10.0/lib/girepository-1.0
/nix/store/0lfpnvv38s1sb4daqfsva183w4xpdl66-gtk+3-3.24.20/lib/girepository-1.0
/nix/store/6rxanvhn8hyvbj30jcxl0yfsv3cs6h37-librsvg-2.48.4/lib/girepository-1.0
/nix/store/gc0q6wbniz1znf3m4bdl80i194q7v4q3-gobject-introspection-1.64.1/lib/girepository-1.0
/nix/store/ja85v8i7345cydqa69zsy1xglvxdb898-pango-1.44.7/lib/girepository-1.0
/nix/store/v88zn7n1505aabi9baxixmnnzyrxs9x7-gdk-pixbuf-2.40.0/lib/girepository-1.0
/nix/store/vgg099k0pkn80h8qh8pk7vznz3jkbw7p-atk-2.36.0/lib/girepository-1.0
/nix/store/9pq1zn8q4r89g4h4rfgf1psxhkbg0bml-libnotify-0.7.9/lib/girepository-1.0
/nix/store/knj16f2s51s87ma61gzfm5ycrjfsq11k-gsettings-desktop-schemas-3.36.1/lib/girepository-1.0
/nix/store/310hfxmvmai7xravkpg5zj6pa433acni-libdbusmenu-gtk3-16.04.0/lib/girepository-1.0
/nix/store/lkm8lm653xlq11xfsc1gqj9iq2aqkb1r-libappindicator-gtk3-12.10.0/lib/girepository-1.0
```
