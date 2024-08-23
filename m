From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Fri, 23 Aug 2024 08:26:34 +0000
Message-ID: <67576.c2306570881@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2306570881
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto nixos-unstable and updated to latest GIMP commit. Also fixed the issue that prevented GIMP from running at build time (it requires typelibs to be installed due to our gobject-introspection patches).

It appears to work, though lua goat exercises crash at the moment:
```
double free or corruption (fasttop)
/nix/store/51mnmsq61f5z4yp9i8f5x0j2xglbx478-gimp-2.99.18-unstable-2024-08-22/lib/gimp/3.0/extensions/org.gimp.extension.goat-exercises/goat-exercise-lua.lua: fatal error: Aborted
/nix/store/51mnmsq61f5z4yp9i8f5x0j2xglbx478-gimp-2.99.18-unstable-2024-08-22/lib/gimp/3.0/extensions/org.gimp.extension.goat-exercises/goat-exercise-lua.lua (pid:392138): [E]xit, show [S]tack trace or [P]roceed: s
"/nix/store/51mnmsq61f5z4yp9i8f5x0j2xglbx478-gimp-2.99.18-unstable-2024-08-22/lib/gimp/3.0/extensions/org.gimp.extension.goat-exercises/goat-exercise-lua.lua": not in executable format: file format not recognized
warning: File "/nix/store/7lr9qdizm42pf6clysg7syrky0si8aab-glib-2.80.4/lib/libgobject-2.0.so.0.8000.4-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/jfilhsiqdgm4nks2z6labx3iq9qd077a-gcc-13.3.0-lib".
warning: File "/nix/store/7lr9qdizm42pf6clysg7syrky0si8aab-glib-2.80.4/lib/libglib-2.0.so.0.8000.4-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/jfilhsiqdgm4nks2z6labx3iq9qd077a-gcc-13.3.0-lib".

# Stack traces obtained from PID 392138 - Thread 392138 #

[New LWP 392143]
[New LWP 392142]
[New LWP 392140]
[New LWP 392139]
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libthread_db.so.1".
0x00007fb62cb353dc in read () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
To enable execution of this file add
	add-auto-load-safe-path /nix/store/7lr9qdizm42pf6clysg7syrky0si8aab-glib-2.80.4/lib/libgobject-2.0.so.0.8000.4-gdb.py
line to your configuration file "/home/jtojnar/.config/gdb/gdbinit".
To completely disable this security protection add
	set auto-load safe-path /
line to your configuration file "/home/jtojnar/.config/gdb/gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
	info "(gdb)Auto-loading safe path"
  Id   Target Id                                         Frame 
* 1    Thread 0x7fb62ca32280 (LWP 392138) "lua"          0x00007fb62cb353dc in read () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
  2    Thread 0x7fb6234006c0 (LWP 392143) "dconf worker" 0x00007fb62cb34d1f in poll () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
  3    Thread 0x7fb623e006c0 (LWP 392142) "gdbus"        0x00007fb62cb34d1f in poll () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
  4    Thread 0x7fb629c006c0 (LWP 392140) "gmain"        0x00007fb62cb34d1f in poll () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
  5    Thread 0x7fb62a6006c0 (LWP 392139) "pool-spawner" 0x00007fb62cb40ded in syscall () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
#0  0x00007fb62cb353dc in read () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
No symbol table info available.
#1  0x00007fb6293e5a06 in gimp_stack_trace_print () from /nix/store/51mnmsq61f5z4yp9i8f5x0j2xglbx478-gimp-2.99.18-unstable-2024-08-22/lib/libgimpbase-3.0.so.0
No symbol table info available.
#2  0x00007fb6293e6148 in gimp_stack_trace_query () from /nix/store/51mnmsq61f5z4yp9i8f5x0j2xglbx478-gimp-2.99.18-unstable-2024-08-22/lib/libgimpbase-3.0.so.0
No symbol table info available.
#3  0x00007fb629c4a80a in gimp_plugin_sigfatal_handler () from /nix/store/51mnmsq61f5z4yp9i8f5x0j2xglbx478-gimp-2.99.18-unstable-2024-08-22/lib/libgimp-3.0.so.0
No symbol table info available.
#4  <signal handler called>
No symbol table info available.
#5  0x00007fb62cac57dc in __pthread_kill_implementation () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
No symbol table info available.
#6  0x00007fb62ca73516 in raise () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
No symbol table info available.
#7  0x00007fb62ca5b935 in abort () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
No symbol table info available.
#8  0x00007fb62ca5c7f3 in __libc_message_impl.cold () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
No symbol table info available.
#9  0x00007fb62cacfd05 in malloc_printerr () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
No symbol table info available.
#10 0x00007fb62cad1f9a in _int_free () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
No symbol table info available.
#11 0x00007fb62cad4913 in free () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
No symbol table info available.
#12 0x00007fb62c880720 in g_slice_free_chain_with_offset () from /nix/store/7lr9qdizm42pf6clysg7syrky0si8aab-glib-2.80.4/lib/libglib-2.0.so.0
No symbol table info available.
#13 0x00007fb62ca00319 in guard_gc () from /nix/store/d8klnms6mjl2405h7nrvpi0wq6r15kfb-luajit-2.1.1713773202-env/lib/lua/5.1/lgi/corelgilua51.so
No symbol table info available.
#14 0x0000000000472966 in ?? ()
No symbol table info available.
#15 0x000000000044f7b7 in ?? ()
No symbol table info available.
#16 0x0000000000454b38 in ?? ()
No symbol table info available.
#17 0x0000000000472d5c in ?? ()
No symbol table info available.
#18 0x00000000004646d7 in lua_close ()
No symbol table info available.
#19 0x00000000004056fe in main ()
No symbol table info available.
[Inferior 1 (process 392138) detached]
```
Maybe something to do with the [interp file change](https://github.com/GNOME/gimp/commit/063324cff00c346c41a7cfd9854906370ea76bef). Though the Lua demo plug-in works :woman_shrugging:
