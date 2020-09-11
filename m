From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lazarus: Unable to compile any program
Date: Fri, 11 Sep 2020 09:43:03 +0000
Message-ID: <48871.c690989495@nixpkgs.nixlore.dev>
In-Reply-To: <48871@nixpkgs.nixlore.dev>
References: <48871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48871#issuecomment-690989495
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c @deliciouslytyped Took me some time to get back to this, sorry.

I can give it a shot on my NixOS machine later today, but I tested the current situation on my non-NixOS one:

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-112-generic, Ubuntu, 18.04.5 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(bt1cn): `"nixpkgs-20.09pre242495.3c0e3697520"`
 - nixpkgs: `/home/bt1cn/.nix-defexpr/channels/nixpkgs`

1. `nix-shell -p lazarus -p fpc -p gdb '<nixpkgs>'`
2. `startlazarus`
3. Attempt to compile bare default project.

  Failed compilation log
```
Hint: (11030) Start of reading config file /nix/store/1c1p64021bgp1291kwvgjigpm9rw4yhi-fpc-3.2.0/lib/fpc/etc/fpc.cfg
Hint: (11031) End of reading config file /nix/store/1c1p64021bgp1291kwvgjigpm9rw4yhi-fpc-3.2.0/lib/fpc/etc/fpc.cfg
Free Pascal Compiler version 3.2.0 [2020/09/03] for x86_64
Copyright (c) 1993-2020 by Florian Klaempfl and others
(1002) Target OS: Linux for x86-64
(3104) Compiling /home/bt1cn/tmp/project1.lpr
(3104) Compiling unit1.pas
(9022) Compiling resource /home/bt1cn/tmp/lib/x86_64-linux/project1.or
(9015) Linking /home/bt1cn/tmp/project1
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/kxy9lngk8w5hqaa7d5ff2r5j3g0nfg37-pango-1.45.3/lib/libpangoft2-1.0.so.0: undefined reference to `pango_font_get_hb_font'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/kxy9lngk8w5hqaa7d5ff2r5j3g0nfg37-pango-1.45.3/lib/libpangoft2-1.0.so.0: undefined reference to `pango_font_family_get_face'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/cql1rrpllwwmh2xnbs0h4skdbwj4xp9n-glib-2.64.4/lib/libgio-2.0.so.0: undefined reference to `g_utf8_validate_len'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/cql1rrpllwwmh2xnbs0h4skdbwj4xp9n-glib-2.64.4/lib/libgio-2.0.so.0: undefined reference to `g_source_set_dispose_function'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/kxy9lngk8w5hqaa7d5ff2r5j3g0nfg37-pango-1.45.3/lib/libpangoft2-1.0.so.0: undefined reference to `pango_coverage_get_type'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/cql1rrpllwwmh2xnbs0h4skdbwj4xp9n-glib-2.64.4/lib/libgio-2.0.so.0: undefined reference to `fcntl64@GLIBC_2.28'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/kxy9lngk8w5hqaa7d5ff2r5j3g0nfg37-pango-1.45.3/lib/libpangoft2-1.0.so.0: undefined reference to `pango_font_description_get_variations'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/kxy9lngk8w5hqaa7d5ff2r5j3g0nfg37-pango-1.45.3/lib/libpangoft2-1.0.so.0: undefined reference to `FcWeightToOpenTypeDouble'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/cql1rrpllwwmh2xnbs0h4skdbwj4xp9n-glib-2.64.4/lib/libgio-2.0.so.0: undefined reference to `g_ref_count_init'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/ndq5gg8hwh84zpfy4rky6ya20s4c90ys-libselinux-2.9/lib/libselinux.so.1: undefined reference to `gettid@GLIBC_2.30'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/cql1rrpllwwmh2xnbs0h4skdbwj4xp9n-glib-2.64.4/lib/libgio-2.0.so.0: undefined reference to `g_ref_count_inc'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/kxy9lngk8w5hqaa7d5ff2r5j3g0nfg37-pango-1.45.3/lib/libpangoft2-1.0.so.0: undefined reference to `pango_font_description_set_variations'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/cql1rrpllwwmh2xnbs0h4skdbwj4xp9n-glib-2.64.4/lib/libgio-2.0.so.0: undefined reference to `g_spawn_async_with_fds'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/cql1rrpllwwmh2xnbs0h4skdbwj4xp9n-glib-2.64.4/lib/libgio-2.0.so.0: undefined reference to `g_ref_count_dec'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/cql1rrpllwwmh2xnbs0h4skdbwj4xp9n-glib-2.64.4/lib/libgio-2.0.so.0: undefined reference to `g_unix_get_passwd_entry'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/kxy9lngk8w5hqaa7d5ff2r5j3g0nfg37-pango-1.45.3/lib/libpangoft2-1.0.so.0: undefined reference to `FcWeightFromOpenTypeDouble'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/cql1rrpllwwmh2xnbs0h4skdbwj4xp9n-glib-2.64.4/lib/libgio-2.0.so.0: undefined reference to `g_canonicalize_filename'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/cql1rrpllwwmh2xnbs0h4skdbwj4xp9n-glib-2.64.4/lib/libgio-2.0.so.0: undefined reference to `g_atomic_ref_count_init'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/qs7jmgk22sc92g1gmacsacyqhm6lda2d-harfbuzz-2.7.1/lib/libharfbuzz.so.0: undefined reference to `FT_Done_MM_Var'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/cql1rrpllwwmh2xnbs0h4skdbwj4xp9n-glib-2.64.4/lib/libgio-2.0.so.0: undefined reference to `g_atomic_ref_count_dec'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/cql1rrpllwwmh2xnbs0h4skdbwj4xp9n-glib-2.64.4/lib/libgio-2.0.so.0: undefined reference to `g_atomic_ref_count_inc'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /nix/store/kxy9lngk8w5hqaa7d5ff2r5j3g0nfg37-pango-1.45.3/lib/libpangoft2-1.0.so.0: undefined reference to `pango_font_map_get_family'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: /usr/lib/x86_64-linux-gnu//libcairo.so: undefined reference to `clock_gettime@GLIBC_2.2.5'
/home/bt1cn/tmp/project1.lpr(21,1) Error: (9013) Error while linking
/home/bt1cn/tmp/project1.lpr(21,1) Fatal: (10026) There were 1 errors compiling module, stopping
Fatal: (1018) Compilation aborted
Error: /nix/store/1c1p64021bgp1291kwvgjigpm9rw4yhi-fpc-3.2.0/bin/ppcx64 returned an error exitcode
```
Same results with the example "imgviewer" application (`share/lazarus/examples/imgviewer`).

---

Launching via `lazarus-ide` indicates that compilation itself succeeded! But running the project with the configured gdb debugger fails.
```
The GDB command:
"-exec-run"
did not return any result.
```
Running without the debugger prints this on the terminal.
```
/home/bt1cn/tmp/project1: error while loading shared libraries: libgdk-x11-2.0.so.0: cannot open shared object file: No such file or directory
```
```
[nix-shell:~]$ ldd /home/bt1cn/tmp/project1
	linux-vdso.so.1 (0x00007f93cc39a000)
	libdl.so.2 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/libdl.so.2 (0x00007f93cc390000)
	libpthread.so.0 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/libpthread.so.0 (0x00007f93cc36f000)
	libgdk-x11-2.0.so.0 => not found
	libX11.so.6 => not found
	libgdk_pixbuf-2.0.so.0 => not found
	libgtk-x11-2.0.so.0 => not found
	libgobject-2.0.so.0 => not found
	libglib-2.0.so.0 => not found
	libgthread-2.0.so.0 => not found
	libgmodule-2.0.so.0 => not found
	libpango-1.0.so.0 => not found
	libcairo.so.2 => not found
	libatk-1.0.so.0 => not found
	libc.so.6 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/libc.so.6 (0x00007f93cc1ac000)
	/nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib64/ld-linux-x86-64.so.2 (0x00007f93cc39c000)
```
Adding `xorg.libX11 gtk2.out cairo glib atk pango gdk_pixbuf` to my shell, setting `LD_LIBRARY_PATH` accordingly **after exiting lazarus** and running the compiled binary does result in successful execution though.

![image](https://user-images.githubusercontent.com/23431373/92912728-6182fe80-f42a-11ea-86e9-d7151b6c10dc.png)

Setting the `LD_LIBRARY_PATH` **before** opening Lazarus, whether via `startlazarus` or `lazarus-ide`, results in the compilation failure from earlier.
