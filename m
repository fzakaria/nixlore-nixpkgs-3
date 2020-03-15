From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: With ibus enabled, some programs take 25 seconds to start, waiting on dbus
Date: Sun, 15 Mar 2020 16:16:14 +0000
Message-ID: <75120.c599230974@nixpkgs.nixlore.dev>
In-Reply-To: <75120@nixpkgs.nixlore.dev>
References: <75120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75120#issuecomment-599230974
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`GTK_IM_MODULE= claws-mail` is instant, whereas `GTK_IM_MODULE=ibus claws-mail` takes 25+ seconds.

Interestingly, the stacktrace of claws when waiting involves gvfs and not only ibus:
```
#0  0x00007f952b2d4b39 in poll () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libc.so.6
#1  0x00007f952bb6af3e in g_main_context_iterate.isra () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#2  0x00007f952bb6b2a3 in g_main_loop_run () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#3  0x00007f952c3d7995 in g_dbus_connection_send_message_with_reply_sync () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgio-2.0.so.0
#4  0x00007f952c3d7d8f in g_dbus_connection_call_sync_internal () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgio-2.0.so.0
#5  0x00007f952c3d9cd3 in g_dbus_connection_call_sync () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgio-2.0.so.0
#6  0x00007f952c3d9f42 in initable_init () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgio-2.0.so.0
#7  0x00007f952c3da65c in g_bus_get_sync () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgio-2.0.so.0
#8  0x00007f9529346d8b in g_daemon_vfs_init () from /nix/store/qywfx0nlhgh4fra66qj69zh26624687r-gvfs-1.42.2/lib/gio/modules/libgvfsdbus.so
#9  0x00007f952bc7878d in g_type_create_instance () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#10 0x00007f952bc5b545 in g_object_new_internal () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#11 0x00007f952bc5cc9d in g_object_new_with_properties () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#12 0x00007f952bc5d6c1 in g_object_new () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#13 0x00007f952c3525c4 in try_implementation () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgio-2.0.so.0
#14 0x00007f952c352abe in _g_io_module_get_default () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgio-2.0.so.0
#15 0x00007f952c33dc2e in g_file_new_for_path () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgio-2.0.so.0
#16 0x00007f9529bf22ad in ibus_bus_constructor () from /nix/store/s897wz9lryz1rhmafdj8vv7z34b1bm7i-ibus-1.5.21/lib/libibus-1.0.so.5
#17 0x00007f952bc5b382 in g_object_new_internal () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#18 0x00007f952bc5d114 in g_object_new_valist () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#19 0x00007f952bc5d699 in g_object_new () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#20 0x00007f9529befde4 in ibus_bus_new_async_client () from /nix/store/s897wz9lryz1rhmafdj8vv7z34b1bm7i-ibus-1.5.21/lib/libibus-1.0.so.5
#21 0x00007f9529c56032 in ibus_im_context_class_init () from /nix/store/km9zb8d19k0bb0hp4gj9jqnx1yzd0km5-ibus-with-plugins-1.5.21/lib/gtk-2.0/2.10.0/immodules/im-ibus.so
#22 0x00007f952bc768b1 in g_type_class_ref () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#23 0x00007f952bc5ccc0 in g_object_new_with_properties () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#24 0x00007f952bc5d6c1 in g_object_new () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#25 0x00007f9529c56c42 in ibus_im_context_new () from /nix/store/km9zb8d19k0bb0hp4gj9jqnx1yzd0km5-ibus-with-plugins-1.5.21/lib/gtk-2.0/2.10.0/immodules/im-ibus.so
#26 0x00007f952c81b85b in _gtk_im_module_create () from /nix/store/a7kimnd1l9lf4cs28kijda7cnig7y9gq-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#27 0x00007f952c81c236 in gtk_im_multicontext_get_slave () from /nix/store/a7kimnd1l9lf4cs28kijda7cnig7y9gq-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#28 0x00007f952c81c2c1 in gtk_im_multicontext_set_cursor_location () from /nix/store/a7kimnd1l9lf4cs28kijda7cnig7y9gq-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#29 0x00007f952c8eae8e in gtk_text_view_update_im_spot_location.part () from /nix/store/a7kimnd1l9lf4cs28kijda7cnig7y9gq-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#30 0x00007f952c8eb76a in gtk_text_view_value_changed () from /nix/store/a7kimnd1l9lf4cs28kijda7cnig7y9gq-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#31 0x00007f952bc55d72 in g_closure_invoke () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#32 0x00007f952bc682ce in signal_emit_unlocked_R () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#33 0x00007f952bc71a7e in g_signal_emit_valist () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#34 0x00007f952bc720bf in g_signal_emit () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#35 0x00007f952c94ae17 in gtk_widget_set_scroll_adjustments () from /nix/store/a7kimnd1l9lf4cs28kijda7cnig7y9gq-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#36 0x00007f952c8937c7 in gtk_scrolled_window_add () from /nix/store/a7kimnd1l9lf4cs28kijda7cnig7y9gq-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#37 0x00007f952bc55d72 in g_closure_invoke () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#38 0x00007f952bc68ca2 in signal_emit_unlocked_R () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#39 0x00007f952bc71a7e in g_signal_emit_valist () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#40 0x00007f952bc720bf in g_signal_emit () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgobject-2.0.so.0
#41 0x00000000005a2095 in textview_create ()
#42 0x00000000004eb6b2 in messageview_create ()
#43 0x00000000004dd9cb in main_window_create ()
#44 0x000000000045290e in main ()
```

The problem also happens if I kill ibus-daemon manually.
