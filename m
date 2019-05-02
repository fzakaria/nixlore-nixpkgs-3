From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox-cli: No module named 'gi'
Date: Thu, 02 May 2019 04:45:01 +0000
Message-ID: <60714.c488551843@nixpkgs.nixlore.dev>
In-Reply-To: <60714@nixpkgs.nixlore.dev>
References: <60714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60714#issuecomment-488551843
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this patch:
```diff
diff --git a/pkgs/applications/networking/dropbox/cli.nix b/pkgs/applications/networking/dropbox/cli.nix
index 73977b82047..6ee1c589e57 100644
--- a/pkgs/applications/networking/dropbox/cli.nix
+++ b/pkgs/applications/networking/dropbox/cli.nix
@@ -1,4 +1,6 @@
-{ stdenv, pkgconfig, fetchurl, python3, dropbox }:
+{ stdenv, pkgconfig, fetchurl, python3, dropbox
+, gobject-introspection, gtk3, wrapGAppsHook
+}:
 let
   version = "2019.02.14";
   dropboxd = "${dropbox}/bin/dropbox";
@@ -11,8 +13,13 @@ stdenv.mkDerivation {
     sha256 = "09yg7q45sycl88l3wq0byz4a9k6sxx3m0r3szinvisfay9wlj35f";
   };
 
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ python3 ];
+  nativeBuildInputs = [ pkgconfig wrapGAppsHook ];
+
+  buildInputs = [
+    (python3.withPackages (ps: with ps; [ pygobject3 ]))
+    gobject-introspection
+    gtk3
+  ];
 
   phases = "unpackPhase installPhase";
 
@@ -29,6 +36,7 @@ stdenv.mkDerivation {
     sed -i 's:db_path = .*:db_path = "${dropboxd}":' $out/bin/dropbox
     chmod +x "$out/bin/"*
     patchShebangs "$out/bin"
+    wrapGAppsHook
   '';
 
   meta = {
```
Then, it says
```
> nix-shell -p dropbox-cli --run 'dropbox start -i'
Starting Dropbox.../nix/store/7399k04lym3qaza6izlkma3pjpjxqhn6-dropbox-cli-2019.02.14/bin/.dropbox-wrapped:303: PyGIDeprecationWarning: Since version 3.11, calling threads_init is no longer needed. See: https://wiki.gnome.org/PyGObject/Threading
  GObject.threads_init()
/nix/store/7399k04lym3qaza6izlkma3pjpjxqhn6-dropbox-cli-2019.02.14/bin/.dropbox-wrapped:453: PyGTKDeprecationWarning: Stock items are deprecated. Please use: Gtk.Button.new_with_mnemonic(label)
  self.ok = ok = Gtk.Button(stock=Gtk.STOCK_OK)
/nix/store/7399k04lym3qaza6izlkma3pjpjxqhn6-dropbox-cli-2019.02.14/bin/.dropbox-wrapped:458: PyGTKDeprecationWarning: Stock items are deprecated. Please use: Gtk.Button.new_with_mnemonic(label)
  cancel = Gtk.Button(stock=Gtk.STOCK_CANCEL)
Traceback (most recent call last):
  File "/nix/store/7399k04lym3qaza6izlkma3pjpjxqhn6-dropbox-cli-2019.02.14/bin/.dropbox-wrapped", line 1443, in start
    download()
  File "/nix/store/7399k04lym3qaza6izlkma3pjpjxqhn6-dropbox-cli-2019.02.14/bin/.dropbox-wrapped", line 526, in download
    dialog = DownloadDialog()
  File "/nix/store/7399k04lym3qaza6izlkma3pjpjxqhn6-dropbox-cli-2019.02.14/bin/.dropbox-wrapped", line 465, in __init__
    self.box_logo = Gtk.Image.new_from_pixbuf(box_logo_pixbuf)
TypeError: argument pixbuf: Expected GdkPixbuf.Pixbuf, but got str
```
It seems that the module is now visible from python but another problem has popped up.
