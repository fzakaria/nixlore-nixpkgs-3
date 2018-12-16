From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geany: 1.33 -> 1.34
Date: Sun, 16 Dec 2018 17:49:39 +0000
Message-ID: <52356.c447662353@nixpkgs.nixlore.dev>
In-Reply-To: <52356@nixpkgs.nixlore.dev>
References: <52356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52356#issuecomment-447662353
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce:
- launch geany without arguments or specify any file (`--version` and `--help` do not crash)
```
[nix-shell:~/.cache/nix-review/pr-52356]$ gdb geany
GNU gdb (GDB) 8.2
Copyright (C) 2018 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<http://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from geany...(no debugging symbols found)...done.
(gdb) r
Starting program: /nix/store/b8yavszkpfha093qdal0xsfzm2pjibw5-geany-1.34/bin/geany 
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/1mnsmslnx5anjfksac6417xfzzglrwhr-glibc-2.27/lib/libthread_db.so.1".
warning: File "/nix/store/28m3s3kckvk6zpc9kq3az36x3c130ddc-gcc-7.3.0-lib/lib/libstdc++.so.6.0.24-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load".
To enable execution of this file add
	add-auto-load-safe-path /nix/store/28m3s3kckvk6zpc9kq3az36x3c130ddc-gcc-7.3.0-lib/lib/libstdc++.so.6.0.24-gdb.py
line to your configuration file "/home/rasen/.gdbinit".
To completely disable this security protection add
	set auto-load safe-path /
line to your configuration file "/home/rasen/.gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
	info "(gdb)Auto-loading safe path"
[New Thread 0x7fffef338700 (LWP 16733)]
[Detaching after fork from child process 16734]
[Detaching after fork from child process 16735]

Thread 1 "geany" received signal SIGSEGV, Segmentation fault.
0x00007ffff4b129fd in __memmove_avx_unaligned_erms () from /nix/store/1mnsmslnx5anjfksac6417xfzzglrwhr-glibc-2.27/lib/libc.so.6
(gdb) bt
#0  0x00007ffff4b129fd in __memmove_avx_unaligned_erms () from /nix/store/1mnsmslnx5anjfksac6417xfzzglrwhr-glibc-2.27/lib/libc.so.6
#1  0x00007ffff1a4e225 in png_combine_row () from /nix/store/f3l96d1br38kdlif8b5031wc6lal3n38-libpng-apng-1.6.35/lib/libpng16.so.16
#2  0x00007ffff1a3e22b in png_push_process_row () from /nix/store/f3l96d1br38kdlif8b5031wc6lal3n38-libpng-apng-1.6.35/lib/libpng16.so.16
#3  0x00007ffff1a3e6dc in png_process_IDAT_data () from /nix/store/f3l96d1br38kdlif8b5031wc6lal3n38-libpng-apng-1.6.35/lib/libpng16.so.16
#4  0x00007ffff1a3e8e5 in png_push_read_IDAT () from /nix/store/f3l96d1br38kdlif8b5031wc6lal3n38-libpng-apng-1.6.35/lib/libpng16.so.16
#5  0x00007ffff1a3eb8b in png_process_data () from /nix/store/f3l96d1br38kdlif8b5031wc6lal3n38-libpng-apng-1.6.35/lib/libpng16.so.16
#6  0x00007fffee1cb3d2 in gdk_pixbuf.png_image_load_increment () from /nix/store/cp0w3abqg4f57xw04z0k53g3q3p57b3r-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so
#7  0x00007ffff666867b in gdk_pixbuf_loader_load_module () from /nix/store/s5r2l2b2g4rzdfm679jbw9svjqfjhsz6-gdk-pixbuf-2.38.0/lib/libgdk_pixbuf-2.0.so.0
#8  0x00007ffff6669005 in gdk_pixbuf_loader_close () from /nix/store/s5r2l2b2g4rzdfm679jbw9svjqfjhsz6-gdk-pixbuf-2.38.0/lib/libgdk_pixbuf-2.0.so.0
#9  0x00007ffff666484b in load_from_stream () from /nix/store/s5r2l2b2g4rzdfm679jbw9svjqfjhsz6-gdk-pixbuf-2.38.0/lib/libgdk_pixbuf-2.0.so.0
#10 0x00007ffff666606c in gdk_pixbuf_new_from_stream () from /nix/store/s5r2l2b2g4rzdfm679jbw9svjqfjhsz6-gdk-pixbuf-2.38.0/lib/libgdk_pixbuf-2.0.so.0
#11 0x00007ffff73b5ac0 in icon_info_ensure_scale_and_pixbuf () from /nix/store/9j9rbdkig54i84xijxkrnkvjlqnnjzch-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#12 0x00007ffff73b8bfa in gtk_icon_info_load_icon () from /nix/store/9j9rbdkig54i84xijxkrnkvjlqnnjzch-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#13 0x00007ffff73b8d86 in gtk_icon_theme_load_icon () from /nix/store/9j9rbdkig54i84xijxkrnkvjlqnnjzch-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#14 0x00007ffff73b44af in gtk_icon_set_render_icon () from /nix/store/9j9rbdkig54i84xijxkrnkvjlqnnjzch-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#15 0x00007ffff7503b40 in gtk_widget_render_icon () from /nix/store/9j9rbdkig54i84xijxkrnkvjlqnnjzch-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#16 0x00007ffff7373978 in gtk_entry_ensure_pixbuf () from /nix/store/9j9rbdkig54i84xijxkrnkvjlqnnjzch-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#17 0x00007ffff737a5d3 in gtk_entry_set_icon_from_stock () from /nix/store/9j9rbdkig54i84xijxkrnkvjlqnnjzch-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#18 0x00007ffff56f1a6e in g_object_set_valist () from /nix/store/74jjpddizvlay59v5dswxnplb0fgj6xl-glib-2.58.1/lib/libgobject-2.0.so.0
#19 0x00007ffff56f284c in g_object_set () from /nix/store/74jjpddizvlay59v5dswxnplb0fgj6xl-glib-2.58.1/lib/libgobject-2.0.so.0
#20 0x00007ffff799f399 in ui_entry_add_clear_icon () from /nix/store/b8yavszkpfha093qdal0xsfzm2pjibw5-geany-1.34/lib/libgeany.so.0
#21 0x00007ffff795f403 in geany_entry_action_create_tool_item () from /nix/store/b8yavszkpfha093qdal0xsfzm2pjibw5-geany-1.34/lib/libgeany.so.0
#22 0x00007ffff73291e9 in gtk_action_create_tool_item () from /nix/store/9j9rbdkig54i84xijxkrnkvjlqnnjzch-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#23 0x00007ffff74f45d1 in update_node () from /nix/store/9j9rbdkig54i84xijxkrnkvjlqnnjzch-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#24 0x00007ffff74f36af in update_node () from /nix/store/9j9rbdkig54i84xijxkrnkvjlqnnjzch-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#25 0x00007ffff74f36af in update_node () from /nix/store/9j9rbdkig54i84xijxkrnkvjlqnnjzch-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#26 0x00007ffff74f70df in gtk_ui_manager_ensure_update () from /nix/store/9j9rbdkig54i84xijxkrnkvjlqnnjzch-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#27 0x00007ffff74f7141 in gtk_ui_manager_real_get_widget () from /nix/store/9j9rbdkig54i84xijxkrnkvjlqnnjzch-gtk+-2.24.32/lib/libgtk-x11-2.0.so.0
#28 0x00007ffff79962b4 in toolbar_reload () from /nix/store/b8yavszkpfha093qdal0xsfzm2pjibw5-geany-1.34/lib/libgeany.so.0
#29 0x00007ffff7996911 in toolbar_init () from /nix/store/b8yavszkpfha093qdal0xsfzm2pjibw5-geany-1.34/lib/libgeany.so.0
#30 0x00007ffff79705e0 in main_lib () from /nix/store/b8yavszkpfha093qdal0xsfzm2pjibw5-geany-1.34/lib/libgeany.so.0
#31 0x00007ffff49e2b8e in __libc_start_main () from /nix/store/1mnsmslnx5anjfksac6417xfzzglrwhr-glibc-2.27/lib/libc.so.6
#32 0x000000000040099a in _start ()
(gdb) 
```
