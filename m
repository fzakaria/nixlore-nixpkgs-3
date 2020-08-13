From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Thu, 13 Aug 2020 03:58:38 +0000
Message-ID: <73077.c673239431@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-673239431
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installing some logging into `libredirect` (which I'll probably PR soon), including passthrough-but-log `dlopen(3)`, here are the shared object paths of both Sublime Merge right before spawning Git & Git right before segfaulting (with some post formatting).

Sublime Merge shared objects
```
libredirect(7090): [fopen(/home/bb010g/.config/sublime-merge/Cache/Markdown/Markdown.sublime-syntax.rcache, rb)]
  dl_names: [
    ,
    linux-vdso.so.1,
    /nix/store/j3lj96vbdiwc1b5vbsqjc1cr2kr8jk33-libredirect-0/lib/libredirect.so,
    /nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/librt.so.1,
    /nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/libdl.so.2,
    /nix/store/50cjdvl7s00fxfn3kba34bi8nr0ziz38-glib-2.64.4/lib/libgobject-2.0.so.0,
    /nix/store/50cjdvl7s00fxfn3kba34bi8nr0ziz38-glib-2.64.4/lib/libglib-2.0.so.0,
    /nix/store/acpkm0aczyhl0j3lggpn7s4a58cx9956-libGL-1.3.1/lib/libGL.so.1,
    /nix/store/9l9xf027b896chvnbimm26g31pgkpvxx-libX11-1.6.8/lib/libX11.so.6,
    /nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/libm.so.6,
    /nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/libpthread.so.0,
    /nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/libc.so.6,
    /nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/ld-linux-x86-64.so.2,
    /nix/store/j3d9ilj9plhhcpiv4nhilc4230bc1cw5-libffi-3.3/lib/../lib64/libffi.so.7,
    /nix/store/spllwnjhpsdli39nl99vzqw2q20av202-pcre-8.44/lib/libpcre.so.1,
    /nix/store/b9ivqdjgp8dkgvvr33ydna0nx55p1wx6-libglvnd-1.3.1/lib/libGLX.so.0,
    /nix/store/m6sz8wvmjsihmi159pd4j7zblaliarbg-libXext-1.3.4/lib/libXext.so.6,
    /nix/store/b9ivqdjgp8dkgvvr33ydna0nx55p1wx6-libglvnd-1.3.1/lib/libGLdispatch.so.0,
    /nix/store/l8bv805510i46fbcpdd775yfbayx1fdr-libxcb-1.13.1/lib/libxcb.so.1,
    /nix/store/d1i2lgi51mwvvn58pdsg11vg9pd66div-libXau-1.0.9/lib/libXau.so.6,
    /nix/store/33pkxbx8j08dhaz7mwbc6nyvpzcdmiax-libXdmcp-1.1.3/lib/libXdmcp.so.6,
    /nix/store/rvw605hhix27ri5b9xwwyyibnr5fgbkn-cairo-1.16.0/lib/libcairo.so,
    /nix/store/pj9jzslar1zdmanf306h3vf383cf3wan-pixman-0.38.4/lib/libpixman-1.so.0,
    /nix/store/7fjg1l821gma1c8vzi91gia7rwpdkd4i-fontconfig-2.13.92-lib/lib/libfontconfig.so.1,
    /nix/store/3014fh6gvjx1k5az033n7jw0l88441i0-freetype-2.10.2/lib/libfreetype.so.6,
    /nix/store/b9ivqdjgp8dkgvvr33ydna0nx55p1wx6-libglvnd-1.3.1/lib/libEGL.so.1,
    /nix/store/1wn5c8p021cm43hkxlrz1mgdpya1hps8-libpng-apng-1.6.37/lib/libpng16.so.16,
    /nix/store/l8bv805510i46fbcpdd775yfbayx1fdr-libxcb-1.13.1/lib/libxcb-shm.so.0,
    /nix/store/l8bv805510i46fbcpdd775yfbayx1fdr-libxcb-1.13.1/lib/libxcb-render.so.0,
    /nix/store/jh400yrx7cccdihkfq6cpiamqirqmifa-libXrender-0.9.10/lib/libXrender.so.1,
    /nix/store/7k9qr9k34j695fc5ls6pld8vhq0cy45j-zlib-1.2.11/lib/libz.so.1,
    /nix/store/wgvsjyw5halzhpkkn308pvi3zyqbphb0-bzip2-1.0.6.0.1/lib/libbz2.so.1,
    /nix/store/h9fpybfq9dchk6myvy33lmwyh589a148-expat-2.2.8/lib/libexpat.so.1,
    /nix/store/xhphii2b9xwb6gviqpmn4ycapzd964dz-pango-1.44.7/lib/libpango-1.0.so,
    /nix/store/s46qha1v3ivas1ji3nnj01s5rg3c3xdj-fribidi-1.0.7/lib/libfribidi.so.0,
    /nix/store/d0fz4rcry844ccfijxbw722xmc1lh72b-harfbuzz-2.6.7/lib/libharfbuzz.so.0,
    /nix/store/crl79nzvrcpkxf61a19dkmdnhgz55zgg-graphite2-1.3.14/lib/libgraphite2.so.3,
    /nix/store/xhphii2b9xwb6gviqpmn4ycapzd964dz-pango-1.44.7/lib/libpangocairo-1.0.so,
    /nix/store/xhphii2b9xwb6gviqpmn4ycapzd964dz-pango-1.44.7/lib/libpangoft2-1.0.so.0,
    /nix/store/2j0gwa4wrjah1mvj34xsz8n409n8y8ia-gtk+3-3.24.21/lib/libgdk-3.so,
    /nix/store/dkxblfvqjwyrlis0f21fcdbszgic90yv-gdk-pixbuf-2.40.0/lib/libgdk_pixbuf-2.0.so.0,
    /nix/store/rvw605hhix27ri5b9xwwyyibnr5fgbkn-cairo-1.16.0/lib/libcairo-gobject.so.2,
    /nix/store/icydxlvyk91xmhzqbvn3yci5zxfh6kxd-epoxy-1.5.4/lib/libepoxy.so.0,
    /nix/store/50cjdvl7s00fxfn3kba34bi8nr0ziz38-glib-2.64.4/lib/libgio-2.0.so.0,
    /nix/store/4sgz8pxp6b6pml2v96bf934k1f40ssl9-libxkbcommon-0.10.0/lib/libxkbcommon.so.0,
    /nix/store/v2jrrdwn697jllprgg8hs6h9gj9zil94-wayland-1.18.0/lib/libwayland-client.so.0,
    /nix/store/v2jrrdwn697jllprgg8hs6h9gj9zil94-wayland-1.18.0/lib/libwayland-cursor.so.0,
    /nix/store/v2jrrdwn697jllprgg8hs6h9gj9zil94-wayland-1.18.0/lib/libwayland-egl.so.1,
    /nix/store/ig0gncq7cr4krrzy8247n85sfyl3s9na-libXi-1.7.10/lib/libXi.so.6,
    /nix/store/r00fbj4ink4h46m6b08ycv2k27mscw68-libXcursor-1.2.0/lib/libXcursor.so.1,
    /nix/store/h5blirdisd7h8fsk7g22vm7pf1m8rki8-libXdamage-1.1.5/lib/libXdamage.so.1,
    /nix/store/qyd4j7isjamc93q7ljrq10f5klmqccxq-libXfixes-5.0.3/lib/libXfixes.so.3,
    /nix/store/i9h0y0042qqrmmv97yjavawp0c8yshv1-libXcomposite-0.4.5/lib/libXcomposite.so.1,
    /nix/store/agxh5yw0il6wxb6zinb3pv1dq1aha70b-libXrandr-1.5.2/lib/libXrandr.so.2,
    /nix/store/vcm0ix3rd88h62ril84fc9bw30354532-libXinerama-1.1.4/lib/libXinerama.so.1,
    /nix/store/50cjdvl7s00fxfn3kba34bi8nr0ziz38-glib-2.64.4/lib/libgmodule-2.0.so.0,
    /nix/store/41frqmgic34dv67yymsyg8p80wzw1jzl-util-linux-2.35.2/lib/libmount.so.1,
    /nix/store/3n2rcj1zv1n78s3qw2rgzdldk7wppxsr-libselinux-2.9/lib/libselinux.so.1,
    /nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/libresolv.so.2,
    /nix/store/41frqmgic34dv67yymsyg8p80wzw1jzl-util-linux-2.35.2/lib/libblkid.so.1,
    /nix/store/2j0gwa4wrjah1mvj34xsz8n409n8y8ia-gtk+3-3.24.21/lib/libgtk-3.so,
    /nix/store/3pldcpdakbknzj1y52rd26vrfa9gz5w1-atk-2.36.0/lib/libatk-1.0.so.0,
    /nix/store/wl1qslnb6654pqxg5hc5jf5vwm4xisc1-at-spi2-atk-2.34.2/lib/libatk-bridge-2.0.so.0,
    /nix/store/bn1ivmjcqv8xhiyf2fkq9l56ni8i4nrv-dbus-1.12.20-lib/lib/libdbus-1.so.3,
    /nix/store/519a4mvvrslrxsi9747vsz12hggwaz0a-at-spi2-core-2.36.0/lib/libatspi.so.0,
    /nix/store/3vznkmsm8mipqks12pl4383f9jmwzkff-systemd-245.6-lib/lib/libsystemd.so.0,
    /nix/store/dj857vbf0mnrqfh29pjz8kchpb8sl8xb-xz-5.2.5/lib/liblzma.so.5,
    /nix/store/m3d4alqnjhqb46cgz3an25qyrr06kzlb-lz4-1.9.2/lib/liblz4.so.1,
    /nix/store/lw0k97c2m7q3qk3c0zw67ymh2k2hxczy-libcap-2.27-lib/lib/libcap.so.2,
    /nix/store/m387fasf3n7mhyrmzjxdgzx4n99f08h8-libgcrypt-1.8.6/lib/libgcrypt.so.20,
    /nix/store/0g0ikqc1qvwk2n7xspd5nsr3ndn1apxf-libgpg-error-1.38/lib/libgpg-error.so.0,
    /nix/store/dkxblfvqjwyrlis0f21fcdbszgic90yv-gdk-pixbuf-2.40.0/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so,
    /nix/store/gxdvrsd74c5p6ikics797243wb02nhbl-dconf-0.36.0-lib/lib/gio/modules/libdconfsettings.so,
    /nix/store/y0x2sdyc6zdgci27wd6wb4ijzg09x9sp-gvfs-1.42.2/lib/gio/modules/libgioremote-volume-monitor.so,
    /nix/store/y0x2sdyc6zdgci27wd6wb4ijzg09x9sp-gvfs-1.42.2/lib/gvfs/libgvfscommon.so,
    /nix/store/y0x2sdyc6zdgci27wd6wb4ijzg09x9sp-gvfs-1.42.2/lib/gio/modules/libgvfsdbus.so
  ]
```
Git shared objects
```
libredirect(7106): [open64(/dev/null, 2, ...)]
  dl_names: [
    ,
    linux-vdso.so.1,
    /nix/store/j3lj96vbdiwc1b5vbsqjc1cr2kr8jk33-libredirect-0/lib/libredirect.so,
    /nix/store/mr8q9cdzmpgc8q8jy2s2fgk50kxmkqjv-pcre2-10.34/lib/libpcre2-8.so.0,
    /nix/store/msp4hm62a75pdidlc3s2ymma2g5hsjjk-zlib-1.2.11/lib/libz.so.1,
    /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/librt.so.1,
    /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libgcc_s.so.1,
    /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libpthread.so.0,
    /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libc.so.6,
    /nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/libdl.so.2,
    /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/ld-linux-x86-64.so.2
  ]
```
Git is launching with a completely separate set of dynamic libraries, as it should. Also, no libraries are getting loaded after `libredirect.so`—the ones that do in Sublime Merge do show up in `dlopen` calls, but the one pasted here is the only entry for Git. This matches up with @jtojnar's reproducing example that shows a lack of dependence on a parent with both libredirect and a different (g)libc, which I didn't grok enough until after my previous 2 comments.

The core dump backtrace still shows the crash occurring during *libredirect*'s `open64`, loaded into the `libdl` it was built with, the one library from new `glibc`, during libdl's `dlsym`, when *it* tries to call an address defined in `<_rtld_global@GLIBC_PRIVATE>` in `ld-linux-x86-64.so.2`, which in this case is loaded from a foreign `glibc`.

`readelf -d /nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/libc.so.6`
```
Dynamic section at offset 0x1b79e0 contains 27 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [ld-linux-x86-64.so.2]
 0x000000000000000e (SONAME)             Library soname: [libc.so.6]
```
`readelf -d /nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/libdl.so.2`
```
Dynamic section at offset 0x2cf8 contains 31 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [ld-linux-x86-64.so.2]
 0x000000000000000e (SONAME)             Library soname: [libdl.so.2]
```
So, `libredirect.so` has `NEEDED` entries for `libdl.so.2` and `libc.so.6`, and a `RUNPATH` for new `glibc`. Git has a `NEEDED` entry for `libc.so.6`, and a `RUNPATH` for old `glibc`. So, the old `libc.so.6` & `ld-linux-x86-64` are loaded from the initial Git `libc.so.6` request, the new `libdl.so.2` is loaded from Git's `libredirect.so` request, and both of the `libdl.so.2` dependencies are already provided (by old `glibc`, though if they weren't loaded they'd come from new `glibc`). Also, multiple copies of a shared object are shown not to load from new `glibc` not loading in addition to new `libdl.so.2`.

So, my proposition to make *libredirect* not segfault is to statically link libredirect against Musl.
