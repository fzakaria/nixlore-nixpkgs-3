From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon keyboard input (mostly) ignored
Date: Fri, 12 Jul 2019 08:00:31 +0000
Message-ID: <64641.c510790594@nixpkgs.nixlore.dev>
In-Reply-To: <64641@nixpkgs.nixlore.dev>
References: <64641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64641#issuecomment-510790594
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(gdb) bt
#0  0x00007fce4bf3f423 in g_log_structured_array ()
   from /nix/store/n5kbifi190fcigz9zmk8yxbbr80kjfd9-glib-2.58.2/lib/libglib-2.0.so.0
#1  0x00007fce4bf3f8c9 in g_log_default_handler ()
   from /nix/store/n5kbifi190fcigz9zmk8yxbbr80kjfd9-glib-2.58.2/lib/libglib-2.0.so.0
#2  0x00007fce4bf3fbac in g_logv ()
   from /nix/store/n5kbifi190fcigz9zmk8yxbbr80kjfd9-glib-2.58.2/lib/libglib-2.0.so.0
#3  0x00007fce4bf3fd8f in g_log ()
   from /nix/store/n5kbifi190fcigz9zmk8yxbbr80kjfd9-glib-2.58.2/lib/libglib-2.0.so.0
#4  0x00007fce4c1639e9 in g_settings_schema_key_init ()
   from /nix/store/n5kbifi190fcigz9zmk8yxbbr80kjfd9-glib-2.58.2/lib/libgio-2.0.so.0
#5  0x00007fce4c16808d in g_settings_get_value ()
   from /nix/store/n5kbifi190fcigz9zmk8yxbbr80kjfd9-glib-2.58.2/lib/libgio-2.0.so.0
#6  0x00007fce4c16945b in g_settings_get_strv ()
   from /nix/store/n5kbifi190fcigz9zmk8yxbbr80kjfd9-glib-2.58.2/lib/libgio-2.0.so.0
#7  0x00007fce4b2d8894 in meta_input_settings_find_monitor ()
   from /nix/store/cxmrv9gch2vdndakr30m2mzbzn17hcfx-mutter-3.28.4/lib/libmutter-2.so.0
#8  0x00007fce4b2dafaf in update_device_display ()
   from /nix/store/cxmrv9gch2vdndakr30m2mzbzn17hcfx-mutter-3.28.4/lib/libmutter-2.so.0
#9  0x00007fce4b2db625 in check_add_mappable_device ()
   from /nix/store/cxmrv9gch2vdndakr30m2mzbzn17hcfx-mutter-3.28.4/lib/libmutter-2.so.0
#10 0x00007fce4b2db83a in meta_input_settings_constructed ()
   from /nix/store/cxmrv9gch2vdndakr30m2mzbzn17hcfx-mutter-3.28.4/lib/libmutter-2.so.0
#11 0x00007fce4c033fd3 in g_object_new_internal ()
   from /nix/store/n5kbifi190fcigz9zmk8yxbbr80kjfd9-glib-2.58.2/lib/libgobject-2.0.so.0
#12 0x00007fce4c0362c5 in g_object_new_with_properties ()
   from /nix/store/n5kbifi190fcigz9zmk8yxbbr80kjfd9-glib-2.58.2/lib/libgobject-2.0.so.0
#13 0x00007fce4c036cd1 in g_object_new ()
   from /nix/store/n5kbifi190fcigz9zmk8yxbbr80kjfd9-glib-2.58.2/lib/libgobject-2.0.so.0
#14 0x00007fce4b2d2070 in meta_backend_real_post_init ()
   from /nix/store/cxmrv9gch2vdndakr30m2mzbzn17hcfx-mutter-3.28.4/lib/libmutter-2.so.0
#15 0x00007fce4b2ed563 in meta_backend_x11_post_init ()
   from /nix/store/cxmrv9gch2vdndakr30m2mzbzn17hcfx-mutter-3.28.4/lib/libmutter-2.so.0
#16 0x00007fce4b2ef169 in meta_backend_x11_cm_post_init ()
   from /nix/store/cxmrv9gch2vdndakr30m2mzbzn17hcfx-mutter-3.28.4/lib/libmutter-2.so.0
#17 0x00007fce4b2d243b in meta_clutter_init ()
   from /nix/store/cxmrv9gch2vdndakr30m2mzbzn17hcfx-mutter-3.28.4/lib/libmutter-2.so.0
#18 0x00007fce4b31afb4 in meta_init ()
   from /nix/store/cxmrv9gch2vdndakr30m2mzbzn17hcfx-mutter-3.28.4/lib/libmutter-2.so.0
#19 0x0000000000424b6c in gala_main (args=<optimized out>, args_length1=<optimized out>)
    at /build/source/src/Main.vala:51
#20 0x0000000000424c22 in main (argc=<optimized out>, argv=<optimized out>)
    at /build/source/src/Main.vala:30
```
