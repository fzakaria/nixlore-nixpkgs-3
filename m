From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-beta: fails to run due to missing libgtk-3.so.0
Date: Sat, 08 Jul 2017 19:36:28 +0000
Message-ID: <27241.c313876696@nixpkgs.nixlore.dev>
In-Reply-To: <27241@nixpkgs.nixlore.dev>
References: <27241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27241#issuecomment-313876696
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the binary!

```bash
[vaibhavsagar@nixos:~]$ ldd /nix/store/5v3yy53mczjq3qpxixfaghr0wjxjsa4v-google-chrome-beta-59.0.3071.47/share/google/chrome-beta/chrome
        linux-vdso.so.1 (0x00007ffc1d1ea000)
        libpthread.so.0 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libpthread.so.0 (0x00007fa106356000)
        libdl.so.2 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libdl.so.2 (0x00007fa106152000)
        librt.so.1 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/librt.so.1 (0x00007fa105f4a000)
        libpangocairo-1.0.so.0 => /nix/store/58zlxz758a54h3k8ijwsssin9y5j09rh-pango-1.40.3/lib/libpangocairo-1.0.so.0 (0x00007fa105d3c000)
        libpango-1.0.so.0 => /nix/store/58zlxz758a54h3k8ijwsssin9y5j09rh-pango-1.40.3/lib/libpango-1.0.so.0 (0x00007fa105af0000)
        libcairo.so.2 => /nix/store/bj1nmkdha5n44xvg392lkyqpmsfh74kf-cairo-1.14.8/lib/libcairo.so.2 (0x00007fa1057c7000)
        libgobject-2.0.so.0 => /nix/store/q3njjjqbg4j7gqfkd174zdv0xigqsbr8-glib-2.50.3/lib/libgobject-2.0.so.0 (0x00007fa105575000)
        libglib-2.0.so.0 => /nix/store/q3njjjqbg4j7gqfkd174zdv0xigqsbr8-glib-2.50.3/lib/libglib-2.0.so.0 (0x00007fa105261000)
        libX11.so.6 => /nix/store/0wznqd6bvr9860885m5lbm3zl7ygkpa6-libX11-1.6.5/lib/libX11.so.6 (0x00007fa104f21000)
        libX11-xcb.so.1 => /nix/store/0wznqd6bvr9860885m5lbm3zl7ygkpa6-libX11-1.6.5/lib/libX11-xcb.so.1 (0x00007fa104d1f000)
        libxcb.so.1 => /nix/store/y6vll8r06p6d37kff3ij29p23a78h6my-libxcb-1.12/lib/libxcb.so.1 (0x00007fa104af7000)
        libXcomposite.so.1 => /nix/store/538szwxl4wyh2z9dy2fiyqhkzl7akjjp-libXcomposite-0.4.4/lib/libXcomposite.so.1 (0x00007fa1048f4000)
        libXcursor.so.1 => /nix/store/sa7aw2j48cwjjcxwp958x0zxhjsijqp0-libXcursor-1.1.14/lib/libXcursor.so.1 (0x00007fa1046e9000)
        libXdamage.so.1 => /nix/store/m60r4nq3r6hss425zpydzywg11j3nfn4-libXdamage-1.1.4/lib/libXdamage.so.1 (0x00007fa1044e6000)
        libXext.so.6 => /nix/store/5j7j1h5abb40kywvgkpaxc8rf4j8ja8x-libXext-1.3.3/lib/libXext.so.6 (0x00007fa1042d4000)
        libXfixes.so.3 => /nix/store/db4g4qmwq146cps3lcg91rf3cj8a11dn-libXfixes-5.0.2/lib/libXfixes.so.3 (0x00007fa1040ce000)
        libXi.so.6 => /nix/store/bx0xp6rk90i95g3n4067338gz6gznagv-libXi-1.7.9/lib/libXi.so.6 (0x00007fa103ebd000)
        libXrender.so.1 => /nix/store/7y33fyidr76z5lfrgm1ymx8x0wjjvapn-libXrender-0.9.10/lib/libXrender.so.1 (0x00007fa103cb2000)
        libXtst.so.6 => /nix/store/p3wh1sx3a1waqaab8whnr6r7h2253xva-libXtst-1.2.3/lib/libXtst.so.6 (0x00007fa103aab000)
        libgmodule-2.0.so.0 => /nix/store/q3njjjqbg4j7gqfkd174zdv0xigqsbr8-glib-2.50.3/lib/libgmodule-2.0.so.0 (0x00007fa1038a7000)
        libnss3.so => /nix/store/wjkag5k27j30vvlrbji0k7myf62q3c2j-nss-3.31/lib/libnss3.so (0x00007fa10357b000)
        libnssutil3.so => /nix/store/wjkag5k27j30vvlrbji0k7myf62q3c2j-nss-3.31/lib/libnssutil3.so (0x00007fa10334b000)
        libsmime3.so => /nix/store/wjkag5k27j30vvlrbji0k7myf62q3c2j-nss-3.31/lib/libsmime3.so (0x00007fa103123000)
        libnspr4.so => /nix/store/l4kkjlp5imr82zix0bl4r3ciglawm5r5-nspr-4.15/lib/libnspr4.so (0x00007fa102ee3000)
        libcups.so.2 => /nix/store/18f2lin73qafig7ia0hv4762bh39541d-cups-2.1.4/lib/libcups.so.2 (0x00007fa102c61000)
        libexpat.so.1 => /nix/store/av3pcnr2vz2rbpcj5z38qjagdqy79mps-expat-2.2.1/lib/libexpat.so.1 (0x00007fa102a36000)
        libfontconfig.so.1 => /nix/store/a2m73d2rmkx5iicmynlj9rmp77imqg87-fontconfig-2.12.1-lib/lib/libfontconfig.so.1 (0x00007fa1027f1000)
        libdbus-1.so.3 => /nix/store/i2i3cibz9cisnm728713pld3sb97gxbv-dbus-1.10.16-lib/lib/libdbus-1.so.3 (0x00007fa1025a1000)
        libgio-2.0.so.0 => /nix/store/q3njjjqbg4j7gqfkd174zdv0xigqsbr8-glib-2.50.3/lib/libgio-2.0.so.0 (0x00007fa10220d000)
        libgconf-2.so.4 => /nix/store/bsjqs3jm3mpxx7r8fr0afvga4nqbk3yl-gconf-2.32.4/lib/libgconf-2.so.4 (0x00007fa101fcd000)
        libfreetype.so.6 => /nix/store/h8y0vbvcqz6jg11m3vn5fqpm0w4895ap-freetype-2.6.5/lib/libfreetype.so.6 (0x00007fa101d09000)
        libXss.so.1 => /nix/store/4kszg43scxz2bn4y5w5jvr8wp68bcgy2-libXScrnSaver-1.2.2/lib/libXss.so.1 (0x00007fa101b05000)
        libXrandr.so.2 => /nix/store/xp3m1yx8s1hfwr4wrmkzsy32myzzwbi4-libXrandr-1.5.1/lib/libXrandr.so.2 (0x00007fa1018fa000)
        libasound.so.2 => /nix/store/a99a2hxlzincvqdm2rdv3g4wzy59zrj1-alsa-lib-1.1.2/lib/libasound.so.2 (0x00007fa1015ef000)
        libm.so.6 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libm.so.6 (0x00007fa1012dc000)
        libatk-1.0.so.0 => /nix/store/fr3dcj3h58jlq3a7b4psb9yxasgi878m-atk-2.22.0/lib/libatk-1.0.so.0 (0x00007fa1010b6000)
        libgtk-3.so.0 => not found
        libgdk-3.so.0 => not found
        libgdk_pixbuf-2.0.so.0 => /nix/store/asjn3gz96b85gawkyjhkzhwxjmv7j5d1-gdk-pixbuf-2.36.5/lib/libgdk_pixbuf-2.0.so.0 (0x00007fa100e92000)
        libstdc++.so.6 => /nix/store/lc9cdddv2xv45ighz8znsanjfgkcdgbx-gcc-5.4.0-lib/lib/libstdc++.so.6 (0x00007fa100b1a000)
        libgcc_s.so.1 => /nix/store/lc9cdddv2xv45ighz8znsanjfgkcdgbx-gcc-5.4.0-lib/lib/libgcc_s.so.1 (0x00007fa100903000)
        libc.so.6 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libc.so.6 (0x00007fa100564000)
        /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/ld-linux-x86-64.so.2 (0x00007fa106574000)
        libpixman-1.so.0 => /nix/store/m77fzhak4gp03cdvsnvm3mq01fkigb42-pixman-0.34.0/lib/libpixman-1.so.0 (0x00007fa1002ba000)
        libEGL.so.1 => /run/opengl-driver/lib/libEGL.so.1 (0x00007fa100085000)
        libxcb-xfixes.so.0 => /nix/store/y6vll8r06p6d37kff3ij29p23a78h6my-libxcb-1.12/lib/libxcb-xfixes.so.0 (0x00007fa0ffe7d000)
        libgbm.so.1 => /run/opengl-driver/lib/libgbm.so.1 (0x00007fa0ffc6f000)
        libwayland-client.so.0 => /nix/store/rsrjxygg5q34mzhjzqxiamfqk6pkrwls-wayland-1.12.0/lib/libwayland-client.so.0 (0x00007fa0ffa60000)
        libwayland-server.so.0 => /nix/store/rsrjxygg5q34mzhjzqxiamfqk6pkrwls-wayland-1.12.0/lib/libwayland-server.so.0 (0x00007fa0ff84d000)
        libxcb-shm.so.0 => /nix/store/y6vll8r06p6d37kff3ij29p23a78h6my-libxcb-1.12/lib/libxcb-shm.so.0 (0x00007fa0ff649000)
        libxcb-render.so.0 => /nix/store/y6vll8r06p6d37kff3ij29p23a78h6my-libxcb-1.12/lib/libxcb-render.so.0 (0x00007fa0ff43b000)
        libGL.so.1 => /run/opengl-driver/lib/libGL.so.1 (0x00007fa0ff1c9000)
        libxcb-dri3.so.0 => /nix/store/y6vll8r06p6d37kff3ij29p23a78h6my-libxcb-1.12/lib/libxcb-dri3.so.0 (0x00007fa0fefc6000)
        libxcb-present.so.0 => /nix/store/y6vll8r06p6d37kff3ij29p23a78h6my-libxcb-1.12/lib/libxcb-present.so.0 (0x00007fa0fedc3000)
        libxcb-sync.so.1 => /nix/store/y6vll8r06p6d37kff3ij29p23a78h6my-libxcb-1.12/lib/libxcb-sync.so.1 (0x00007fa0febbc000)
        libxshmfence.so.1 => /nix/store/l4sin5670xqzj237fj59s5f4n9jf00lr-libxshmfence-1.2/lib/libxshmfence.so.1 (0x00007fa0fe9b9000)
        libglapi.so.0 => /run/opengl-driver/lib/libglapi.so.0 (0x00007fa0fe78a000)
        libxcb-glx.so.0 => /nix/store/y6vll8r06p6d37kff3ij29p23a78h6my-libxcb-1.12/lib/libxcb-glx.so.0 (0x00007fa0fe56f000)
        libxcb-dri2.so.0 => /nix/store/y6vll8r06p6d37kff3ij29p23a78h6my-libxcb-1.12/lib/libxcb-dri2.so.0 (0x00007fa0fe36a000)
        libXxf86vm.so.1 => /nix/store/5vdz4mky5pkxjxarf1gg23ld1a67r4fs-libXxf86vm-1.1.4/lib/libXxf86vm.so.1 (0x00007fa0fe164000)
        libXau.so.6 => /nix/store/rikkbi6i76df0cd7wj7jwba4hqz8skiz-libXau-1.0.8/lib/libXau.so.6 (0x00007fa0fdf60000)
        libXdmcp.so.6 => /nix/store/si2b6bvb553j73csjmvhqmyq3npi4x26-libXdmcp-1.1.2/lib/libXdmcp.so.6 (0x00007fa0fdd5a000)
        libdrm.so.2 => /nix/store/jlgy4s3c9s78xslnf8naf0jsbrm8wagy-libdrm-2.4.75/lib/libdrm.so.2 (0x00007fa0fdb49000)
        libpangoft2-1.0.so.0 => /nix/store/58zlxz758a54h3k8ijwsssin9y5j09rh-pango-1.40.3/lib/libpangoft2-1.0.so.0 (0x00007fa0fd933000)
        libffi.so.6 => /nix/store/qfjhjpk7rx8wz0y6k2fl4c6g1pis46hl-libffi-3.2.1/lib/../lib64/libffi.so.6 (0x00007fa0fd72a000)
        libgthread-2.0.so.0 => /nix/store/q3njjjqbg4j7gqfkd174zdv0xigqsbr8-glib-2.50.3/lib/libgthread-2.0.so.0 (0x00007fa0fd528000)
        libharfbuzz.so.0 => /nix/store/qhj8dkdhrsl10a2vyg3nx2whmwgzcqx8-harfbuzz-1.4.2/lib/libharfbuzz.so.0 (0x00007fa0fd293000)
        libpcre.so.1 => /nix/store/fwxgxaclys016hlvk68lbl0ipx5nc95l-pcre-8.40/lib/libpcre.so.1 (0x00007fa0fd020000)
        libgraphite2.so.3 => /nix/store/fgaaxa0vffc93dhcvzfcj0k5qh8wkn90-graphite2-1.3.6/lib/libgraphite2.so.3 (0x00007fa0fcdf4000)
        libbz2.so.1 => /nix/store/51ngwlglxvvamq65r007bjy6l1bz6h3a-bzip2-1.0.6.0.1/lib/libbz2.so.1 (0x00007fa0fcbe4000)
        libpng16.so.16 => /nix/store/12sh2w6gq9wg6fhj0dbpd2g3qmp65nl8-libpng-apng-1.6.28/lib/libpng16.so.16 (0x00007fa0fc9ae000)
        libz.so.1 => /nix/store/sg6ri2jj92sbv7f4rvchzr00d24pi4nq-zlib-1.2.11/lib/libz.so.1 (0x00007fa0fc797000)
        libplc4.so => /nix/store/l4kkjlp5imr82zix0bl4r3ciglawm5r5-nspr-4.15/lib/libplc4.so (0x00007fa0fc592000)
        libplds4.so => /nix/store/l4kkjlp5imr82zix0bl4r3ciglawm5r5-nspr-4.15/lib/libplds4.so (0x00007fa0fc38e000)
        libgnutls.so.30 => /nix/store/7bwj7q7g7l30i5dysagmd7q7110lfx1i-gnutls-3.5.13/lib/libgnutls.so.30 (0x00007fa0fc024000)
        libavahi-common.so.3 => /nix/store/gmbpx26hlqbn8nhkn7k82rvzxlw3cg5y-avahi-0.6.32/lib/libavahi-common.so.3 (0x00007fa0fbe17000)
        libavahi-client.so.3 => /nix/store/gmbpx26hlqbn8nhkn7k82rvzxlw3cg5y-avahi-0.6.32/lib/libavahi-client.so.3 (0x00007fa0fbc06000)
        libcrypt.so.1 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libcrypt.so.1 (0x00007fa0fb9cb000)
        libsystemd.so.0 => /nix/store/w2lbkwikbakgbfmpmcw6v0nyyz2i56dl-systemd-232-lib/lib/libsystemd.so.0 (0x00007fa1066ee000)
        libresolv.so.2 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libresolv.so.2 (0x00007fa0fb7b5000)
        libmount.so.1 => /nix/store/ica694y4h1hjvajr8k9a1np0vgcihsj6-util-linux-2.29.2/lib/libmount.so.1 (0x00007fa0fb568000)
        libblkid.so.1 => /nix/store/ica694y4h1hjvajr8k9a1np0vgcihsj6-util-linux-2.29.2/lib/libblkid.so.1 (0x00007fa0fb322000)
        libuuid.so.1 => /nix/store/ica694y4h1hjvajr8k9a1np0vgcihsj6-util-linux-2.29.2/lib/libuuid.so.1 (0x00007fa0fb11d000)
        libORBit-2.so.0 => /nix/store/ii594yal2pwl3dpi3m3zrirp7mic3kvc-ORBit2-2.14.19/lib/libORBit-2.so.0 (0x00007fa0faead000)
        libp11-kit.so.0 => /nix/store/isxmij6xhq856lcbbv8w48spb9aqm0vh-p11-kit-0.23.2/lib/libp11-kit.so.0 (0x00007fa0fac48000)
        libidn.so.11 => /nix/store/78d5ld18r5ghm9waipiraqlwiary8b00-libidn-1.33/lib/libidn.so.11 (0x00007fa0faa14000)
        libunistring.so.2 => /nix/store/x1n6fh9lm4rxr92rsxqfb54kv0p3g8bf-libunistring-0.9.7/lib/libunistring.so.2 (0x00007fa0fa6a3000)
        libtasn1.so.6 => /nix/store/9wd904z0nsq6iq49szarc5riw9jxjfxm-libtasn1-4.10/lib/libtasn1.so.6 (0x00007fa0fa490000)
        libnettle.so.6 => /nix/store/v7g1ra0561cvwjdcjr7npk7rz6kmj05s-nettle-3.3/lib/libnettle.so.6 (0x00007fa0fa259000)
        libhogweed.so.4 => /nix/store/v7g1ra0561cvwjdcjr7npk7rz6kmj05s-nettle-3.3/lib/libhogweed.so.4 (0x00007fa0fa024000)
        libgmp.so.10 => /nix/store/8s7843bai5kibh3fb95c1nkw040rg2pc-gmp-6.1.1/lib/libgmp.so.10 (0x00007fa0f9d91000)
        libssp.so.0 => /nix/store/lc9cdddv2xv45ighz8znsanjfgkcdgbx-gcc-5.4.0-lib/lib/libssp.so.0 (0x00007fa0f9b8e000)
        libcap.so.2 => /nix/store/58ghs38jrv8m7c3fr4x8limvngrzkjmm-libcap-2.25-lib/lib/libcap.so.2 (0x00007fa0f9989000)
        liblzma.so.5 => /nix/store/fks1j8lzsmda1lcg1hw43w33m9cs1i0b-xz-5.2.2/lib/liblzma.so.5 (0x00007fa0f9763000)
        liblz4.so.1 => /nix/store/66znhpqvqyvhgw4wxpl1f2rlfpqrbcsd-lz4-131/lib/liblz4.so.1 (0x00007fa0f9551000)
        libgcrypt.so.20 => /nix/store/7wi1awfai5b26nn8k7x3j4i0c9j41gil-libgcrypt-1.7.8/lib/libgcrypt.so.20 (0x00007fa0f9242000)
        libgpg-error.so.0 => /nix/store/risazqax0nm7hfim93l1px6vzv6czwg3-libgpg-error-1.26/lib/libgpg-error.so.0 (0x00007fa0f902e000)
```

As you can see, the offending library is `not found`.
