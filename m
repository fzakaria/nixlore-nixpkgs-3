From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Mon, 07 Aug 2017 11:32:37 +0000
Message-ID: <27657.c320639867@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-320639867
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently a lot of Qt apolications/libraries aren't building because of linker errors that as far as I can tell are a result of this PR: https://hydra.nixos.org/build/58122426
```
/nix/store/q40qqjwdvhazcbji0gpi9r00apbywfcx-binutils-2.29/bin/ld: warning: libQt5Widgets.so.5, needed by ../../libKF5IdleTime.so.5.36.0, not found (try using -rpath or -rpath-link)
```

If I run the build with `NIX_DEBUG=1` it works,  but I've found some weird output (note the multiple `:` after `-rpath`):
```
original flags to /nix/store/hbk91shlri5bsd5skfw3xp22f2i5ka65-binutils-2.29/bin/ld:
  -plugin
  /nix/store/7lwd7p6qdqmv02bijihnyx3hjdz3rksg-gcc-5.4.0/libexec/gcc/x86_64-unknown-linux-gnu/5.4.0/liblto_plugin.so
  -plugin-opt=/nix/store/7lwd7p6qdqmv02bijihnyx3hjdz3rksg-gcc-5.4.0/libexec/gcc/x86_64-unknown-linux-gnu/5.4.0/lto-wrapper
  -plugin-opt=-fresolution=/tmp/nix-build-kidletime-5.36.0.drv-0/ccmdwUUE.res
  -plugin-opt=-pass-through=-lgcc_s
  -plugin-opt=-pass-through=-lc
  -plugin-opt=-pass-through=-lgcc_s
  --eh-frame-hdr
  -m
  elf_x86_64
  -shared
  -o
  libKF5IdleTime.so.5.36.0
  -z
  relro
  -z
  now
  /nix/store/lg62hfq1py4vj3z5bx047qkwrdlf9xwd-glibc-2.25/lib/crti.o
  /nix/store/7lwd7p6qdqmv02bijihnyx3hjdz3rksg-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0/crtbeginS.o
  -L/nix/store/rd1c7fqkahw8qy26ry16xbhw35kqqwwl-qtx11extras-5.9.0-dev/lib
  -L/nix/store/2c0fp6iic5kb4i2c11cdxwrmfk2pf1x8-qtbase-5.9.0-bin/lib
  -L/nix/store/l09c9ca54y3jm3xrm6i6xzcf7xh0ij6f-qtbase-5.9.0-dev/lib
  -L/nix/store/14mj955fkp7963lh565zgkfxh0zb4d2k-libxml2-2.9.4-dev/lib
  -L/nix/store/lp7cgrh2sp1sx5znqna5xckxqmxx8bsd-zlib-1.2.11-dev/lib
  -L/nix/store/b8ggrwi9iyglipnl0gpplyl8jlcmqh65-zlib-1.2.11/lib
  -L/nix/store/bdcmybjvb4cik22a8d00c9sshiia98w9-libxml2-2.9.4/lib
  -L/nix/store/xnhll4lfnzhzm0bvmv2d7gixb6yl2d03-libxml2-2.9.4-py/lib
  -L/nix/store/f21rn3myw422a2jphlnaznrisrj3c93q-libxslt-1.1.29-dev/lib
  -L/nix/store/x76rsha12v0fcw77d4ancnqm0189rswv-libxslt-1.1.29/lib
  -L/nix/store/2kq2cpkdlhbdspjcim6mgnzswh8x5bw5-openssl-1.0.2l-dev/lib
  -L/nix/store/n6b93ah4l53gg5dr28hjc050fan4lf8b-openssl-1.0.2l/lib
  -L/nix/store/4nshf989iiq62b2c26sa91s5bbkwdfdf-pcre2-10.23-dev/lib
  -L/nix/store/s7bvbwnqgn3dkzdxs0g0rdsc22i1zpxw-pcre2-10.23/lib
  -L/nix/store/2zx8lrlrwzwcasyxasbw82lvslxw62di-sqlite-3.19.3-dev/lib
  -L/nix/store/is98y793hwa3ynpmssc4nnz7b2v6n65v-sqlite-3.19.3/lib
  -L/nix/store/1f0gaf736pqsgvrnprg9llqy9gdr4b6n-harfbuzz-icu-1.4.6-dev/lib
  -L/nix/store/8lpcb61yqzmi3ccw93qylx60i2923vv2-graphite2-1.3.6/lib
  -L/nix/store/qls10j926wfr4m9nbipfggb8zsma9pzs-icu4c-58.2-dev/lib
  -L/nix/store/d7wkfhkmx3qsgxvk1gds74jxdbby6w2c-icu4c-58.2/lib
  -L/nix/store/bkj1j7345h7qmvakcy6yvrfm3ji8a4iz-harfbuzz-1.4.6-dev/lib
  -L/nix/store/q7sjhg35010hl723j52y99qgjpff3g0q-harfbuzz-1.4.6/lib
  -L/nix/store/9c4x9xaf0jh2wjhfaaj3yb8yv99sswq3-harfbuzz-icu-1.4.6/lib
  -L/nix/store/rs36fqg03nsbal19h8vdyci6a72cnczm-libjpeg-turbo-1.5.2-dev/lib
  -L/nix/store/sd8bkfqzm613mp3lmjsi96hq9689dwmc-libjpeg-turbo-1.5.2/lib
  -L/nix/store/kcn7b327jay5ks9kwb9gl4dsd00yqqrl-libpng-apng-1.6.31-dev/lib
  -L/nix/store/irmmvxhn6rd7df5cw3kxvixdwiwbpx14-libpng-apng-1.6.31/lib
  -L/nix/store/gjb3mzr2cnpm0bdcskfvkqygnqbrf538-libtiff-4.0.8-dev/lib
  -L/nix/store/h76gyjkkniiqz8qz05s3wg7jbzmbijxi-xz-5.2.3-dev/lib
  -L/nix/store/avbll1r13jfg21pxac8chrwsf4vfjmbx-xz-5.2.3/lib
  -L/nix/store/i088psv913xl9y9c7m9kvk7hf8dwfrqm-libtiff-4.0.8/lib
  -L/nix/store/9rxv1clc2wmp69lh5zyfvqjp6vmmsykl-mesa-noglu-17.1.5-dev/lib
  -L/nix/store/0x5v9qx1l2xspbkpay5fipc0wwl0r6x4-libXdamage-1.1.4-dev/lib
  -L/nix/store/0ar1ivn3j4kmml1d3iqwj1kvxpbyi66g-xproto-7.0.31/lib
  -L/nix/store/v94p23246ip9vsnrl6nnfc8628hqdvkx-damageproto-1.2.1/lib
  -L/nix/store/bsqcn6vd9smpg1bvnysjcsaqclaih205-libXfixes-5.0.2-dev/lib
  -L/nix/store/xcwfvphqgb7lvn6zgc8khxb2a3vhcgwp-fixesproto-5.0/lib
  -L/nix/store/9dkzs75rcj8v2zpd5aak2xr7kpv58rnr-xextproto-7.3.0/lib
  -L/nix/store/wvpb69a8bq460sn43mg95cz7a0jci7yz-libXfixes-5.0.2/lib
  -L/nix/store/c00jq0ji3hnp7i8pbvalbbkpxzz1qsyx-libXdamage-1.1.4/lib
  -L/nix/store/xq20js0rwxrly0w0fg8vrhyg2k9yzqnb-libXxf86vm-1.1.4-dev/lib
  -L/nix/store/8c29ki77lnlqf3ywq7k1vwhm8d9wc8v0-xf86vidmodeproto-2.3.1/lib
  -L/nix/store/23b83j4cmm31p230z785rzbz2q6nhxpv-libXxf86vm-1.1.4/lib
  -L/nix/store/0imggm633jmig2px3xac1fr24bsc997a-libdrm-2.4.81-dev/lib
  -L/nix/store/r5lpvphh5yq5m9mbk9281gsf29k4zgq9-libdrm-2.4.81/lib
  -L/nix/store/z2i9in9xzn88hcj2wabq1zm83y5x4cyy-mesa-noglu-17.1.5/lib
  -L/nix/store/5drzkxypzka63z4wsjn8dylkcw6v555b-dbus-1.10.20-dev/lib
  -L/nix/store/sigy70csv9nf877vcv2i1z07qbi4b96p-expat-2.2.2-dev/lib
  -L/nix/store/9j2rdjg5pqcj9rzzv0cjm6yny00c2jq2-expat-2.2.2/lib
  -L/nix/store/6w1lvshhr4g316cnj2iwifdz0zhqgaq8-dbus-1.10.20-lib/lib
  -L/nix/store/bk5xhh71difib2wx60vzw4n377ig9x95-glib-2.52.1-dev/lib
  -L/nix/store/yj1kyhlhcll1i7gpk26l05gpa8d32d4d-libffi-3.2.1-dev/lib
  -L/nix/store/421xz93i6a7aawwil1vbvncd62y372vm-libffi-3.2.1/lib
  -L/nix/store/hiw7r69bf4fb66yd22msnc4r5h100x9c-glib-2.52.1/lib
  -L/nix/store/i8miv8skbab7a5z5hnfpf5i6k3xp72vf-systemd-234-dev/lib
  -L/nix/store/2x474225q80a5r4nyngfyv61svh0cpd7-systemd-234-lib/lib
  -L/nix/store/2y1k2qpaxr3c43d37yvm19k7j3k6j1jw-systemd-234/lib
  -L/nix/store/17rp8319i2vkmld4vv162hvaa2chqmhq-fontconfig-2.12.1-dev/lib
  -L/nix/store/h7hbs4z08gsp6qc8lbk5lwiky9sg5mfh-freetype-2.7.1-dev/lib
  -L/nix/store/i9az7fzzz4qh04qcpiyhfvbf7pli11gj-bzip2-1.0.6.0.1-dev/lib
  -L/nix/store/gghl22ad050z6gp4082pb3bk3803x64d-bzip2-1.0.6.0.1/lib
  -L/nix/store/889mijcp37wgg6f7xarazjfi49jkghr6-freetype-2.7.1/lib
  -L/nix/store/7k6zpi4rh4insdb4ss21rif4lf7x2i92-fontconfig-2.12.1-lib/lib
  -L/nix/store/1vrc45x4r8676rhr1b94jxkzrzhxxcvl-libX11-1.6.5-dev/lib
  -L/nix/store/734dl5106jnfjv9gg63rh604imylivvf-libxcb-1.12-dev/lib
  -L/nix/store/ilv52g1x21v4lbbj4q5hc6fc96cmcd5k-libxcb-1.12/lib
  -L/nix/store/q2f30adk8ly08d7g6h6pzl5p94py1c6m-kbproto-1.0.7/lib
  -L/nix/store/k2dl2c8hz8w1c5hcrl5ihfx1j6zhjcv1-libX11-1.6.5/lib
  -L/nix/store/mmxi6y3jmrijddiz8l3vkvha8cnhr46n-libXcomposite-0.4.4-dev/lib
  -L/nix/store/xv8iq64lq5f9xsrbjgz8hl06c1c022hr-compositeproto-0.4.2/lib
  -L/nix/store/4ji7fdvn1fab7j8dvkw21s10libdkrjw-libXcomposite-0.4.4/lib
  -L/nix/store/k8yw8nwsyx1lqilwgdf8v4m4af43hz28-libXext-1.3.3-dev/lib
  -L/nix/store/niypknsyf2s6zicrapq0z1f6mc5p4pjw-libXau-1.0.8-dev/lib
  -L/nix/store/2gch74ap1xkn5ibkaskh36zl4wmacpg4-libXau-1.0.8/lib
  -L/nix/store/gf1qp5ns5qsbpsdxq54bcazsr3bfym8m-libXext-1.3.3/lib
  -L/nix/store/hrzvgy395dvbm83rxdz0clmaz4hz7v3j-libXi-1.7.9-dev/lib
  -L/nix/store/njlwal6bd55x7r1n1dm48i4mjnn5rqk0-inputproto-2.3.2/lib
  -L/nix/store/zcf1qpafhqc3d7crxdspaa3sdqzh8bhh-libXi-1.7.9/lib
  -L/nix/store/6risyn99rh4827anhwf8hmbv9papgk09-libXrender-0.9.10-dev/lib
  -L/nix/store/9zjw5i0j6i019s2mqg485md28iwbwv65-renderproto-0.11.1/lib
  -L/nix/store/9zjw5i0j6i019s2mqg485md28iwbwv65-renderproto-0.11.1/lib
  -L/nix/store/cdpbkp5mzvvwdw28w3fb4c9m3d09jyxs-libXrender-0.9.10/lib
  -L/nix/store/c81d5hw9s7cfp97xpk4hg6vy3hfkw93c-libxkbcommon-0.7.1-dev/lib
  -L/nix/store/g3sriw6am2654wbp4q0xim26s766c64k-libxkbcommon-0.7.1/lib
  -L/nix/store/a2mfg3l856y0l752nyfcrgsvg645g7dx-xcb-util-0.4.0-dev/lib
  -L/nix/store/g4y7hcc9378jkac139fmd45qgdf0xcl6-xcb-util-0.4.0/lib
  -L/nix/store/bbzgg5i6is2wr9cngpcm4b13z7b7ny5f-xcb-util-image-0.4.0-dev/lib
  -L/nix/store/w0cwq15ddl13sppp5qnhfr1llpyf62yj-xcb-util-image-0.4.0/lib
  -L/nix/store/m4grnb6by1mp1f1xg3y64l0dmc6vab3r-xcb-util-keysyms-0.4.0-dev/lib
  -L/nix/store/y980g80b17clxfpq6xh8lcjkh10n9sw2-xcb-util-keysyms-0.4.0/lib
  -L/nix/store/3rdawm8f5dk2243s7qja7jyhm2vgrhhs-xcb-util-renderutil-0.3.9-dev/lib
  -L/nix/store/kvg0rn34k9lcwb7fpi587dddmj1hja2m-xcb-util-renderutil-0.3.9/lib
  -L/nix/store/h4why5f4vdgfmdnsqdhi6r7ys7ncxssl-xcb-util-wm-0.4.1-dev/lib
  -L/nix/store/87b8qjmdi90hrhrz3iiq6q0rmbhg65xz-xcb-util-wm-0.4.1/lib
  -L/nix/store/c3p2pavk16qs9v3pxhy8zj7qpmcdg713-qtbase-5.9.0/lib
  -L/nix/store/8009ysmc633vzjhg4ygbmw9zhw9g67rg-qtx11extras-5.9.0/lib
  -L/nix/store/lg62hfq1py4vj3z5bx047qkwrdlf9xwd-glibc-2.25/lib
  -L/nix/store/dwnan1p2iqs9g6kkv32x4p1qzwknpb55-gcc-5.4.0-lib/lib
  -L/nix/store/dwnan1p2iqs9g6kkv32x4p1qzwknpb55-gcc-5.4.0-lib/lib
  -L/nix/store/lg62hfq1py4vj3z5bx047qkwrdlf9xwd-glibc-2.25/lib
  -L/nix/store/6bf68cqvdjwmhiz9ils2fz7biw8qvg3p-gcc-wrapper-5.4.0/bin
  -L/nix/store/7lwd7p6qdqmv02bijihnyx3hjdz3rksg-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0
  -L/nix/store/7lwd7p6qdqmv02bijihnyx3hjdz3rksg-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0/../../../../lib64
  -L/nix/store/7lwd7p6qdqmv02bijihnyx3hjdz3rksg-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0/../../..
  -dynamic-linker
  /nix/store/lg62hfq1py4vj3z5bx047qkwrdlf9xwd-glibc-2.25/lib/ld-linux-x86-64.so.2
  --no-undefined
  --fatal-warnings
  --enable-new-dtags
  -soname
  libKF5IdleTime.so.5
  CMakeFiles/KF5IdleTime.dir/logging.cpp.o
  CMakeFiles/KF5IdleTime.dir/kidletime.cpp.o
  CMakeFiles/KF5IdleTime.dir/abstractsystempoller.cpp.o
  CMakeFiles/KF5IdleTime.dir/widgetbasedpoller.cpp.o
  CMakeFiles/KF5IdleTime.dir/KF5IdleTime_autogen/moc_compilation.cpp.o
  -rpath
  :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
  /nix/store/c3p2pavk16qs9v3pxhy8zj7qpmcdg713-qtbase-5.9.0/lib/libQt5Widgets.so.5.9.0
  /nix/store/c3p2pavk16qs9v3pxhy8zj7qpmcdg713-qtbase-5.9.0/lib/libQt5Gui.so.5.9.0
  /nix/store/c3p2pavk16qs9v3pxhy8zj7qpmcdg713-qtbase-5.9.0/lib/libQt5Core.so.5.9.0
  -rpath-link
  /nix/store/z2i9in9xzn88hcj2wabq1zm83y5x4cyy-mesa-noglu-17.1.5/lib
  -rpath
  /nix/store/xvkr0spbyzs1nfc22sraaha6s5vn1vbj-kidletime-5.36.0/lib64
  -rpath
  /nix/store/xvkr0spbyzs1nfc22sraaha6s5vn1vbj-kidletime-5.36.0/lib
  -lstdc++
  -lm
  -lgcc_s
  -lc
  -lgcc_s
  /nix/store/7lwd7p6qdqmv02bijihnyx3hjdz3rksg-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0/crtendS.o
  /nix/store/lg62hfq1py4vj3z5bx047qkwrdlf9xwd-glibc-2.25/lib/crtn.o
extra flags to /nix/store/hbk91shlri5bsd5skfw3xp22f2i5ka65-binutils-2.29/bin/ld:
  -z
  relro
  -z
  now
  -rpath
  /nix/store/lg62hfq1py4vj3z5bx047qkwrdlf9xwd-glibc-2.25/lib
  -rpath
  /nix/store/dwnan1p2iqs9g6kkv32x4p1qzwknpb55-gcc-5.4.0-lib/lib
```

cc @orivej @Ericson2314
