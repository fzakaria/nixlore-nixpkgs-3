From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: remmina crashes after it loads and another action taken
Date: Wed, 22 Feb 2017 20:24:12 +0000
Message-ID: <23086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23086
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

remmina loads fine, but then when you click a button like the "Create new connection profile" button, it crashes. Here is the log:
```
ryantm@laptop2 ~ (master)$ remmina

(remmina:2977): Gtk-WARNING **: gtk_menu_attach_to_widget(): menu already attached to GtkMenuItem

(remmina:2977): Gdk-CRITICAL **: gdk_window_thaw_toplevel_updates: assertion 'window->update_and_descendants_freeze_count > 0' failed
*** Error in `/home/ryantm/.nix-profile/bin/remmina': malloc(): memory corruption: 0x00000000011d9fc0 ***
======= Backtrace: =========
/nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib64/libc.so.6(+0x70aa6)[0x7fb556348aa6]
/nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib64/libc.so.6(+0x76d96)[0x7fb55634ed96]
/nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib64/libc.so.6(+0x78d19)[0x7fb556350d19]
/nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib64/libc.so.6(__libc_malloc+0x54)[0x7fb556352b74]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libglib-2.0.so.0(g_malloc+0x19)[0x7fb55c896c19]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libglib-2.0.so.0(+0x8454d)[0x7fb55c8cc54d]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libglib-2.0.so.0(g_variant_get_data+0x1f)[0x7fb55c8cc7bf]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libglib-2.0.so.0(g_variant_get+0xda)[0x7fb55c8cb5ca]
/nix/store/qs15x3pwsdbhlbv2xvzh78mm5282z65y-gvfs-1.30.1/lib/gio/modules/libgioremote-volume-monitor.so(+0x920a)[0x7fb5403c620a]
/nix/store/qs15x3pwsdbhlbv2xvzh78mm5282z65y-gvfs-1.30.1/lib/gio/modules/libgioremote-volume-monitor.so(+0xcfee)[0x7fb5403c9fee]
/nix/store/qs15x3pwsdbhlbv2xvzh78mm5282z65y-gvfs-1.30.1/lib/gio/modules/libgioremote-volume-monitor.so(+0xde5b)[0x7fb5403cae5b]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(+0x155ba)[0x7fb55c2855ba]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(g_object_newv+0xd1)[0x7fb55c2866f1]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(g_object_new+0x104)[0x7fb55c286fb4]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgio-2.0.so.0(g_volume_monitor_get+0x7c)[0x7fb55c555aac]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(+0x26a1d5)[0x7fb55d08e1d5]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(g_type_create_instance+0x1f9)[0x7fb55c2a2df9]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(+0x14deb)[0x7fb55c284deb]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(g_object_newv+0xd1)[0x7fb55c2866f1]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(+0x12056a)[0x7fb55cf4456a]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(+0x122cdb)[0x7fb55cf46cdb]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libglib-2.0.so.0(+0x4cac3)[0x7fb55c894ac3]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libglib-2.0.so.0(g_markup_parse_context_parse+0xfc3)[0x7fb55c895c83]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(+0x123764)[0x7fb55cf47764]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(gtk_builder_extend_with_template+0x1a8)[0x7fb55cf428a8]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(gtk_widget_init_template+0x107)[0x7fb55d19b867]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(+0x1bc481)[0x7fb55cfe0481]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(g_type_create_instance+0x1f9)[0x7fb55c2a2df9]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(+0x14deb)[0x7fb55c284deb]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(g_object_newv+0xd1)[0x7fb55c2866f1]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(+0x12056a)[0x7fb55cf4456a]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(+0x121995)[0x7fb55cf45995]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(+0x123371)[0x7fb55cf47371]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libglib-2.0.so.0(+0x4cbf7)[0x7fb55c894bf7]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libglib-2.0.so.0(g_markup_parse_context_parse+0xd8e)[0x7fb55c895a4e]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(+0x123764)[0x7fb55cf47764]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(gtk_builder_extend_with_template+0x1a8)[0x7fb55cf428a8]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(gtk_widget_init_template+0x107)[0x7fb55d19b867]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(+0x1b506e)[0x7fb55cfd906e]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(g_type_create_instance+0x1f9)[0x7fb55c2a2df9]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(+0x14deb)[0x7fb55c284deb]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(g_object_newv+0xd1)[0x7fb55c2866f1]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(g_object_new+0x104)[0x7fb55c286fb4]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(+0x1b72c5)[0x7fb55cfdb2c5]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(g_type_create_instance+0x1f9)[0x7fb55c2a2df9]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(+0x14deb)[0x7fb55c284deb]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(g_object_new_valist+0x163)[0x7fb55c286a53]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(g_object_new+0xf1)[0x7fb55c286fa1]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(gtk_file_chooser_native_new+0x58)[0x7fb55cfdbc78]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(+0x1b4ace)[0x7fb55cfd8ace]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(+0x15376)[0x7fb55c285376]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(g_object_new_valist+0x163)[0x7fb55c286a53]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(g_object_new+0xf1)[0x7fb55c286fa1]
/home/ryantm/.nix-profile/bin/remmina[0x41bfc6]
/home/ryantm/.nix-profile/bin/remmina[0x41c06a]
/home/ryantm/.nix-profile/bin/remmina[0x41cdbf]
/home/ryantm/.nix-profile/bin/remmina(remmina_file_editor_new_from_file+0x75e)[0x41e5be]
/home/ryantm/.nix-profile/bin/remmina(remmina_main_on_action_connections_new+0xb)[0x42715b]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(+0xfcb4)[0x7fb55c27fcb4]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(g_signal_emit_valist+0xc06)[0x7fb55c29a456]
/nix/store/2dvq5lj4kjxxrrfpmrkbr5yq34lnzj9d-glib-2.48.2/lib/libgobject-2.0.so.0(g_signal_emit+0x8f)[0x7fb55c29ab3f]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(+0x126bdd)[0x7fb55cf4abdd]
/nix/store/kkpsh76p9lb75qf6hiclz6znl0a76y7x-gtk+3-3.20.9/lib/libgtk-3.so.0(+0x126c45)[0x7fb55cf4ac45]
======= Memory map: ========
00400000-0044f000 r-xp 00000000 103:02 596414                            /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/bin/.remmina-wrapped
0064f000-00651000 r--p 0004f000 103:02 596414                            /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/bin/.remmina-wrapped
00651000-00652000 rw-p 00051000 103:02 596414                            /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/bin/.remmina-wrapped
00b89000-011f2000 rw-p 00000000 00:00 0                                  [heap]
7fb520000000-7fb520021000 rw-p 00000000 00:00 0 
7fb520021000-7fb524000000 ---p 00000000 00:00 0 
7fb528000000-7fb528022000 rw-p 00000000 00:00 0 
7fb528022000-7fb52c000000 ---p 00000000 00:00 0 
7fb52ccc0000-7fb52ccc5000 r-xp 00000000 103:02 274947                    /nix/store/hcikynv9dcnpbm871xxlmd56bppz4lad-gdk-pixbuf-2.36.4/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so
7fb52ccc5000-7fb52cec5000 ---p 00005000 103:02 274947                    /nix/store/hcikynv9dcnpbm871xxlmd56bppz4lad-gdk-pixbuf-2.36.4/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so
7fb52cec5000-7fb52cec6000 r--p 00005000 103:02 274947                    /nix/store/hcikynv9dcnpbm871xxlmd56bppz4lad-gdk-pixbuf-2.36.4/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so
7fb52cec6000-7fb52cec7000 rw-p 00006000 103:02 274947                    /nix/store/hcikynv9dcnpbm871xxlmd56bppz4lad-gdk-pixbuf-2.36.4/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so
7fb52cec7000-7fb52cec8000 ---p 00000000 00:00 0 
7fb52cec8000-7fb52d6c8000 rw-p 00000000 00:00 0 
7fb52d6c8000-7fb52d6ca000 r-xp 00000000 103:02 596433                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugins-gnome.so
7fb52d6ca000-7fb52d8c9000 ---p 00002000 103:02 596433                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugins-gnome.so
7fb52d8c9000-7fb52d8ca000 r--p 00001000 103:02 596433                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugins-gnome.so
7fb52d8ca000-7fb52d8cb000 rw-p 00002000 103:02 596433                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugins-gnome.so
7fb52d8cb000-7fb52d8ce000 r-xp 00000000 103:02 596432                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-xdmcp.so
7fb52d8ce000-7fb52dace000 ---p 00003000 103:02 596432                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-xdmcp.so
7fb52dace000-7fb52dacf000 r--p 00003000 103:02 596432                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-xdmcp.so
7fb52dacf000-7fb52dad0000 rw-p 00004000 103:02 596432                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-xdmcp.so
7fb52dad0000-7fb52dae4000 r-xp 00000000 103:02 2959                      /nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib/libnsl-2.24.so
7fb52dae4000-7fb52dce4000 ---p 00014000 103:02 2959                      /nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib/libnsl-2.24.so
7fb52dce4000-7fb52dce5000 r--p 00014000 103:02 2959                      /nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib/libnsl-2.24.so
7fb52dce5000-7fb52dce6000 rw-p 00015000 103:02 2959                      /nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib/libnsl-2.24.so
7fb52dce6000-7fb52dce8000 rw-p 00000000 00:00 0 
7fb52dce8000-7fb52dd06000 r-xp 00000000 103:02 540369                    /nix/store/002y7pi1ys5s84kvn7nz0mvj7g56nvqg-libvncserver-0.9.11/lib/libvncclient.so.1.0.0
7fb52dd06000-7fb52df06000 ---p 0001e000 103:02 540369                    /nix/store/002y7pi1ys5s84kvn7nz0mvj7g56nvqg-libvncserver-0.9.11/lib/libvncclient.so.1.0.0
7fb52df06000-7fb52df07000 r--p 0001e000 103:02 540369                    /nix/store/002y7pi1ys5s84kvn7nz0mvj7g56nvqg-libvncserver-0.9.11/lib/libvncclient.so.1.0.0
7fb52df07000-7fb52df08000 rw-p 0001f000 103:02 540369                    /nix/store/002y7pi1ys5s84kvn7nz0mvj7g56nvqg-libvncserver-0.9.11/lib/libvncclient.so.1.0.0
7fb52df08000-7fb52df11000 r-xp 00000000 103:02 596431                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-vnc.so
7fb52df11000-7fb52e111000 ---p 00009000 103:02 596431                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-vnc.so
7fb52e111000-7fb52e112000 r--p 00009000 103:02 596431                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-vnc.so
7fb52e112000-7fb52e113000 rw-p 0000a000 103:02 596431                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-vnc.so
7fb52e113000-7fb52e11a000 r-xp 00000000 103:02 581281                    /nix/store/d00ibz5s3s0719m9nx0sixff4wyxkwhl-usbredir-0.7.1/lib/libusbredirparser.so.1.0.0
7fb52e11a000-7fb52e319000 ---p 00007000 103:02 581281                    /nix/store/d00ibz5s3s0719m9nx0sixff4wyxkwhl-usbredir-0.7.1/lib/libusbredirparser.so.1.0.0
7fb52e319000-7fb52e31a000 r--p 00006000 103:02 581281                    /nix/store/d00ibz5s3s0719m9nx0sixff4wyxkwhl-usbredir-0.7.1/lib/libusbredirparser.so.1.0.0
7fb52e31a000-7fb52e31b000 rw-p 00007000 103:02 581281                    /nix/store/d00ibz5s3s0719m9nx0sixff4wyxkwhl-usbredir-0.7.1/lib/libusbredirparser.so.1.0.0
7fb52e31b000-7fb52e332000 r-xp 00000000 103:02 67050                     /nix/store/8fhp3g9sp2hgmrh8di13g184p851ppv8-libusb-1.0.19/lib/libusb-1.0.so.0.1.0
7fb52e332000-7fb52e531000 ---p 00017000 103:02 67050                     /nix/store/8fhp3g9sp2hgmrh8di13g184p851ppv8-libusb-1.0.19/lib/libusb-1.0.so.0.1.0
7fb52e531000-7fb52e532000 r--p 00016000 103:02 67050                     /nix/store/8fhp3g9sp2hgmrh8di13g184p851ppv8-libusb-1.0.19/lib/libusb-1.0.so.0.1.0
7fb52e532000-7fb52e533000 rw-p 00017000 103:02 67050                     /nix/store/8fhp3g9sp2hgmrh8di13g184p851ppv8-libusb-1.0.19/lib/libusb-1.0.so.0.1.0
7fb52e533000-7fb52e53c000 r-xp 00000000 103:02 581277                    /nix/store/d00ibz5s3s0719m9nx0sixff4wyxkwhl-usbredir-0.7.1/lib/libusbredirhost.so.1.0.0
7fb52e53c000-7fb52e73b000 ---p 00009000 103:02 581277                    /nix/store/d00ibz5s3s0719m9nx0sixff4wyxkwhl-usbredir-0.7.1/lib/libusbredirhost.so.1.0.0
7fb52e73b000-7fb52e73c000 r--p 00008000 103:02 581277                    /nix/store/d00ibz5s3s0719m9nx0sixff4wyxkwhl-usbredir-0.7.1/lib/libusbredirhost.so.1.0.0
7fb52e73c000-7fb52e73d000 rw-p 00009000 103:02 581277                    /nix/store/d00ibz5s3s0719m9nx0sixff4wyxkwhl-usbredir-0.7.1/lib/libusbredirhost.so.1.0.0
7fb52e73d000-7fb52e758000 r-xp 00000000 103:02 63944                     /nix/store/l4xn3df4ic4rd3j0cf3300bb4bf0q83l-cyrus-sasl-2.1.26/lib/libsasl2.so.3.0.0
7fb52e758000-7fb52e958000 ---p 0001b000 103:02 63944                     /nix/store/l4xn3df4ic4rd3j0cf3300bb4bf0q83l-cyrus-sasl-2.1.26/lib/libsasl2.so.3.0.0
7fb52e958000-7fb52e959000 r--p 0001b000 103:02 63944                     /nix/store/l4xn3df4ic4rd3j0cf3300bb4bf0q83l-cyrus-sasl-2.1.26/lib/libsasl2.so.3.0.0
7fb52e959000-7fb52e95a000 rw-p 0001c000 103:02 63944                     /nix/store/l4xn3df4ic4rd3j0cf3300bb4bf0q83l-cyrus-sasl-2.1.26/lib/libsasl2.so.3.0.0
7fb52e95a000-7fb52e95e000 r-xp 00000000 103:02 579564                    /nix/store/7jwfrryhxyn5xrwh30h16x5vwdw30iai-libpulseaudio-9.0/lib/libpulse-mainloop-glib.so.0.0.5
7fb52e95e000-7fb52eb5d000 ---p 00004000 103:02 579564                    /nix/store/7jwfrryhxyn5xrwh30h16x5vwdw30iai-libpulseaudio-9.0/lib/libpulse-mainloop-glib.so.0.0.5
7fb52eb5d000-7fb52eb5e000 r--p 00003000 103:02 579564                    /nix/store/7jwfrryhxyn5xrwh30h16x5vwdw30iai-libpulseaudio-9.0/lib/libpulse-mainloop-glib.so.0.0.5
7fb52eb5e000-7fb52eb5f000 rw-p 00004000 103:02 579564                    /nix/store/7jwfrryhxyn5xrwh30h16x5vwdw30iai-libpulseaudio-9.0/lib/libpulse-mainloop-glib.so.0.0.5
7fb52eb5f000-7fb52eb6d000 r-xp 00000000 103:02 538936                    /nix/store/kgrlj8nmdzzcnidgvfr0s3q4kmvdgmhq-celt-0.5.1.3/lib/libcelt051.so.0.0.0
7fb52eb6d000-7fb52ed6c000 ---p 0000e000 103:02 538936                    /nix/store/kgrlj8nmdzzcnidgvfr0s3q4kmvdgmhq-celt-0.5.1.3/lib/libcelt051.so.0.0.0
7fb52ed6c000-7fb52ed6d000 r--p 0000d000 103:02 538936                    /nix/store/kgrlj8nmdzzcnidgvfr0s3q4kmvdgmhq-celt-0.5.1.3/lib/libcelt051.so.0.0.0
7fb52ed6d000-7fb52ed6e000 rw-p 0000e000 103:02 538936                    /nix/store/kgrlj8nmdzzcnidgvfr0s3q4kmvdgmhq-celt-0.5.1.3/lib/libcelt051.so.0.0.0
7fb52ed6e000-7fb52ee7d000 r-xp 00000000 103:02 581372                    /nix/store/mmjvl8bi5nwi8s327jqqbqz0mgpj8y1g-spice-gtk-0.32/lib/libspice-client-glib-2.0.so.8.5.0
7fb52ee7d000-7fb52f07c000 ---p 0010f000 103:02 581372                    /nix/store/mmjvl8bi5nwi8s327jqqbqz0mgpj8y1g-spice-gtk-0.32/lib/libspice-client-glib-2.0.so.8.5.0
7fb52f07c000-7fb52f082000 r--p 0010e000 103:02 581372                    /nix/store/mmjvl8bi5nwi8s327jqqbqz0mgpj8y1g-spice-gtk-0.32/lib/libspice-client-glib-2.0.so.8.5.0
7fb52f082000-7fb52f083000 rw-p 00114000 103:02 581372                    /nix/store/mmjvl8bi5nwi8s327jqqbqz0mgpj8y1g-spice-gtk-0.32/lib/libspice-client-glib-2.0.so.8.5.0
7fb52f083000-7fb52f08f000 rw-p 00000000 00:00 0 
7fb52f08f000-7fb52f0ad000 r-xp 00000000 103:02 581376                    /nix/store/mmjvl8bi5nwi8s327jqqbqz0mgpj8y1g-spice-gtk-0.32/lib/libspice-client-gtk-3.0.so.5.0.0
7fb52f0ad000-7fb52f2ac000 ---p 0001e000 103:02 581376                    /nix/store/mmjvl8bi5nwi8s327jqqbqz0mgpj8y1g-spice-gtk-0.32/lib/libspice-client-gtk-3.0.so.5.0.0
7fb52f2ac000-7fb52f2ae000 r--p 0001d000 103:02 581376                    /nix/store/mmjvl8bi5nwi8s327jqqbqz0mgpj8y1g-spice-gtk-0.32/lib/libspice-client-gtk-3.0.so.5.0.0
7fb52f2ae000-7fb52f2af000 rw-p 0001f000 103:02 581376                    /nix/store/mmjvl8bi5nwi8s327jqqbqz0mgpj8y1g-spice-gtk-0.32/lib/libspice-client-gtk-3.0.so.5.0.0
7fb52f2af000-7fb52f2b3000 r-xp 00000000 103:02 596430                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-spice.so
7fb52f2b3000-7fb52f4b2000 ---p 00004000 103:02 596430                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-spice.so
7fb52f4b2000-7fb52f4b3000 r--p 00003000 103:02 596430                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-spice.so
7fb52f4b3000-7fb52f4b4000 rw-p 00004000 103:02 596430                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-spice.so
7fb52f4b4000-7fb52f4d3000 r-xp 00000000 103:02 361                       /nix/store/gs36amglhgii6i9nb7wrlps2lnvcq4f6-gcc-5.4.0-lib/lib/libgomp.so.1.0.0
7fb52f4d3000-7fb52f6d2000 ---p 0001f000 103:02 361                       /nix/store/gs36amglhgii6i9nb7wrlps2lnvcq4f6-gcc-5.4.0-lib/lib/libgomp.so.1.0.0
7fb52f6d2000-7fb52f6d3000 r--p 0001e000 103:02 361                       /nix/store/gs36amglhgii6i9nb7wrlps2lnvcq4f6-gcc-5.4.0-lib/lib/libgomp.so.1.0.0
7fb52f6d3000-7fb52f6d4000 rw-p 0001f000 103:02 361                       /nix/store/gs36amglhgii6i9nb7wrlps2lnvcq4f6-gcc-5.4.0-lib/lib/libgomp.so.1.0.0
7fb52f6d4000-7fb52f700000 r-xp 00000000 103:02 579507                    /nix/store/b40bcjpa2dc75d33xmq4xpx1yl819bhb-soxr-0.1.2/lib/libsoxr.so.0.1.1
7fb52f700000-7fb52f8ff000 ---p 0002c000 103:02 579507                    /nix/store/b40bcjpa2dc75d33xmq4xpx1yl819bhb-soxr-0.1.2/lib/libsoxr.so.0.1.1
7fb52f8ff000-7fb52f901000 r--p 0002b000 103:02 579507                    /nix/store/b40bcjpa2dc75d33xmq4xpx1yl819bhb-soxr-0.1.2/lib/libsoxr.so.0.1.1
7fb52f901000-7fb52f902000 rw-p 0002d000 103:02 579507                    /nix/store/b40bcjpa2dc75d33xmq4xpx1yl819bhb-soxr-0.1.2/lib/libsoxr.so.0.1.1
7fb52f902000-7fb52f937000 rw-p 00000000 00:00 0 
7fb52f937000-7fb52f939000 r-xp 00000000 103:02 369                       /nix/store/gs36amglhgii6i9nb7wrlps2lnvcq4f6-gcc-5.4.0-lib/lib/libssp.so.0.0.0
7fb52f939000-7fb52fb38000 ---p 00002000 103:02 369                       /nix/store/gs36amglhgii6i9nb7wrlps2lnvcq4f6-gcc-5.4.0-lib/lib/libssp.so.0.0.0
7fb52fb38000-7fb52fb39000 r--p 00001000 103:02 369                       /nix/store/gs36amglhgii6i9nb7wrlps2lnvcq4f6-gcc-5.4.0-lib/lib/libssp.so.0.0.0
7fb52fb39000-7fb52fb3a000 rw-p 00002000 103:02 369                       /nix/store/gs36amglhgii6i9nb7wrlps2lnvcq4f6-gcc-5.4.0-lib/lib/libssp.so.0.0.0
7fb52fb3a000-7fb52fbcb000 r-xp 00000000 103:02 24827                     /nix/store/skwr44w7r3ixybwkav98bzqxs0sql8sc-gmp-6.1.1/lib/libgmp.so.10.3.1
7fb52fbcb000-7fb52fdca000 ---p 00091000 103:02 24827                     /nix/store/skwr44w7r3ixybwkav98bzqxs0sql8sc-gmp-6.1.1/lib/libgmp.so.10.3.1
7fb52fdca000-7fb52fdcc000 r--p 00090000 103:02 24827                     /nix/store/skwr44w7r3ixybwkav98bzqxs0sql8sc-gmp-6.1.1/lib/libgmp.so.10.3.1
7fb52fdcc000-7fb52fdcd000 rw-p 00092000 103:02 24827                     /nix/store/skwr44w7r3ixybwkav98bzqxs0sql8sc-gmp-6.1.1/lib/libgmp.so.10.3.1
7fb52fdcd000-7fb52fe00000 r-xp 00000000 103:02 41141                     /nix/store/pvzbbp332jmsyn0jysng5gd02xxzdw8a-nettle-3.3/lib/libhogweed.so.4.3
7fb52fe00000-7fb52ffff000 ---p 00033000 103:02 41141                     /nix/store/pvzbbp332jmsyn0jysng5gd02xxzdw8a-nettle-3.3/lib/libhogweed.so.4.3
7fb52ffff000-7fb530001000 r--p 00032000 103:02 41141                     /nix/store/pvzbbp332jmsyn0jysng5gd02xxzdw8a-nettle-3.3/lib/libhogweed.so.4.3
7fb530001000-7fb530002000 rw-p 00034000 103:02 41141                     /nix/store/pvzbbp332jmsyn0jysng5gd02xxzdw8a-nettle-3.3/lib/libhogweed.so.4.3
7fb530002000-7fb530037000 r-xp 00000000 103:02 41145                     /nix/store/pvzbbp332jmsyn0jysng5gd02xxzdw8a-nettle-3.3/lib/libnettle.so.6.3
7fb530037000-7fb530236000 ---p 00035000 103:02 41145                     /nix/store/pvzbbp332jmsyn0jysng5gd02xxzdw8a-nettle-3.3/lib/libnettle.so.6.3
7fb530236000-7fb530238000 r--p 00034000 103:02 41145                     /nix/store/pvzbbp332jmsyn0jysng5gd02xxzdw8a-nettle-3.3/lib/libnettle.so.6.3
7fb530238000-7fb530239000 rw-p 00036000 103:02 41145                     /nix/store/pvzbbp332jmsyn0jysng5gd02xxzdw8a-nettle-3.3/lib/libnettle.so.6.3
7fb530239000-7fb53024a000 r-xp 00000000 103:02 27765                     /nix/store/k4dhwv0pmy29svprl1gd49j75nn9vhsl-libtasn1-4.10/lib/libtasn1.so.6.5.3
7fb53024a000-7fb53044a000 ---p 00011000 103:02 27765                     /nix/store/k4dhwv0pmy29svprl1gd49j75nn9vhsl-libtasn1-4.10/lib/libtasn1.so.6.5.3
7fb53044a000-7fb53044b000 r--p 00011000 103:02 27765                     /nix/store/k4dhwv0pmy29svprl1gd49j75nn9vhsl-libtasn1-4.10/lib/libtasn1.so.6.5.3
7fb53044b000-7fb53044c000 rw-p 00012000 103:02 27765                     /nix/store/k4dhwv0pmy29svprl1gd49j75nn9vhsl-libtasn1-4.10/lib/libtasn1.so.6.5.3
7fb53044c000-7fb53047e000 r-xp 00000000 103:02 26674                     /nix/store/9w3ci6fskmz3nw27fb68hybfa5v1r33f-libidn-1.33/lib/libidn.so.11.6.16
7fb53047e000-7fb53067e000 ---p 00032000 103:02 26674                     /nix/store/9w3ci6fskmz3nw27fb68hybfa5v1r33f-libidn-1.33/lib/libidn.so.11.6.16
7fb53067e000-7fb53067f000 r--p 00032000 103:02 26674                     /nix/store/9w3ci6fskmz3nw27fb68hybfa5v1r33f-libidn-1.33/lib/libidn.so.11.6.16
7fb53067f000-7fb530680000 rw-p 00033000 103:02 26674                     /nix/store/9w3ci6fskmz3nw27fb68hybfa5v1r33f-libidn-1.33/lib/libidn.so.11.6.16
7fb530680000-7fb5306d9000 r-xp 00000000 103:02 41694                     /nix/store/s119gmai9kl96jjizv7pwc7qly2i51fc-p11-kit-0.23.2/lib/libp11-kit.so.0.1.0
7fb5306d9000-7fb5308d9000 ---p 00059000 103:02 41694                     /nix/store/s119gmai9kl96jjizv7pwc7qly2i51fc-p11-kit-0.23.2/lib/libp11-kit.so.0.1.0
7fb5308d9000-7fb5308e3000 r--p 00059000 103:02 41694                     /nix/store/s119gmai9kl96jjizv7pwc7qly2i51fc-p11-kit-0.23.2/lib/libp11-kit.so.0.1.0
7fb5308e3000-7fb5308e5000 rw-p 00063000 103:02 41694                     /nix/store/s119gmai9kl96jjizv7pwc7qly2i51fc-p11-kit-0.23.2/lib/libp11-kit.so.0.1.0
7fb5308e5000-7fb5308eb000 r-xp 00000000 103:02 538873                    /nix/store/ymlr1mp5b3nbks2baj46d9df68x05lqj-libogg-1.3.2/lib/libogg.so.0.8.2
7fb5308eb000-7fb530aea000 ---p 00006000 103:02 538873                    /nix/store/ymlr1mp5b3nbks2baj46d9df68x05lqj-libogg-1.3.2/lib/libogg.so.0.8.2
7fb530aea000-7fb530aeb000 r--p 00005000 103:02 538873                    /nix/store/ymlr1mp5b3nbks2baj46d9df68x05lqj-libogg-1.3.2/lib/libogg.so.0.8.2
7fb530aeb000-7fb530aec000 rw-p 00006000 103:02 538873                    /nix/store/ymlr1mp5b3nbks2baj46d9df68x05lqj-libogg-1.3.2/lib/libogg.so.0.8.2
7fb530aec000-7fb530b43000 r-xp 00000000 103:02 538985                    /nix/store/3xksay4cfiali4dirzfhpmi5i5a81c78-flac-1.3.2/lib/libFLAC.so.8.3.0
7fb530b43000-7fb530d42000 ---p 00057000 103:02 538985                    /nix/store/3xksay4cfiali4dirzfhpmi5i5a81c78-flac-1.3.2/lib/libFLAC.so.8.3.0
7fb530d42000-7fb530d44000 r--p 00056000 103:02 538985                    /nix/store/3xksay4cfiali4dirzfhpmi5i5a81c78-flac-1.3.2/lib/libFLAC.so.8.3.0
7fb530d44000-7fb530d45000 rw-p 00058000 103:02 538985                    /nix/store/3xksay4cfiali4dirzfhpmi5i5a81c78-flac-1.3.2/lib/libFLAC.so.8.3.0
7fb530d45000-7fb530db9000 r-xp 00000000 103:02 540462                    /nix/store/nsy53izwdx68y2sj46qgfv7hdvg4v0hg-libsndfile-1.0.27/lib/libsndfile.so.1.0.27
7fb530db9000-7fb530fb8000 ---p 00074000 103:02 540462                    /nix/store/nsy53izwdx68y2sj46qgfv7hdvg4v0hg-libsndfile-1.0.27/lib/libsndfile.so.1.0.27
7fb530fb8000-7fb530fbb000 r--p 00073000 103:02 540462                    /nix/store/nsy53izwdx68y2sj46qgfv7hdvg4v0hg-libsndfile-1.0.27/lib/libsndfile.so.1.0.27
7fb530fbb000-7fb530fbc000 rw-p 00076000 103:02 540462                    /nix/store/nsy53izwdx68y2sj46qgfv7hdvg4v0hg-libsndfile-1.0.27/lib/libsndfile.so.1.0.27
7fb530fbc000-7fb530fbe000 rw-p 00000000 00:00 0 
7fb530fbe000-7fb530fc8000 r-xp 00000000 103:02 524297                    /nix/store/3rrp9l6cj3av7i2m5f51rsym9a3lx9r1-json-c-0.12/lib/libjson-c.so.2.0.1
7fb530fc8000-7fb5311c7000 ---p 0000a000 103:02 524297                    /nix/store/3rrp9l6cj3av7i2m5f51rsym9a3lx9r1-json-c-0.12/lib/libjson-c.so.2.0.1
7fb5311c7000-7fb5311c8000 r--p 00009000 103:02 524297                    /nix/store/3rrp9l6cj3av7i2m5f51rsym9a3lx9r1-json-c-0.12/lib/libjson-c.so.2.0.1
7fb5311c8000-7fb5311c9000 rw-p 0000a000 103:02 524297                    /nix/store/3rrp9l6cj3av7i2m5f51rsym9a3lx9r1-json-c-0.12/lib/libjson-c.so.2.0.1
7fb5311c9000-7fb531247000 r-xp 00000000 103:02 579575                    /nix/store/7jwfrryhxyn5xrwh30h16x5vwdw30iai-libpulseaudio-9.0/lib/pulseaudio/libpulsecommon-9.0.so
7fb531247000-7fb531447000 ---p 0007e000 103:02 579575                    /nix/store/7jwfrryhxyn5xrwh30h16x5vwdw30iai-libpulseaudio-9.0/lib/pulseaudio/libpulsecommon-9.0.so
7fb531447000-7fb531449000 r--p 0007e000 103:02 579575                    /nix/store/7jwfrryhxyn5xrwh30h16x5vwdw30iai-libpulseaudio-9.0/lib/pulseaudio/libpulsecommon-9.0.so
7fb531449000-7fb53144a000 rw-p 00080000 103:02 579575                    /nix/store/7jwfrryhxyn5xrwh30h16x5vwdw30iai-libpulseaudio-9.0/lib/pulseaudio/libpulsecommon-9.0.so
7fb53144a000-7fb5314b4000 r-xp 00000000 103:02 524516                    /nix/store/n6hx4f7w8phj6qsawqnwl7i3px0cpykq-lame-3.99.5-lib/lib/libmp3lame.so.0.0.0
7fb5314b4000-7fb5316b3000 ---p 0006a000 103:02 524516                    /nix/store/n6hx4f7w8phj6qsawqnwl7i3px0cpykq-lame-3.99.5-lib/lib/libmp3lame.so.0.0.0
7fb5316b3000-7fb5316b5000 r--p 00069000 103:02 524516                    /nix/store/n6hx4f7w8phj6qsawqnwl7i3px0cpykq-lame-3.99.5-lib/lib/libmp3lame.so.0.0.0
7fb5316b5000-7fb5316b6000 rw-p 0006b000 103:02 524516                    /nix/store/n6hx4f7w8phj6qsawqnwl7i3px0cpykq-lame-3.99.5-lib/lib/libmp3lame.so.0.0.0
7fb5316b6000-7fb5316e4000 rw-p 00000000 00:00 0 
7fb5316e4000-7fb53172f000 r-xp 00000000 103:02 538922                    /nix/store/qbr7pnp8i2cgiqd47p1g2c1v9xc6kjv3-libopus-1.1.2/lib/libopus.so.0.5.2
7fb53172f000-7fb53192f000 ---p 0004b000 103:02 538922                    /nix/store/qbr7pnp8i2cgiqd47p1g2c1v9xc6kjv3-libopus-1.1.2/lib/libopus.so.0.5.2
7fb53192f000-7fb531930000 r--p 0004b000 103:02 538922                    /nix/store/qbr7pnp8i2cgiqd47p1g2c1v9xc6kjv3-libopus-1.1.2/lib/libopus.so.0.5.2
7fb531930000-7fb531931000 rw-p 0004c000 103:02 538922                    /nix/store/qbr7pnp8i2cgiqd47p1g2c1v9xc6kjv3-libopus-1.1.2/lib/libopus.so.0.5.2
7fb531931000-7fb53194a000 r-xp 00000000 103:02 539893                    /nix/store/xpip6gs8a0naa12cb585aw26i7i255b9-libtheora-1.1.1/lib/libtheoradec.so.1.1.4
7fb53194a000-7fb531b49000 ---p 00019000 103:02 539893                    /nix/store/xpip6gs8a0naa12cb585aw26i7i255b9-libtheora-1.1.1/lib/libtheoradec.so.1.1.4
7fb531b49000-7fb531b4a000 r--p 00018000 103:02 539893                    /nix/store/xpip6gs8a0naa12cb585aw26i7i255b9-libtheora-1.1.1/lib/libtheoradec.so.1.1.4
7fb531b4a000-7fb531b4b000 rw-p 00019000 103:02 539893                    /nix/store/xpip6gs8a0naa12cb585aw26i7i255b9-libtheora-1.1.1/lib/libtheoradec.so.1.1.4
7fb531b4b000-7fb531b89000 r-xp 00000000 103:02 539897                    /nix/store/xpip6gs8a0naa12cb585aw26i7i255b9-libtheora-1.1.1/lib/libtheoraenc.so.1.1.2
7fb531b89000-7fb531d89000 ---p 0003e000 103:02 539897                    /nix/store/xpip6gs8a0naa12cb585aw26i7i255b9-libtheora-1.1.1/lib/libtheoraenc.so.1.1.2
7fb531d89000-7fb531d8a000 r--p 0003e000 103:02 539897                    /nix/store/xpip6gs8a0naa12cb585aw26i7i255b9-libtheora-1.1.1/lib/libtheoraenc.so.1.1.2
7fb531d8a000-7fb531d8b000 rw-p 0003f000 103:02 539897                    /nix/store/xpip6gs8a0naa12cb585aw26i7i255b9-libtheora-1.1.1/lib/libtheoraenc.so.1.1.2
7fb531d8b000-7fb531db5000 r-xp 00000000 103:02 540375                    /nix/store/ggb50g170qzkxmk24y8h4a5f0gr8dyrw-libvorbis-1.3.5/lib/libvorbis.so.0.4.8
7fb531db5000-7fb531fb5000 ---p 0002a000 103:02 540375                    /nix/store/ggb50g170qzkxmk24y8h4a5f0gr8dyrw-libvorbis-1.3.5/lib/libvorbis.so.0.4.8
7fb531fb5000-7fb531fb6000 r--p 0002a000 103:02 540375                    /nix/store/ggb50g170qzkxmk24y8h4a5f0gr8dyrw-libvorbis-1.3.5/lib/libvorbis.so.0.4.8
7fb531fb6000-7fb531fb7000 rw-p 0002b000 103:02 540375                    /nix/store/ggb50g170qzkxmk24y8h4a5f0gr8dyrw-libvorbis-1.3.5/lib/libvorbis.so.0.4.8
7fb531fb7000-7fb532044000 r-xp 00000000 103:02 540383                    /nix/store/ggb50g170qzkxmk24y8h4a5f0gr8dyrw-libvorbis-1.3.5/lib/libvorbisenc.so.2.0.11
7fb532044000-7fb532244000 ---p 0008d000 103:02 540383                    /nix/store/ggb50g170qzkxmk24y8h4a5f0gr8dyrw-libvorbis-1.3.5/lib/libvorbisenc.so.2.0.11
7fb532244000-7fb532260000 r--p 0008d000 103:02 540383                    /nix/store/ggb50g170qzkxmk24y8h4a5f0gr8dyrw-libvorbis-1.3.5/lib/libvorbisenc.so.2.0.11
7fb532260000-7fb532261000 rw-p 000a9000 103:02 540383                    /nix/store/ggb50g170qzkxmk24y8h4a5f0gr8dyrw-libvorbis-1.3.5/lib/libvorbisenc.so.2.0.11
7fb532261000-7fb532456000 r-xp 00000000 103:02 540451                    /nix/store/7vnllyxaxvf054avirwrfhw48wydh7b8-libvpx-1.5.0/lib/libvpx.so.3.0.0
7fb532456000-7fb532655000 ---p 001f5000 103:02 540451                    /nix/store/7vnllyxaxvf054avirwrfhw48wydh7b8-libvpx-1.5.0/lib/libvpx.so.3.0.0
7fb532655000-7fb532657000 r--p 001f4000 103:02 540451                    /nix/store/7vnllyxaxvf054avirwrfhw48wydh7b8-libvpx-1.5.0/lib/libvpx.so.3.0.0
7fb532657000-7fb532658000 rw-p 001f6000 103:02 540451                    /nix/store/7vnllyxaxvf054avirwrfhw48wydh7b8-libvpx-1.5.0/lib/libvpx.so.3.0.0
7fb532658000-7fb53265f000 rw-p 00000000 00:00 0 
7fb53265f000-7fb532757000 r-xp 00000000 103:02 582289                    /nix/store/4qfvzrcvgbam9yqg4w0hg056yanjaih1-x264-20160615-2245-lib/lib/libx264.so.148
7fb532757000-7fb532956000 ---p 000f8000 103:02 582289                    /nix/store/4qfvzrcvgbam9yqg4w0hg056yanjaih1-x264-20160615-2245-lib/lib/libx264.so.148
7fb532956000-7fb532957000 r--p 000f7000 103:02 582289                    /nix/store/4qfvzrcvgbam9yqg4w0hg056yanjaih1-x264-20160615-2245-lib/lib/libx264.so.148
7fb532957000-7fb532958000 rw-p 000f8000 103:02 582289                    /nix/store/4qfvzrcvgbam9yqg4w0hg056yanjaih1-x264-20160615-2245-lib/lib/libx264.so.148
7fb532958000-7fb5329d3000 rw-p 00000000 00:00 0 
7fb5329d3000-7fb532d1e000 r-xp 00000000 103:02 582304                    /nix/store/d1k8cd6xyi6011dxp2671xg6za437rb5-x265-1.9/lib/libx265.so.79
7fb532d1e000-7fb532f1d000 ---p 0034b000 103:02 582304                    /nix/store/d1k8cd6xyi6011dxp2671xg6za437rb5-x265-1.9/lib/libx265.so.79
7fb532f1d000-7fb532f1f000 r--p 0034a000 103:02 582304                    /nix/store/d1k8cd6xyi6011dxp2671xg6za437rb5-x265-1.9/lib/libx265.so.79
7fb532f1f000-7fb532f20000 rw-p 0034c000 103:02 582304                    /nix/store/d1k8cd6xyi6011dxp2671xg6za437rb5-x265-1.9/lib/libx265.so.79
7fb532f20000-7fb532f25000 rw-p 00000000 00:00 0 
7fb532f25000-7fb532fc6000 r-xp 00000000 103:02 587688                    /nix/store/yxivn87jq5041mjg96iiv9qc5l1xpdr3-xvidcore-1.3.4/lib/libxvidcore.so.4.3
7fb532fc6000-7fb5331c5000 ---p 000a1000 103:02 587688                    /nix/store/yxivn87jq5041mjg96iiv9qc5l1xpdr3-xvidcore-1.3.4/lib/libxvidcore.so.4.3
7fb5331c5000-7fb5331c6000 r--p 000a0000 103:02 587688                    /nix/store/yxivn87jq5041mjg96iiv9qc5l1xpdr3-xvidcore-1.3.4/lib/libxvidcore.so.4.3
7fb5331c6000-7fb5331d0000 rw-p 000a1000 103:02 587688                    /nix/store/yxivn87jq5041mjg96iiv9qc5l1xpdr3-xvidcore-1.3.4/lib/libxvidcore.so.4.3
7fb5331d0000-7fb533239000 rw-p 00000000 00:00 0 
7fb533239000-7fb533254000 r-xp 00000000 103:02 540198                    /nix/store/4z7rkfrbdwk5qbga92g60adqf04p6a2a-libva-1.7.0/lib/libva.so.1.3900.0
7fb533254000-7fb533453000 ---p 0001b000 103:02 540198                    /nix/store/4z7rkfrbdwk5qbga92g60adqf04p6a2a-libva-1.7.0/lib/libva.so.1.3900.0
7fb533453000-7fb533454000 r--p 0001a000 103:02 540198                    /nix/store/4z7rkfrbdwk5qbga92g60adqf04p6a2a-libva-1.7.0/lib/libva.so.1.3900.0
7fb533454000-7fb533455000 rw-p 0001b000 103:02 540198                    /nix/store/4z7rkfrbdwk5qbga92g60adqf04p6a2a-libva-1.7.0/lib/libva.so.1.3900.0
7fb533455000-7fb53346e000 r-xp 00000000 103:02 589103                    /nix/store/hc5v5jbxd5328igam8bwdjbq1f42rgrs-ffmpeg-2.8.10/lib/libswresample.so.1.2.101
7fb53346e000-7fb53366d000 ---p 00019000 103:02 589103                    /nix/store/hc5v5jbxd5328igam8bwdjbq1f42rgrs-ffmpeg-2.8.10/lib/libswresample.so.1.2.101
7fb53366d000-7fb53366f000 r--p 00018000 103:02 589103                    /nix/store/hc5v5jbxd5328igam8bwdjbq1f42rgrs-ffmpeg-2.8.10/lib/libswresample.so.1.2.101
7fb53366f000-7fb533670000 rw-p 0001a000 103:02 589103                    /nix/store/hc5v5jbxd5328igam8bwdjbq1f42rgrs-ffmpeg-2.8.10/lib/libswresample.so.1.2.101
7fb533670000-7fb53367c000 r-xp 00000000 103:02 2951                      /nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib/libcrypt-2.24.so
7fb53367c000-7fb53387b000 ---p 0000c000 103:02 2951                      /nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib/libcrypt-2.24.so
7fb53387b000-7fb53387c000 r--p 0000b000 103:02 2951                      /nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib/libcrypt-2.24.so
7fb53387c000-7fb53387d000 rw-p 0000c000 103:02 2951                      /nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib/libcrypt-2.24.so
7fb53387d000-7fb5338ab000 rw-p 00000000 00:00 0 
7fb5338ab000-7fb5338bb000 r-xp 00000000 103:02 67526                     /nix/store/yjr2rkx8cvfvq13v6mh6gc4wm5qw1sdf-avahi-0.6.32/lib/libavahi-client.so.3.2.9
7fb5338bb000-7fb533aba000 ---p 00010000 103:02 67526                     /nix/store/yjr2rkx8cvfvq13v6mh6gc4wm5qw1sdf-avahi-0.6.32/lib/libavahi-client.so.3.2.9
7fb533aba000-7fb533abb000 r--p 0000f000 103:02 67526                     /nix/store/yjr2rkx8cvfvq13v6mh6gc4wm5qw1sdf-avahi-0.6.32/lib/libavahi-client.so.3.2.9
7fb533abb000-7fb533abc000 rw-p 00010000 103:02 67526                     /nix/store/yjr2rkx8cvfvq13v6mh6gc4wm5qw1sdf-avahi-0.6.32/lib/libavahi-client.so.3.2.9
7fb533abc000-7fb533ac8000 r-xp 00000000 103:02 67533                     /nix/store/yjr2rkx8cvfvq13v6mh6gc4wm5qw1sdf-avahi-0.6.32/lib/libavahi-common.so.3.5.3
7fb533ac8000-7fb533cc7000 ---p 0000c000 103:02 67533                     /nix/store/yjr2rkx8cvfvq13v6mh6gc4wm5qw1sdf-avahi-0.6.32/lib/libavahi-common.so.3.5.3
7fb533cc7000-7fb533cc8000 r--p 0000b000 103:02 67533                     /nix/store/yjr2rkx8cvfvq13v6mh6gc4wm5qw1sdf-avahi-0.6.32/lib/libavahi-common.so.3.5.3
7fb533cc8000-7fb533cc9000 rw-p 0000c000 103:02 67533                     /nix/store/yjr2rkx8cvfvq13v6mh6gc4wm5qw1sdf-avahi-0.6.32/lib/libavahi-common.so.3.5.3
7fb533cc9000-7fb533df2000 r-xp 00000000 103:02 55780                     /nix/store/hndiy8f8r1kicm6h9hwlnhmk42rr7jkc-gnutls-3.4.17/lib/libgnutls.so.30.7.0
7fb533df2000-7fb533ff2000 ---p 00129000 103:02 55780                     /nix/store/hndiy8f8r1kicm6h9hwlnhmk42rr7jkc-gnutls-3.4.17/lib/libgnutls.so.30.7.0
7fb533ff2000-7fb533ffe000 r--p 00129000 103:02 55780                     /nix/store/hndiy8f8r1kicm6h9hwlnhmk42rr7jkc-gnutls-3.4.17/lib/libgnutls.so.30.7.0
7fb533ffe000-7fb533fff000 rw-p 00135000 103:02 55780                     /nix/store/hndiy8f8r1kicm6h9hwlnhmk42rr7jkc-gnutls-3.4.17/lib/libgnutls.so.30.7.0
7fb533fff000-7fb534000000 rw-p 00000000 00:00 0 
7fb534000000-7fb534022000 rw-p 00000000 00:00 0 
7fb534022000-7fb538000000 ---p 00000000 00:00 0 
7fb538159000-7fb5381a9000 r-xp 00000000 103:02 579572                    /nix/store/7jwfrryhxyn5xrwh30h16x5vwdw30iai-libpulseaudio-9.0/lib/libpulse.so.0.20.0
7fb5381a9000-7fb5383a8000 ---p 00050000 103:02 579572                    /nix/store/7jwfrryhxyn5xrwh30h16x5vwdw30iai-libpulseaudio-9.0/lib/libpulse.so.0.20.0
7fb5383a8000-7fb5383aa000 r--p 0004f000 103:02 579572                    /nix/store/7jwfrryhxyn5xrwh30h16x5vwdw30iai-libpulseaudio-9.0/lib/libpulse.so.0.20.0
7fb5383aa000-7fb5383ab000 rw-p 00051000 103:02 579572                    /nix/store/7jwfrryhxyn5xrwh30h16x5vwdw30iai-libpulseaudio-9.0/lib/libpulse.so.0.20.0
7fb5383ab000-7fb5384a9000 r-xp 00000000 103:02 16947                     /nix/store/kjk6i2mqga8v48s4vnzi1lqyv7wdhq2z-alsa-lib-1.1.1/lib/libasound.so.2.0.0
7fb5384a9000-7fb5386a9000 ---p 000fe000 103:02 16947                     /nix/store/kjk6i2mqga8v48s4vnzi1lqyv7wdhq2z-alsa-lib-1.1.1/lib/libasound.so.2.0.0
7fb5386a9000-7fb5386b1000 r--p 000fe000 103:02 16947                     /nix/store/kjk6i2mqga8v48s4vnzi1lqyv7wdhq2z-alsa-lib-1.1.1/lib/libasound.so.2.0.0
7fb5386b1000-7fb5386b2000 rw-p 00106000 103:02 16947                     /nix/store/kjk6i2mqga8v48s4vnzi1lqyv7wdhq2z-alsa-lib-1.1.1/lib/libasound.so.2.0.0
7fb5386b2000-7fb5386fe000 r-xp 00000000 103:02 589096                    /nix/store/hc5v5jbxd5328igam8bwdjbq1f42rgrs-ffmpeg-2.8.10/lib/libavutil.so.54.31.100
7fb5386fe000-7fb5388fd000 ---p 0004c000 103:02 589096                    /nix/store/hc5v5jbxd5328igam8bwdjbq1f42rgrs-ffmpeg-2.8.10/lib/libavutil.so.54.31.100
7fb5388fd000-7fb538903000 r--p 0004b000 103:02 589096                    /nix/store/hc5v5jbxd5328igam8bwdjbq1f42rgrs-ffmpeg-2.8.10/lib/libavutil.so.54.31.100
7fb538903000-7fb538904000 rw-p 00051000 103:02 589096                    /nix/store/hc5v5jbxd5328igam8bwdjbq1f42rgrs-ffmpeg-2.8.10/lib/libavutil.so.54.31.100
7fb538904000-7fb53890a000 rw-p 00000000 00:00 0 
7fb53890a000-7fb5393e0000 r-xp 00000000 103:02 588472                    /nix/store/hc5v5jbxd5328igam8bwdjbq1f42rgrs-ffmpeg-2.8.10/lib/libavcodec.so.56.60.100
7fb5393e0000-7fb5395e0000 ---p 00ad6000 103:02 588472                    /nix/store/hc5v5jbxd5328igam8bwdjbq1f42rgrs-ffmpeg-2.8.10/lib/libavcodec.so.56.60.100
7fb5395e0000-7fb539609000 r--p 00ad6000 103:02 588472                    /nix/store/hc5v5jbxd5328igam8bwdjbq1f42rgrs-ffmpeg-2.8.10/lib/libavcodec.so.56.60.100
7fb539609000-7fb53962a000 rw-p 00aff000 103:02 588472                    /nix/store/hc5v5jbxd5328igam8bwdjbq1f42rgrs-ffmpeg-2.8.10/lib/libavcodec.so.56.60.100
7fb53962a000-7fb539b21000 rw-p 00000000 00:00 0 
7fb539b21000-7fb539b9a000 r-xp 00000000 103:02 72079                     /nix/store/hc0bj4957y6p5098mq2lrzdcr1mzb0b3-cups-2.1.4/lib/libcups.so.2
7fb539b9a000-7fb539d9a000 ---p 00079000 103:02 72079                     /nix/store/hc0bj4957y6p5098mq2lrzdcr1mzb0b3-cups-2.1.4/lib/libcups.so.2
7fb539d9a000-7fb539da2000 r--p 00079000 103:02 72079                     /nix/store/hc0bj4957y6p5098mq2lrzdcr1mzb0b3-cups-2.1.4/lib/libcups.so.2
7fb539da2000-7fb539da3000 rw-p 00081000 103:02 72079                     /nix/store/hc0bj4957y6p5098mq2lrzdcr1mzb0b3-cups-2.1.4/lib/libcups.so.2
7fb539da3000-7fb539e07000 r-xp 00000000 103:02 3882                      /nix/store/rxahqlnfsl01gzx4k3b67l78hi4n6wdi-openssl-1.0.2k/lib/libssl.so.1.0.0
7fb539e07000-7fb53a006000 ---p 00064000 103:02 3882                      /nix/store/rxahqlnfsl01gzx4k3b67l78hi4n6wdi-openssl-1.0.2k/lib/libssl.so.1.0.0
7fb53a006000-7fb53a00b000 r--p 00063000 103:02 3882                      /nix/store/rxahqlnfsl01gzx4k3b67l78hi4n6wdi-openssl-1.0.2k/lib/libssl.so.1.0.0
7fb53a00b000-7fb53a011000 rw-p 00068000 103:02 3882                      /nix/store/rxahqlnfsl01gzx4k3b67l78hi4n6wdi-openssl-1.0.2k/lib/libssl.so.1.0.0
7fb53a011000-7fb53a0e8000 r-xp 00000000 103:02 594422                    /nix/store/c6yv1dwr3bzgpw0b6f65izy9pb0gl8gb-freerdp-git-2016-09-30/lib/libwinpr.so.2.0.0
7fb53a0e8000-7fb53a2e8000 ---p 000d7000 103:02 594422                    /nix/store/c6yv1dwr3bzgpw0b6f65izy9pb0gl8gb-freerdp-git-2016-09-30/lib/libwinpr.so.2.0.0
7fb53a2e8000-7fb53a2ef000 r--p 000d7000 103:02 594422                    /nix/store/c6yv1dwr3bzgpw0b6f65izy9pb0gl8gb-freerdp-git-2016-09-30/lib/libwinpr.so.2.0.0
7fb53a2ef000-7fb53a2f3000 rw-p 000de000 103:02 594422                    /nix/store/c6yv1dwr3bzgpw0b6f65izy9pb0gl8gb-freerdp-git-2016-09-30/lib/libwinpr.so.2.0.0
7fb53a2f3000-7fb53a304000 rw-p 00000000 00:00 0 
7fb53a304000-7fb53a3a1000 r-xp 00000000 103:02 594388                    /nix/store/c6yv1dwr3bzgpw0b6f65izy9pb0gl8gb-freerdp-git-2016-09-30/lib/libfreerdp-client.so.2.0.0
7fb53a3a1000-7fb53a5a1000 ---p 0009d000 103:02 594388                    /nix/store/c6yv1dwr3bzgpw0b6f65izy9pb0gl8gb-freerdp-git-2016-09-30/lib/libfreerdp-client.so.2.0.0
7fb53a5a1000-7fb53a5a3000 r--p 0009d000 103:02 594388                    /nix/store/c6yv1dwr3bzgpw0b6f65izy9pb0gl8gb-freerdp-git-2016-09-30/lib/libfreerdp-client.so.2.0.0
7fb53a5a3000-7fb53a5a7000 rw-p 0009f000 103:02 594388                    /nix/store/c6yv1dwr3bzgpw0b6f65izy9pb0gl8gb-freerdp-git-2016-09-30/lib/libfreerdp-client.so.2.0.0
7fb53a5a7000-7fb53a6de000 r-xp 00000000 103:02 594404                    /nix/store/c6yv1dwr3bzgpw0b6f65izy9pb0gl8gb-freerdp-git-2016-09-30/lib/libfreerdp.so.2.0.0
7fb53a6de000-7fb53a8de000 ---p 00137000 103:02 594404                    /nix/store/c6yv1dwr3bzgpw0b6f65izy9pb0gl8gb-freerdp-git-2016-09-30/lib/libfreerdp.so.2.0.0
7fb53a8de000-7fb53a8e5000 r--p 00137000 103:02 594404                    /nix/store/c6yv1dwr3bzgpw0b6f65izy9pb0gl8gb-freerdp-git-2016-09-30/lib/libfreerdp.so.2.0.0
7fb53a8e5000-7fb53a8ed000 rw-p 0013e000 103:02 594404                    /nix/store/c6yv1dwr3bzgpw0b6f65izy9pb0gl8gb-freerdp-git-2016-09-30/lib/libfreerdp.so.2.0.0
7fb53a8ed000-7fb53a8ee000 rw-p 00000000 00:00 0 
7fb53a8ee000-7fb53a901000 r-xp 00000000 103:02 596429                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-rdp.so
7fb53a901000-7fb53ab01000 ---p 00013000 103:02 596429                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-rdp.so
7fb53ab01000-7fb53ab03000 r--p 00013000 103:02 596429                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-rdp.so
7fb53ab03000-7fb53ab04000 rw-p 00015000 103:02 596429                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-rdp.so
7fb53ab04000-7fb53ab29000 r-xp 00000000 103:02 541124                    /nix/store/lyhfi5a9d3ikdia5223wcr3qlq4gsdyg-libxkbfile-1.0.9/lib/libxkbfile.so.1.0.2
7fb53ab29000-7fb53ad28000 ---p 00025000 103:02 541124                    /nix/store/lyhfi5a9d3ikdia5223wcr3qlq4gsdyg-libxkbfile-1.0.9/lib/libxkbfile.so.1.0.2
7fb53ad28000-7fb53ad29000 r--p 00024000 103:02 541124                    /nix/store/lyhfi5a9d3ikdia5223wcr3qlq4gsdyg-libxkbfile-1.0.9/lib/libxkbfile.so.1.0.2
7fb53ad29000-7fb53ad2a000 rw-p 00025000 103:02 541124                    /nix/store/lyhfi5a9d3ikdia5223wcr3qlq4gsdyg-libxkbfile-1.0.9/lib/libxkbfile.so.1.0.2
7fb53ad2a000-7fb53ad35000 r-xp 00000000 103:02 596428                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-nx.so
7fb53ad35000-7fb53af34000 ---p 0000b000 103:02 596428                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-nx.so
7fb53af34000-7fb53af35000 r--p 0000a000 103:02 596428                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-nx.so
7fb53af35000-7fb53af36000 rw-p 0000b000 103:02 596428                    /nix/store/80lw3lslzysbg9yr9ay41jaa7saimdyl-remmina-1.2.0-rcgit.15/lib/remmina/plugins/remmina-plugin-nx.so
7fb53af36000-7fb53af66000 r-xp 00000000 103:02 305364                    /nix/store/qs15x3pwsdbhlbv2xvzh78mm5282z65y-gvfs-1.30.1/lib/gio/modules/libgvfsdbus.so
7fb53af66000-7fb53b166000 ---p 00030000 103:02 305364                    /nix/store/qs15x3pwsdbhlbv2xvzh78mm5282z65y-gvfs-1.30.1/lib/gio/modules/libgvfsdbus.so
7fb53b166000-7fb53b168000 r--p 00030000 103:02 305364                    /nix/store/qs15x3pwsdbhlbv2xvzh78mm5282z65y-gvfs-1.30.1/lib/gio/modules/libgvfsdbus.so
7fb53b168000-7fb53b169000 rw-p 00032000 103:02 305364                    /nix/store/qs15x3pwsdbhlbv2xvzh78mm5282z65y-gvfs-1.30.1/lib/gio/modules/libgvfsdbus.so
7fb53b169000-7fb53b16b000 r-xp 00000000 103:02 134594                    /nix/store/amjgskg17wv125v9kahqdfxh8sx6mxgp-glibc-2.24/lib/libutil-2.24.so
7fb53b16b000-7fb53b36a000 ---p 00002000 103:02 134594                    /nix/store/amjgskg17wv125v9kahqdfxh8sx6mxgp-glibc-2.24/lib/libutil-2.24.so
7fb53b36a000-7fb53b36b000 r--p 00001000 103:02 134594                    /nix/store/amjgskg17wv125v9kahqdfxh8sx6mxgp-glibc-2.24/lib/libutil-2.24.so
7fb53b36b000-7fb53b36c000 rw-p 00002000 103:02 134594                    /nix/store/amjgskg17wv125v9kahqdfxh8sx6mxgp-glibc-2.24/lib/libutil-2.24.so
7fb53b36c000-7fb53b3ac000 r-xp 00000000 103:02 273130                    /nix/store/55q2wr1hvn219ffm0k41zv9g0d42j212-util-linux-2.29/lib/libblkid.so.1.1.0
7fb53b3ac000-7fb53b5ac000 ---p 00040000 103:02 273130                    /nix/store/55q2wr1hvn219ffm0k41zv9g0d42j212-util-linux-2.29/lib/libblkid.so.1.1.0
7fb53b5ac000-7fb53b5b0000 r--p 00040000 103:02 273130                    /nix/store/55q2wr1hvn219ffm0k41zv9g0d42j212-util-linux-2.29/lib/libblkid.so.1.1.0
7fb53b5b0000-7fb53b5b1000 rw-p 00044000 103:02 273130                    /nix/store/55q2wr1hvn219ffm0k41zv9g0d42j212-util-linux-2.29/lib/libblkid.so.1.1.0
7fb53b5b1000-7fb53b5b2000 rw-p 00000000 00:00 0 
7fb53b5b2000-7fb53b5fb000 r-xp 00000000 103:02 273143                    /nix/store/55q2wr1hvn219ffm0k41zv9g0d42j212-util-linux-2.29/lib/libmount.so.1.1.0
7fb53b5fb000-7fb53b7fb000 ---p 00049000 103:02 273143                    /nix/store/55q2wr1hvn219ffm0k41zv9g0d42j212-util-linux-2.29/lib/libmount.so.1.1.0
7fb53b7fb000-7fb53b7fd000 r--p 00049000 103:02 273143                    /nix/store/55q2wr1hvn219ffm0k41zv9g0d42j212-util-linux-2.29/lib/libmount.so.1.1.0
7fb53b7fd000-7fb53b7fe000 rw-p 0004b000 103:02 273143                    /nix/store/55q2wr1hvn219ffm0k41zv9g0d42j212-util-linux-2.29/lib/libmount.so.1.1.0
7fb53b7fe000-7fb53b7ff000 rw-p 00000000 00:00 0 
7fb53b7ff000-7fb53b800000 ---p 00000000 00:00 0 
7fb53b800000-7fb53c000000 rw-p 00000000 00:00 0 
7fb53c000000-7fb53c021000 rw-p 00000000 00:00 0 
7fb53c021000-7fb540000000 ---p 00000000 00:00 0 
7fb540180000-7fb5401b7000 r-xp 00000000 103:02 305417                    /nix/store/qs15x3pwsdbhlbv2xvzh78mm5282z65y-gvfs-1.30.1/lib/gvfs/libgvfscommon.so
7fb5401b7000-7fb5403b6000 ---p 00037000 103:02 305417                    /nix/store/qs15x3pwsdbhlbv2xvzh78mm5282z65y-gvfs-1.30.1/lib/gvfs/libgvfscommon.so
7fb5403b6000-7fb5403bc000 r--p 00036000 103:02 305417                    /nix/store/qs15x3pwsdbhlbv2xvzh78mm5282z65y-gvfs-1.30.1/lib/gvfs/libgvfscommon.so
7fb5403bc000-7fb5403bd000 rw-p 0003c000 103:02 305417                    /nix/store/qs15x3pwsdbhlbv2xvzh78mm5282z65y-gvfs-1.30.1/lib/gvfs/libgvfscommon.so
7fb5403bd000-7fb5403d6000 r-xp 00000000 103:02 305339                    /nix/store/qs15x3pwsdbhlbv2xvzh78mm5282z65y-gvfs-1.30.1/lib/gio/modules/libgioremote-volume-monitor.so
7fb5403d6000-7fb5405d6000 ---p 00019000 103:02 305339                    /nix/store/qs15x3pwsdbhlbv2xvzh78mm5282z65y-gvfs-1.30.1/lib/gio/modules/libgioremote-volume-monitor.so
7fb5405d6000-7fb5405d9000 r--p 00019000 103:02 305339                    /nix/store/qs15x3pwsdbhlbv2xvzh78mm5282z65y-gvfs-1.30.1/lib/gio/modules/libgioremote-volume-monitor.so
7fb5405d9000-7fb5405da000 rw-p 0001c000 103:02 305339                    /nix/store/qs15x3pwsdbhlbv2xvzh78mm5282z65y-gvfs-1.30.1/lib/gio/modules/libgioremote-volume-monitor.so
7fb5405da000-7fb5405e6000 r-xp 00000000 103:02 274764                    /nix/store/l2y7qc8bazdfcvjcbcbd1wnaq6als0l2-dconf-0.26.0/lib/gio/modules/libdconfsettings.so
7fb5405e6000-7fb5407e5000 ---p 0000c000 103:02 274764                    /nix/store/l2y7qc8bazdfcvjcbcbd1wnaq6als0l2-dconf-0.26.0/lib/gio/modules/libdconfsettings.so
7fb5407e5000-7fb5407e6000 r--p 0000b000 103:02 274764                    /nix/store/l2y7qc8bazdfcvjcbcbd1wnaq6als0l2-dconf-0.26.0/lib/gio/modules/libdconfsettings.so
7fb5407e6000-7fb5407e7000 rw-p 0000c000 103:02 274764                    /nix/store/l2y7qc8bazdfcvjcbcbd1wnaq6als0l2-dconf-0.26.0/lib/gio/modules/libdconfsettings.so
7fb5407e7000-7fb5407e8000 ---p 00000000 00:00 0 
7fb5407e8000-7fb540fe8000 rw-p 00000000 00:00 0 
7fb540fe8000-7fb547c00000 r--p 00000000 103:02 176274                    /nix/store/si4zxd65gn8xxg4p2vd5am20ljkbpz77-glibc-locales-2.24/lib/locale/locale-archive
7fb547c00000-7fb547e00000 rw-p 00000000 00:00 0 
7fb547e37000-7fb547e38000 rw-p 00000000 00:00 0 
7fb547e38000-7fb547f38000 rw-s 00000000 00:01 2031625                    /SYSV00000000 (deleted)
7fb547f38000-7fb547fb8000 rw-s 00000000 00:01 1998848                    /SYSV00000000 (deleted)
7fb547fb8000-7fb547fd2000 r--p 00000000 103:02 197079                    /nix/store/6x3bypmdrsif7s9ifpssk3skdllmppjb-adwaita-icon-theme-3.22.0/share/icons/Adwaita/icon-theme.cache
7fb547fd2000-7fb547fd3000 ---p 00000000 00:00 0 
7fb547fd3000-7fb5487d3000 rw-p 00000000 00:00 0 
7fb5487d3000-7fb54884e000 r-xp 00000000 103:02 545136                    /nix/store/xsa9b0k04bwkrmbjxzwrk2pf1npdr8r7-orc-0.4.26/lib/liborc-0.4.so.0.25.0
7fb54884e000-7fb548a4d000 ---p 0007b000 103:02 545136                    /nix/store/xsa9b0k04bwkrmbjxzwrk2pf1npdr8r7-orc-0.4.26/lib/liborc-0.4.so.0.25.0
7fb548a4d000-7fb548a4f000 r--p 0007a000 103:02 545136                    /nix/store/xsa9b0k04bwkrmbjxzwrk2pf1npdr8r7-orc-0.4.26/lib/liborc-0.4.so.0.25.0
7fb548a4f000-7fb548a53000 rw-p 0007c000 103:02 545136                    /nix/store/xsa9b0k04bwkrmbjxzwrk2pf1npdr8r7-orc-0.4.26/lib/liborc-0.4.so.0.25.0
7fb548a53000-7fb54a2cf000 r--p 00000000 103:02 524013                    /nix/store/w4ig4zgk1vjmp93grpj2075kkn56wbjs-icu4c-57.1/lib/libicudata.so.57.1
7fb54a2cf000-7fb54a4ce000 ---p 0187c000 103:02 524013                    /nix/store/w4ig4zgk1vjmp93grpj2075kkn56wbjs-icu4c-57.1/lib/libicudata.so.57.1
7fb54a4ce000-7fb54a4cf000 r--p 0187b000 103:02 524013                    /nix/store/w4ig4zgk1vjmp93grpj2075kkn56wbjs-icu4c-57.1/lib/libicudata.so.57.1
7fb54a4cf000-7fb54a4df000 r-xp 00000000 103:02 3953                      /nix/store/kdnn56rq3fs7h1lsl8l6afbmw32sz9sf-lz4-131/lib/liblz4.so.1.7.1
7fb54a4df000-7fb54a6df000 ---p 00010000 103:02 3953                      /nix/store/kdnn56rq3fs7h1lsl8l6afbmw32sz9sf-lz4-131/lib/liblz4.so.1.7.1
7fb54a6df000-7fb54a6e0000 r--p 00010000 103:02 3953                      /nix/store/kdnn56rq3fs7h1lsl8l6afbmw32sz9sf-lz4-131/lib/liblz4.so.1.7.1
7fb54a6e0000-7fb54a6e1000 rw-p 00011000 103:02 3953                      /nix/store/kdnn56rq3fs7h1lsl8l6afbmw32sz9sf-lz4-131/lib/liblz4.so.1.7.1
7fb54a6e1000-7fb54a705000 r-xp 00000000 103:02 137                       /nix/store/8rlyzn7cyq23a0gbg824nhddgb6m4207-xz-5.2.2/lib/liblzma.so.5.2.2
7fb54a705000-7fb54a905000 ---p 00024000 103:02 137                       /nix/store/8rlyzn7cyq23a0gbg824nhddgb6m4207-xz-5.2.2/lib/liblzma.so.5.2.2
7fb54a905000-7fb54a906000 r--p 00024000 103:02 137                       /nix/store/8rlyzn7cyq23a0gbg824nhddgb6m4207-xz-5.2.2/lib/liblzma.so.5.2.2
7fb54a906000-7fb54a907000 rw-p 00025000 103:02 137                       /nix/store/8rlyzn7cyq23a0gbg824nhddgb6m4207-xz-5.2.2/lib/liblzma.so.5.2.2
7fb54a907000-7fb54a90b000 r-xp 00000000 103:02 26459                     /nix/store/ksfqrdpc49gx4zpvmp0hrlblvnqq97y7-libcap-2.25-lib/lib/libcap.so.2.25
7fb54a90b000-7fb54ab0a000 ---p 00004000 103:02 26459                     /nix/store/ksfqrdpc49gx4zpvmp0hrlblvnqq97y7-libcap-2.25-lib/lib/libcap.so.2.25
7fb54ab0a000-7fb54ab0b000 r--p 00003000 103:02 26459                     /nix/store/ksfqrdpc49gx4zpvmp0hrlblvnqq97y7-libcap-2.25-lib/lib/libcap.so.2.25
7fb54ab0b000-7fb54ab0c000 rw-p 00004000 103:02 26459                     /nix/store/ksfqrdpc49gx4zpvmp0hrlblvnqq97y7-libcap-2.25-lib/lib/libcap.so.2.25
7fb54ab0c000-7fb54ab27000 r-xp 00000000 103:02 524980                    /nix/store/309vwypw68p5p2r2ayqljzl13ykkgsb4-libdbusmenu-gtk3-12.10.2/lib/libdbusmenu-glib.so.4.0.12
7fb54ab27000-7fb54ad26000 ---p 0001b000 103:02 524980                    /nix/store/309vwypw68p5p2r2ayqljzl13ykkgsb4-libdbusmenu-gtk3-12.10.2/lib/libdbusmenu-glib.so.4.0.12
7fb54ad26000-7fb54ad27000 r--p 0001a000 103:02 524980                    /nix/store/309vwypw68p5p2r2ayqljzl13ykkgsb4-libdbusmenu-gtk3-12.10.2/lib/libdbusmenu-glib.so.4.0.12
7fb54ad27000-7fb54ad28000 rw-p 0001b000 103:02 524980                    /nix/store/309vwypw68p5p2r2ayqljzl13ykkgsb4-libdbusmenu-gtk3-12.10.2/lib/libdbusmenu-glib.so.4.0.12
7fb54ad28000-7fb54ad3b000 r-xp 00000000 103:02 524984                    /nix/store/309vwypw68p5p2r2ayqljzl13ykkgsb4-libdbusmenu-gtk3-12.10.2/lib/libdbusmenu-gtk3.so.4.0.12
7fb54ad3b000-7fb54af3a000 ---p 00013000 103:02 524984                    /nix/store/309vwypw68p5p2r2ayqljzl13ykkgsb4-libdbusmenu-gtk3-12.10.2/lib/libdbusmenu-gtk3.so.4.0.12
7fb54af3a000-7fb54af3b000 r--p 00012000 103:02 524984                    /nix/store/309vwypw68p5p2r2ayqljzl13ykkgsb4-libdbusmenu-gtk3-12.10.2/lib/libdbusmenu-gtk3.so.4.0.12
7fb54af3b000-7fb54af3c000 rw-p 00013000 103:02 524984                    /nix/store/309vwypw68p5p2r2ayqljzl13ykkgsb4-libdbusmenu-gtk3-12.10.2/lib/libdbusmenu-gtk3.so.4.0.12
7fb54af3c000-7fb54af49000 r-xp 00000000 103:02 538395                    /nix/store/v1c96ap2pwdkqkx88fwrsh2jpc2xjcg9-libindicator-gtk3-12.10.1/lib/libindicator3.so.7.0.0
7fb54af49000-7fb54b148000 ---p 0000d000 103:02 538395                    /nix/store/v1c96ap2pwdkqkx88fwrsh2jpc2xjcg9-libindicator-gtk3-12.10.1/lib/libindicator3.so.7.0.0
7fb54b148000-7fb54b149000 r--p 0000c000 103:02 538395                    /nix/store/v1c96ap2pwdkqkx88fwrsh2jpc2xjcg9-libindicator-gtk3-12.10.1/lib/libindicator3.so.7.0.0
7fb54b149000-7fb54b14a000 rw-p 0000d000 103:02 538395                    /nix/store/v1c96ap2pwdkqkx88fwrsh2jpc2xjcg9-libindicator-gtk3-12.10.1/lib/libindicator3.so.7.0.0
7fb54b14a000-7fb54b15d000 r-xp 00000000 103:02 26531                     /nix/store/dlb3lwikvz0chp31bgsbksg1g36w3gx7-libgpg-error-1.24/lib/libgpg-error.so.0.19.1
7fb54b15d000-7fb54b35c000 ---p 00013000 103:02 26531                     /nix/store/dlb3lwikvz0chp31bgsbksg1g36w3gx7-libgpg-error-1.24/lib/libgpg-error.so.0.19.1
7fb54b35c000-7fb54b35d000 r--p 00012000 103:02 26531                     /nix/store/dlb3lwikvz0chp31bgsbksg1g36w3gx7-libgpg-error-1.24/lib/libgpg-error.so.0.19.1
7fb54b35d000-7fb54b35e000 rw-p 00013000 103:02 26531                     /nix/store/dlb3lwikvz0chp31bgsbksg1g36w3gx7-libgpg-error-1.24/lib/libgpg-error.so.0.19.1
7fb54b35e000-7fb54b570000 r-xp 00000000 103:02 3881                      /nix/store/rxahqlnfsl01gzx4k3b67l78hi4n6wdi-openssl-1.0.2k/lib/libcrypto.so.1.0.0
7fb54b570000-7fb54b76f000 ---p 00212000 103:02 3881                      /nix/store/rxahqlnfsl01gzx4k3b67l78hi4n6wdi-openssl-1.0.2k/lib/libcrypto.so.1.0.0
7fb54b76f000-7fb54b78b000 r--p 00211000 103:02 3881                      /nix/store/rxahqlnfsl01gzx4k3b67l78hi4n6wdi-openssl-1.0.2k/lib/libcrypto.so.1.0.0
7fb54b78b000-7fb54b796000 rw-p 0022d000 103:02 3881                      /nix/store/rxahqlnfsl01gzx4k3b67l78hi4n6wdi-openssl-1.0.2k/lib/libcrypto.so.1.0.0
7fb54b796000-7fb54b79a000 rw-p 00000000 00:00 0 
7fb54b79a000-7fb54b79e000 r-xp 00000000 103:02 55915                     /nix/store/r09jynkcjj4dvq6f7fvkqqw5vbspgxgk-util-linux-2.28.1/lib/libuuid.so.1.3.0
7fb54b79e000-7fb54b99d000 ---p 00004000 103:02 55915                     /nix/store/r09jynkcjj4dvq6f7fvkqqw5vbspgxgk-util-linux-2.28.1/lib/libuuid.so.1.3.0
7fb54b99d000-7fb54b99e000 r--p 00003000 103:02 55915                     /nix/store/r09jynkcjj4dvq6f7fvkqqw5vbspgxgk-util-linux-2.28.1/lib/libuuid.so.1.3.0
7fb54b99e000-7fb54b99f000 rw-p 00004000 103:02 55915                     /nix/store/r09jynkcjj4dvq6f7fvkqqw5vbspgxgk-util-linux-2.28.1/lib/libuuid.so.1.3.0
7fb54b99f000-7fb54b9b5000 r-xp 00000000 103:02 2953                      /nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib/libgcc_s.so.1
7fb54b9b5000-7fb54bbb4000 ---p 00016000 103:02 2953                      /nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib/libgcc_s.so.1
7fb54bbb4000-7fb54bbb5000 rw-p 00015000 103:02 2953                      /nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib/libgcc_s.so.1
7fb54bbb5000-7fb54bd1e000 r-xp 00000000 103:02 372                       /nix/store/gs36amglhgii6i9nb7wrlps2lnvcq4f6-gcc-5.4.0-lib/lib/libstdc++.so.6.0.21
7fb54bd1e000-7fb54bf1d000 ---p 00169000 103:02 372                       /nix/store/gs36amglhgii6i9nb7wrlps2lnvcq4f6-gcc-5.4.0-lib/lib/libstdc++.so.6.0.21
7fb54bf1d000-7fb54bf29000 r--p 00168000 103:02 372                       /nix/store/gs36amglhgii6i9nb7wrlps2lnvcq4f6-gcc-5.4.0-lib/lib/libstdc++.so.6.0.21
7fb54bf29000-7fb54bf2a000 rw-p 00174000 103:02 372                       /nix/store/gs36amglhgii6i9nb7wrlps2lnvcq4f6-gcc-5.4.0-lib/lib/libstdc++.so.6.0.21
7fb54bf2a000-7fb54bf2d000 rw-p 00000000 00:00 0 
7fb54bf2d000-7fb54bf90000 r-xp 00000000 103:02 56294                     /nix/store/cdf8x69p4av4g3jbxcwddgd4s50crdab-libXt-1.1.5/lib/libXt.so.6.0.0
7fb54bf90000-7fb54c190000 ---p 00063000 103:02 56294                     /nix/store/cdf8x69p4av4g3jbxcwddgd4s50crdab-libXt-1.1.5/lib/libXt.so.6.0.0
7fb54c190000-7fb54c191000 r--p 00063000 103:02 56294                     /nix/store/cdf8x69p4av4g3jbxcwddgd4s50crdab-libXt-1.1.5/lib/libXt.so.6.0.0
7fb54c191000-7fb54c196000 rw-p 00064000 103:02 56294                     /nix/store/cdf8x69p4av4g3jbxcwddgd4s50crdab-libXt-1.1.5/lib/libXt.so.6.0.0
7fb54c196000-7fb54c197000 rw-p 00000000 00:00 0 
7fb54c197000-7fb54c26a000 r-xp 00000000 103:02 3900                      /nix/store/y8fwydq5y1y866cz6p8j1044ys0rpxxi-sqlite-3.14.2/lib/libsqlite3.so.0.8.6
7fb54c26a000-7fb54c46a000 ---p 000d3000 103:02 3900                      /nix/store/y8fwydq5y1y866cz6p8j1044ys0rpxxi-sqlite-3.14.2/lib/libsqlite3.so.0.8.6
7fb54c46a000-7fb54c46d000 r--p 000d3000 103:02 3900                      /nix/store/y8fwydq5y1y866cz6p8j1044ys0rpxxi-sqlite-3.14.2/lib/libsqlite3.so.0.8.6
7fb54c46d000-7fb54c46f000 rw-p 000d6000 103:02 3900                      /nix/store/y8fwydq5y1y866cz6p8j1044ys0rpxxi-sqlite-3.14.2/lib/libsqlite3.so.0.8.6
7fb54c46f000-7fb54c470000 rw-p 00000000 00:00 0 
7fb54c470000-7fb54c4a9000 r-xp 00000000 103:02 28661                     /nix/store/7l47ji2czlh0ncrr8b9qzh14yylw850b-libxslt-1.1.29/lib/libxslt.so.1.1.29
7fb54c4a9000-7fb54c6a8000 ---p 00039000 103:02 28661                     /nix/store/7l47ji2czlh0ncrr8b9qzh14yylw850b-libxslt-1.1.29/lib/libxslt.so.1.1.29
7fb54c6a8000-7fb54c6aa000 r--p 00038000 103:02 28661                     /nix/store/7l47ji2czlh0ncrr8b9qzh14yylw850b-libxslt-1.1.29/lib/libxslt.so.1.1.29
7fb54c6aa000-7fb54c6ab000 rw-p 0003a000 103:02 28661                     /nix/store/7l47ji2czlh0ncrr8b9qzh14yylw850b-libxslt-1.1.29/lib/libxslt.so.1.1.29Aborted
```
### Steps to reproduce

1. Open remmina in GNOME
2. Click + button on the left

## Technical details
```
ryantm@laptop2 ~ (master)$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09.1694.019dcc3"
ryantm@laptop2 ~ (master)$ nixos-version
17.03pre101636.183eeb3 (Gorilla)
ryantm@laptop2 ~ (master)$ nix-env --version
nix-env (Nix) 1.11.6
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23086
