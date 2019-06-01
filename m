From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'uae' build failure
Date: Sat, 01 Jun 2019 03:09:16 +0000
Message-ID: <62341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62341
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The package 'uae' fails to install due to a build failure.

Tail end of the build log:
```
gcc -I. -I../src/include/ -c  -O2 -fomit-frame-pointer  -Wall -Wno-unused -Wno-format -W -Wmissing-prototypes -Wstrict-prototypes   -I/nix/store/ycs5y7zvl9mf01giqzfmkj9k1fycacp4-SDL-1.2.15-dev/include/SDL -I/nix/store/ycs5y7zvl9mf01giqzfmkj9k1fycacp4-SDL-1.2.15-dev/include/SDL -I/nix/store/ycs5y7zvl9mf01giqzfmkj9k1fycacp4-SDL-1.2.15-dev/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DUSE_SDL -DUSING_GTK_GUI -I/build/uae-0.8.29/src/gui-gtk -DREGPARAM= -DUSE_ZFILE -DSUPPORT_THREADS -D_REENTRANT -D__inline__=inline -DSYSTEM_ROMDIR=\"/nix/store/g56l2g3l2lmf5fr02a0pkg4qas25brf5-uae-0.8.29/share/uae/roms\" -DSYSTEM_CFGDIR=\"/nix/store/g56l2g3l2lmf5fr02a0pkg4qas25brf5-uae-0.8.29/share/uae/configs\" -I/nix/store/1gkcb4xckhkmiixrd63ldkjygycpq1p5-gtk+-2.24.32-dev/include/gtk-2.0 -I/nix/store/6a3fnwnsgarfcnqa2g8vww4br1kdp3q1-gtk+-2.24.32/lib/gtk-2.0/include -I/nix/store/0y6pfd81k1kxbrz1nnqjnir7vihl29ry-glib-2.60.2-dev/include -I/nix/store/0y6pfd81k1kxbrz1nnqjnir7vihl29ry-glib-2.60.2-dev/include/glib-2.0 -I/nix/store/aj9v5zj7v6i6rwhw6s1c60146ljspyb5-glib-2.60.2/lib/glib-2.0/include -I/nix/store/chq3xpz7r54c9lh3xf8y330zsj1w4aw3-cairo-1.16.0-dev/include/cairo -I/nix/store/z6wjrmaflgkjj3ckzqc7d0ap79rhbi1j-freetype-2.10.0-dev/include/freetype2 -I/nix/store/z6wjrmaflgkjj3ckzqc7d0ap79rhbi1j-freetype-2.10.0-dev/include -I/nix/store/9xk35hgyr1h21js5k50i0ga1j41n61zb-fontconfig-2.12.6-dev/include -I/nix/store/qbvfwwjkaacaqb28ff0rlb9wks9d534g-expat-2.2.6-dev/include -I/nix/store/z6wjrmaflgkjj3ckzqc7d0ap79rhbi1j-freetype-2.10.0-dev/include/freetype2 -I/nix/store/1s97ja307db2dv5l1qvy4xzyw9nfmkb7-pango-1.43.0-dev/include/pango-1.0 -I/nix/store/i9yj6fmgx3inpas7d4n43azcrrrya628-gdk-pixbuf-2.38.1-dev/include/gdk-pixbuf-2.0 -I/nix/store/3lc9bi9axv4gjps2fa61aimmvgh9qpsq-atk-2.32.0-dev/include/atk-1.0 -DSHM_SUPPORT_LINKS=0   debug.c -o debug.o
In file included from ../src/include/memory.h:28:0,
                 from debug.c:19:
./machdep/maccess.h: In function 'uae24_convert':
./machdep/maccess.h:167:5: warning: dereferencing type-punned pointer will break strict-aliasing rules [-Wstrict-aliasing]
     return *(uae_u24 *)&v;
     ^~~~~~
gcc -I. -I../src/include/ -c  -O2 -fomit-frame-pointer  -Wall -Wno-unused -Wno-format -W -Wmissing-prototypes -Wstrict-prototypes   -I/nix/store/ycs5y7zvl9mf01giqzfmkj9k1fycacp4-SDL-1.2.15-dev/include/SDL -I/nix/store/ycs5y7zvl9mf01giqzfmkj9k1fycacp4-SDL-1.2.15-dev/include/SDL -I/nix/store/ycs5y7zvl9mf01giqzfmkj9k1fycacp4-SDL-1.2.15-dev/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DUSE_SDL -DUSING_GTK_GUI -I/build/uae-0.8.29/src/gui-gtk -DREGPARAM= -DUSE_ZFILE -DSUPPORT_THREADS -D_REENTRANT -D__inline__=inline -DSYSTEM_ROMDIR=\"/nix/store/g56l2g3l2lmf5fr02a0pkg4qas25brf5-uae-0.8.29/share/uae/roms\" -DSYSTEM_CFGDIR=\"/nix/store/g56l2g3l2lmf5fr02a0pkg4qas25brf5-uae-0.8.29/share/uae/configs\" -I/nix/store/1gkcb4xckhkmiixrd63ldkjygycpq1p5-gtk+-2.24.32-dev/include/gtk-2.0 -I/nix/store/6a3fnwnsgarfcnqa2g8vww4br1kdp3q1-gtk+-2.24.32/lib/gtk-2.0/include -I/nix/store/0y6pfd81k1kxbrz1nnqjnir7vihl29ry-glib-2.60.2-dev/include -I/nix/store/0y6pfd81k1kxbrz1nnqjnir7vihl29ry-glib-2.60.2-dev/include/glib-2.0 -I/nix/store/aj9v5zj7v6i6rwhw6s1c60146ljspyb5-glib-2.60.2/lib/glib-2.0/include -I/nix/store/chq3xpz7r54c9lh3xf8y330zsj1w4aw3-cairo-1.16.0-dev/include/cairo -I/nix/store/z6wjrmaflgkjj3ckzqc7d0ap79rhbi1j-freetype-2.10.0-dev/include/freetype2 -I/nix/store/z6wjrmaflgkjj3ckzqc7d0ap79rhbi1j-freetype-2.10.0-dev/include -I/nix/store/9xk35hgyr1h21js5k50i0ga1j41n61zb-fontconfig-2.12.6-dev/include -I/nix/store/qbvfwwjkaacaqb28ff0rlb9wks9d534g-expat-2.2.6-dev/include -I/nix/store/z6wjrmaflgkjj3ckzqc7d0ap79rhbi1j-freetype-2.10.0-dev/include/freetype2 -I/nix/store/1s97ja307db2dv5l1qvy4xzyw9nfmkb7-pango-1.43.0-dev/include/pango-1.0 -I/nix/store/i9yj6fmgx3inpas7d4n43azcrrrya628-gdk-pixbuf-2.38.1-dev/include/gdk-pixbuf-2.0 -I/nix/store/3lc9bi9axv4gjps2fa61aimmvgh9qpsq-atk-2.32.0-dev/include/atk-1.0 -DSHM_SUPPORT_LINKS=0   scsi-none.c -o scsi-none.o
In file included from ../src/include/memory.h:28:0,
                 from scsi-none.c:6:
./machdep/maccess.h: In function 'uae24_convert':
./machdep/maccess.h:167:5: warning: dereferencing type-punned pointer will break strict-aliasing rules [-Wstrict-aliasing]
     return *(uae_u24 *)&v;
     ^~~~~~
gcc -I. -I../src/include/ -c  -O2 -fomit-frame-pointer  -Wall -Wno-unused -Wno-format -W -Wmissing-prototypes -Wstrict-prototypes   -I/nix/store/ycs5y7zvl9mf01giqzfmkj9k1fycacp4-SDL-1.2.15-dev/include/SDL -I/nix/store/ycs5y7zvl9mf01giqzfmkj9k1fycacp4-SDL-1.2.15-dev/include/SDL -I/nix/store/ycs5y7zvl9mf01giqzfmkj9k1fycacp4-SDL-1.2.15-dev/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DUSE_SDL -DUSING_GTK_GUI -I/build/uae-0.8.29/src/gui-gtk -DREGPARAM= -DUSE_ZFILE -DSUPPORT_THREADS -D_REENTRANT -D__inline__=inline -DSYSTEM_ROMDIR=\"/nix/store/g56l2g3l2lmf5fr02a0pkg4qas25brf5-uae-0.8.29/share/uae/roms\" -DSYSTEM_CFGDIR=\"/nix/store/g56l2g3l2lmf5fr02a0pkg4qas25brf5-uae-0.8.29/share/uae/configs\" -I/nix/store/1gkcb4xckhkmiixrd63ldkjygycpq1p5-gtk+-2.24.32-dev/include/gtk-2.0 -I/nix/store/6a3fnwnsgarfcnqa2g8vww4br1kdp3q1-gtk+-2.24.32/lib/gtk-2.0/include -I/nix/store/0y6pfd81k1kxbrz1nnqjnir7vihl29ry-glib-2.60.2-dev/include -I/nix/store/0y6pfd81k1kxbrz1nnqjnir7vihl29ry-glib-2.60.2-dev/include/glib-2.0 -I/nix/store/aj9v5zj7v6i6rwhw6s1c60146ljspyb5-glib-2.60.2/lib/glib-2.0/include -I/nix/store/chq3xpz7r54c9lh3xf8y330zsj1w4aw3-cairo-1.16.0-dev/include/cairo -I/nix/store/z6wjrmaflgkjj3ckzqc7d0ap79rhbi1j-freetype-2.10.0-dev/include/freetype2 -I/nix/store/z6wjrmaflgkjj3ckzqc7d0ap79rhbi1j-freetype-2.10.0-dev/include -I/nix/store/9xk35hgyr1h21js5k50i0ga1j41n61zb-fontconfig-2.12.6-dev/include -I/nix/store/qbvfwwjkaacaqb28ff0rlb9wks9d534g-expat-2.2.6-dev/include -I/nix/store/z6wjrmaflgkjj3ckzqc7d0ap79rhbi1j-freetype-2.10.0-dev/include/freetype2 -I/nix/store/1s97ja307db2dv5l1qvy4xzyw9nfmkb7-pango-1.43.0-dev/include/pango-1.0 -I/nix/store/i9yj6fmgx3inpas7d4n43azcrrrya628-gdk-pixbuf-2.38.1-dev/include/gdk-pixbuf-2.0 -I/nix/store/3lc9bi9axv4gjps2fa61aimmvgh9qpsq-atk-2.32.0-dev/include/atk-1.0 -DSHM_SUPPORT_LINKS=0   fsdb_unix.c -o fsdb_unix.o
gcc main.o newcpu.o memory.o cpuemu.o custom.o cia.o serial.o blitter.o autoconf.o ersatz.o filesys.o hardfile.o keybuf.o expansion.o zfile.o fpp.o readcpu.o cpudefs.o gfxutil.o traps.o blitfunc.o blittable.o gayle.o rommgr.o disk.o audio.o drawing.o cpustbl.o inputdevice.o uaelib.o picasso96.o uaeexe.o bsdsocket.o bsdsocket-posix-new.o missing.o sd-sound.o od-joy.o md-support.o fsusage.o cfgfile.o native2amiga.o fsdb.o identify.o timemgr.o crc32.o savestate.o writelog.o hotkeys.o keymap/keymap.o keymap/x11pc_rawkeys.o sinctable.o sdlgfx.o sdlkeys.o rawkeys.o  guidep/gtkui.o guidep/util.o debug.o scsi-none.o fsdb_unix.o -o uae  -L.  -lasound -L/nix/store/jsambnx2jwyv93injn54gamfj7ya32d8-SDL-1.2.15/lib -Wl,-rpath,/nix/store/jsambnx2jwyv93injn54gamfj7ya32d8-SDL-1.2.15/lib -lSDL -lpthread -L/nix/store/6a3fnwnsgarfcnqa2g8vww4br1kdp3q1-gtk+-2.24.32/lib -L/nix/store/aj9v5zj7v6i6rwhw6s1c60146ljspyb5-glib-2.60.2/lib -L/nix/store/csyi7cr23bwzal29n69vwksca4ncylj7-cairo-1.16.0/lib -L/nix/store/2x01d58bm58mdpsnnqbd45dhznrnfwh6-fontconfig-2.12.6-lib/lib -L/nix/store/r38g179x5ca06f57k8jx46bz3gnscy1h-freetype-2.10.0/lib -L/nix/store/ly4dd493nddyv0xxlx8wr13y7idj99rn-pango-1.43.0/lib -L/nix/store/xg6vn2glj19mf0d7csmvmwh24gph2fv3-gdk-pixbuf-2.38.1/lib -L/nix/store/1ihjvjr98lzh61gdf0qnfblbw3z0x64p-atk-2.32.0/lib -lgtk-x11-2.0 -lgdk-x11-2.0 -lpangocairo-1.0 -latk-1.0 -lcairo -lgdk_pixbuf-2.0 -lgio-2.0 -lpangoft2-1.0 -lpango-1.0 -lgobject-2.0 -lglib-2.0 -lfontconfig -lfreetype
/nix/store/2dfjlvp38xzkyylwpavnh61azi0d168b-binutils-2.31.1/bin/ld: zfile.o: in function `zfile_open':
zfile.c:(.text+0x7c2): warning: the use of `tmpnam' is dangerous, better use `mkstemp'
/nix/store/2dfjlvp38xzkyylwpavnh61azi0d168b-binutils-2.31.1/bin/ld: fpp.o: undefined reference to symbol 'acos@@GLIBC_2.2.5'
/nix/store/2dfjlvp38xzkyylwpavnh61azi0d168b-binutils-2.31.1/bin/ld: /nix/store/c745s6cnnxy6c98bvhi0qsijrh3ikag1-glibc-2.27/lib/libm.so.6: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:84: uae] Error 1
make[1]: Leaving directory '/build/uae-0.8.29/src'
make: *** [Makefile:23: all] Error 2
builder for '/nix/store/bxl05k46nzrj8r1vwwkfg9if41xi87n4-uae-0.8.29.drv' failed with exit code 2
error: build of '/nix/store/bxl05k46nzrj8r1vwwkfg9if41xi87n4-uae-0.8.29.drv' failed
```

### Steps to reproduce
nix-env -i uae


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.5, NixOS, 19.09pre181292.0c6fb79dd70 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre181292.0c6fb79dd70"`
 - channels(nix): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62341
