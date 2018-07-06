From: "weatherman2095pro" <weatherman2095pro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: cannot download type_getattro.patch from any mirror (6cndicniv2yhsaiij4fv8ynlfxyxad27-type_getattro.patch.drv)
Date: Fri, 06 Jul 2018 16:00:53 +0000
Message-ID: <43122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43122
X-GitHub-Login: weatherman2095pro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Out of curiosity I decided to attempt to build Wesnoth from scratch. Unexpectedly, it failed on a step related to some `Python` patching. The package is currently non-reproducible.

Failed derivation: 6cndicniv2yhsaiij4fv8ynlfxyxad27-type_getattro.patch.drv

```
installing 'wesnoth-1.14.3'
these derivations will be built:
  /nix/store/1baxjcdw990800g0wxs0bgx2fbyv6yc2-gfortran-7.3.0.drv
  /nix/store/zig7hvxab4y836js18rx5l48skjjz252-gfortran-wrapper-7.3.0.drv
  /nix/store/3kqmfyyp8dir4gws0mv51xzb8asa26l2-openblas-0.3.0.drv
  /nix/store/6cndicniv2yhsaiij4fv8ynlfxyxad27-type_getattro.patch.drv
  /nix/store/gv96gvywp9vybxi407znd8fs1k3gjpvp-python-2.7.15.drv
  /nix/store/cjai77jxa1dbf1mnqwvk3ssshgc2g3cd-hook.drv
  /nix/store/b5hkb8zwwix6iwzpak18cnz7n1v7ix38-python2.7-setuptools-39.0.1.drv
  /nix/store/g7y6lbsqh6fdqa8j53pk26ivvbl8j8ig-python2.7-bootstrapped-pip-10.0.1.drv
  /nix/store/6d7f6wx8anfabjaxl2z596ybpw9l247a-python2.7-coverage-4.5.1.drv
  /nix/store/nfqssabzwnvbpiz4n0r6rgnidi0vhf6q-python2.7-nose-1.3.7.drv
  /nix/store/d7j52r8668033j73zhwl5ggxq97hapy6-python2.7-numpy-1.14.3.drv
  /nix/store/04pcgv411xmc6ms5w427l8rngv4sq42q-boost-1.67_0.drv
  /nix/store/05kxr8fz1az65zs8kp4wlc7w6kiz6f5n-xineramaproto-1.2.1.tar.bz2.drv
  /nix/store/cna0p62gs2r0gh3ql6yl56zvrxjxhw92-libxml2-2.9.8.drv
  /nix/store/q9p0gq5nl2j0mzlx1b47riphm7im44mq-libxslt-1.1.32.drv
  /nix/store/4qhkcxzhsz3jfc1wm66w4lvsjfdm0sj8-fontconfig-2.12.6.drv
  /nix/store/90f4y2rikcf70pnijlzrqzy65n4cjyb3-util-linux-2.32.tar.xz.drv
  /nix/store/aqq0yxdxhz21718viq6f093mqzd3r44d-util-linux-2.32.drv
  /nix/store/5kv31dyk5ib59zb1wvlim4crzq6mnywh-glib-2.56.0.drv
  /nix/store/dx2pbr9x6v2zf7v9v3hjj4q2b38jf2ii-xcb-util-0.4.0.tar.bz2.drv
  /nix/store/y4q15n8ss4fia91wrhr1b4ypcvr34pc8-xcb-proto-1.12.tar.bz2.drv
  /nix/store/j9nj7q4av0kj9bzazfw566ffa2vvd5y2-xcb-proto-1.12.drv
  /nix/store/xzjwkhhs9w88mm3smph3qrl0bqdcyn93-libxcb-1.12.drv
  /nix/store/6ppxzayb2q7z28zgy3lm25hz0z1xaaim-xcb-util-0.4.0.drv
  /nix/store/85jki4ihgcls5mbwprdzgw0n06pxb297-xf86bigfontproto-1.2.0.drv
  /nix/store/5ipibc58y1ahdrpg07fksw107szm4ssv-xtrans-1.3.5.tar.bz2.drv
  /nix/store/grqkm9qpj7viz077w5k3kjpy2kc3vwly-xtrans-1.3.5.drv
  /nix/store/wssdn230lp1mdbr5k2pxgr20hyc63ar7-libX11-1.6.5.drv
  /nix/store/gp9mz8bjd912s0kgs7lnzsx69v06zzby-libXrender-0.9.10.drv
  /nix/store/xpqmwvdmnikssy9zaj1yl0z7sp5gkan5-libXext-1.3.3.drv
  /nix/store/0ml7z43i89hc9nacgz29m6hywhfj0ad5-cairo-1.15.12.drv
  /nix/store/0s0sp7131p2qzz6xq6zcw4g9h23p0yh9-asciidoc-8.6.9.drv
  /nix/store/4a8zn0z5s3ziyidrvkasjj9v542wak2c-libXi-1.7.9.drv
  /nix/store/yxd8imkws1wrkm9avqfxldn2plcxplv2-libICE-1.0.9.drv
  /nix/store/b0944c8i0isigz2qfwsclxindzrxzb90-libSM-1.2.2.drv
  /nix/store/yyw5pvzafbxz98ryjw8m7kg3v368z0fi-xz-5.2.4.drv
  /nix/store/2izjzpnsgh3jh00al3pklcjzj1al0gdp-python3-3.6.5.drv
  /nix/store/rgn4ck19hikgag1i8g8misr51q4jfpra-unbound-1.7.1.tar.gz.drv
  /nix/store/b02kn6aqcyndxhj84ssg6qrsim9iwzam-unbound-1.7.1.drv
  /nix/store/aixj4dqynnad9mfc7wfzk19q8icmrsqr-guile-2.0.13.drv
  /nix/store/wn7cjnmzg71r4l0hy65vndv6vh1ys48p-autogen-5.18.12.drv
  /nix/store/bh68sqj0nd2glxdzbqlcmy3lyq0k4gkd-gnutls-3.6.2.drv
  /nix/store/4d3ddj9fw6ahfyj50iqp93h6z998nl3j-libmicrohttpd-0.9.59.drv
  /nix/store/q60ypiljxhjxwh9acqr1spasqdsd942p-hook.drv
  /nix/store/3gfqpnnqj7dvdjchp7cm52zp95b4dfrs-python3.6-setuptools-39.0.1.drv
  /nix/store/3k43v6rbycmr0i9m7yc2n75z4k46sdi9-python3.6-bootstrapped-pip-10.0.1.drv
  /nix/store/726bc46s3nd6ylkwl5vvjn3lygw6yqjx-python3.6-lxml-4.2.1.drv
  /nix/store/jrjbx39g1pcync4ibz8q88s2ad21g8kn-python3-3.6.5-env.drv
  /nix/store/prxyil44vwn6ckw1adhkjhp6qlm2ipx2-meson-0.46.1.drv
  /nix/store/vwb19wsjg5x240gdy0ayckvwny7phczn-ninja-1.8.2.drv
  /nix/store/s65zhcrdxmzxy1k1q658mn9lg8m2d1q4-systemd-238.drv
  /nix/store/d2lizsanmwlwjhd7skjlagiq6h2jhr17-dbus-1.12.8.drv
  /nix/store/8s859ms1hcr0yh54pinqljm5iad72qr8-libpulseaudio-11.1.drv
  /nix/store/b81gys8i7hrggaqpwlbqnf45svyjla9k-libXcursor-1.1.15.drv
  /nix/store/am0f85kacxazfmvkfkg32cc11nn6hzf2-e2fsprogs-1.44.2.drv
  /nix/store/rdmfknwimwp121wj2rmdjy634gw4gq6s-libarchive-3.3.2.drv
  /nix/store/dqb0r4f3g7jb1ghdak182apk1bhvg1cc-cmake-3.11.2.drv
  /nix/store/avsz82b8brx7brm535b7q4pkx0sr0yvd-doxygen-1.8.14.drv
  /nix/store/f35znw7z4jqlhh250w8jplidwq8r513k-libxkbcommon-0.8.0.drv
  /nix/store/xfca3m3pia4b37qvdcyd4v48myv0vfhh-xineramaproto-1.2.1.drv
  /nix/store/gnxpskakwybrgzmbsw7k13ahsdg5w3fz-libXinerama-1.1.3.drv
  /nix/store/x33z1whmsdipran9nnkfg5hg2b2mxknj-libXrandr-1.5.1.drv
  /nix/store/hhxrgb15x99xv075da72xrgfyvqxg3sb-SDL2-2.0.8.drv
  /nix/store/jvy6fgca65qggj4ybhnbj2xq482ayrsg-scons-3.0.1.drv
  /nix/store/pc190bp5gribgkk6d3iyj11n503x00dc-serf-1.3.9.drv
  /nix/store/h0rc9mp0z2qafz3qii0hg31ky8rv2y8f-subversion-1.9.7.drv
  /nix/store/49v56biqm38mqsgs0hbr0gczl107ksjm-smpeg-r412.drv
  /nix/store/i2r94x1q2fpiw47qpmval12lgx9jlqdy-smpeg2-svn412.drv
  /nix/store/xwh4c29zm18kdk66nzsc7b5kl0f20naa-eigen-3.2.10.drv
  /nix/store/ff78y72b23g75gcf9ywsskn1sqnfww61-libjack2-1.9.12.drv
  /nix/store/vn9avibd64kgj5xpn85v82ij41gzcy6j-fluidsynth-1.1.10.drv
  /nix/store/1brrf1cn1x21k1pbwzy9ch73bylhchvw-SDL2_mixer-2.0.2.drv
  /nix/store/f6pck5py9nb3g2xwrwz3g1kq9zx482l9-libXt-1.1.5.drv
  /nix/store/4k4vmxbbsllgq3pk9i3gfhwyfnkfyzar-libXpm-3.5.12.drv
  /nix/store/2jcnc3baw4xwjcayfcippcjfh3xsry48-SDL2_image-2.0.3.drv
  /nix/store/57zfyl0xdgr3242m19pq7vgwh6r5dgcx-SDL2_ttf-2.0.14.drv
  /nix/store/d0bqzplrj4571y3cxjjk8k5cr660231f-SDL2_net-2.0.1.drv
  /nix/store/sl98z7aid40qnznihj2jip4dp6s9myfy-fribidi-1.0.4.drv
  /nix/store/gi8qmrpp44mbvfbwc814kz0dm4c4c5ij-libXft-2.3.2.drv
  /nix/store/jp6n54g8frf4g0h9wjamb4wps77nk9nn-harfbuzz-1.7.6.drv
  /nix/store/jwcdb7qpmcjh81lsar1g829c1lf3d2rc-absolute_gir_path.patch.drv
  /nix/store/yqif2kz6n59ljjhz1174q39sz1f36gz2-gobject-introspection-1.56.0.drv
  /nix/store/ywbawg4lbzx89z2kzpmjngw7619k2k5d-pango-1.40.14.drv
  /nix/store/9lxjsxvqab1x6121hgdbqlm4mfcjac2r-wesnoth-1.14.3.drv
building '/nix/store/6cndicniv2yhsaiij4fv8ynlfxyxad27-type_getattro.patch.drv'...
building '/nix/store/85jki4ihgcls5mbwprdzgw0n06pxb297-xf86bigfontproto-1.2.0.drv'...
building '/nix/store/1baxjcdw990800g0wxs0bgx2fbyv6yc2-gfortran-7.3.0.drv'...
building '/nix/store/dx2pbr9x6v2zf7v9v3hjj4q2b38jf2ii-xcb-util-0.4.0.tar.bz2.drv'...
unpacking sources
unpacking source archive /nix/store/55538yli04jdvpp37c5lvgv89958m8nq-xf86bigfontproto-1.2.0.tar.bz2
source root is xf86bigfontproto-1.2.0
setting SOURCE_DATE_EPOCH to timestamp 1251331275 of file xf86bigfontproto-1.2.0/ChangeLog
patching sources
configuring
configure flags: --prefix=/nix/store/nhwqpn6nmvvysg43jh37spzid9m0d9vf-xf86bigfontproto-1.2.0
checking for a BSD-compatible install... /nix/store/6vi2j0q737v63i129x888g81iwmnrj2l-coreutils-8.29/bin/install -c
$CPATH is `/nix/store/8ikswbw1iys4qdlslxxh1npd2jpm3c4s-zlib-1.2.11-dev/include'
$LIBRARY_PATH is `/nix/store/i8pq6i4i2pwjbz7jh3mnv4fvar6095xv-zlib-1.2.11/lib'
unpacking sources
unpacking source archive /nix/store/m16cs9a00znx11mqfbkmk5f3i7gyn1ca-gcc-7.3.0.tar.xz

trying https://github.com/python/cpython/pull/6118/commits/8c6da2d7e7e719c40fb539b7f7cb7583cccc5527.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://tarballs.nixos.org/sha256/1sahmrgbpyki4bb72hxym0zvxwnycmswsxiisgqlln9vrdlr9r26
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/6vi2j0q737v63i129x888g81iwmnrj2l-coreutils-8.29/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
configure: creating ./config.status
config.status: creating Makefile
config.status: creating xf86bigfontproto.pc
building
build flags: -j4 -l4 SHELL=/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash
make: Nothing to be done for 'all'.
installing
install flags: SHELL=/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash appdefaultdir=/nix/store/nhwqpn6nmvvysg43jh37spzid9m0d9vf-xf86bigfontproto-1.2.0/share/X11/app-defaults install
make[1]: Entering directory '/tmp/nix-build-xf86bigfontproto-1.2.0.drv-0/xf86bigfontproto-1.2.0'
make[1]: Nothing to be done for 'install-exec-am'.
test -z "/nix/store/nhwqpn6nmvvysg43jh37spzid9m0d9vf-xf86bigfontproto-1.2.0/lib/pkgconfig" || /nix/store/6vi2j0q737v63i129x888g81iwmnrj2l-coreutils-8.29/bin/mkdir -p "/nix/store/nhwqpn6nmvvysg43jh37spzid9m0d9vf-xf86bigfontproto-1.2.0/lib/pkgconfig"
 /nix/store/6vi2j0q737v63i129x888g81iwmnrj2l-coreutils-8.29/bin/install -c -m 644 xf86bigfontproto.pc '/nix/store/nhwqpn6nmvvysg43jh37spzid9m0d9vf-xf86bigfontproto-1.2.0/lib/pkgconfig'
test -z "/nix/store/nhwqpn6nmvvysg43jh37spzid9m0d9vf-xf86bigfontproto-1.2.0/include/X11/extensions" || /nix/store/6vi2j0q737v63i129x888g81iwmnrj2l-coreutils-8.29/bin/mkdir -p "/nix/store/nhwqpn6nmvvysg43jh37spzid9m0d9vf-xf86bigfontproto-1.2.0/include/X11/extensions"
 /nix/store/6vi2j0q737v63i129x888g81iwmnrj2l-coreutils-8.29/bin/install -c -m 644 xf86bigfont.h xf86bigfproto.h xf86bigfstr.h '/nix/store/nhwqpn6nmvvysg43jh37spzid9m0d9vf-xf86bigfontproto-1.2.0/include/X11/extensions'
make[1]: Leaving directory '/tmp/nix-build-xf86bigfontproto-1.2.0.drv-0/xf86bigfontproto-1.2.0'
propagating requisites 
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nhwqpn6nmvvysg43jh37spzid9m0d9vf-xf86bigfontproto-1.2.0
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nhwqpn6nmvvysg43jh37spzid9m0d9vf-xf86bigfontproto-1.2.0/lib 
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
patching script interpreter paths in /nix/store/nhwqpn6nmvvysg43jh37spzid9m0d9vf-xf86bigfontproto-1.2.0
checking for references to /tmp/nix-build-xf86bigfontproto-1.2.0.drv-0 in /nix/store/nhwqpn6nmvvysg43jh37spzid9m0d9vf-xf86bigfontproto-1.2.0...
building '/nix/store/aixj4dqynnad9mfc7wfzk19q8icmrsqr-guile-2.0.13.drv'...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 406 Not Acceptable
error: cannot download type_getattro.patch from any mirror
builder for '/nix/store/6cndicniv2yhsaiij4fv8ynlfxyxad27-type_getattro.patch.drv' failed with exit code 1
cannot build derivation '/nix/store/gv96gvywp9vybxi407znd8fs1k3gjpvp-python-2.7.15.drv': 1 dependencies couldn't be built
building '/nix/store/rgn4ck19hikgag1i8g8misr51q4jfpra-unbound-1.7.1.tar.gz.drv'...
building '/nix/store/90f4y2rikcf70pnijlzrqzy65n4cjyb3-util-linux-2.32.tar.xz.drv'...
cannot build derivation '/nix/store/04pcgv411xmc6ms5w427l8rngv4sq42q-boost-1.67_0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/avsz82b8brx7brm535b7q4pkx0sr0yvd-doxygen-1.8.14.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5kv31dyk5ib59zb1wvlim4crzq6mnywh-glib-2.56.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yqif2kz6n59ljjhz1174q39sz1f36gz2-gobject-introspection-1.56.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ff78y72b23g75gcf9ywsskn1sqnfww61-libjack2-1.9.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xzjwkhhs9w88mm3smph3qrl0bqdcyn93-libxcb-1.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cna0p62gs2r0gh3ql6yl56zvrxjxhw92-libxml2-2.9.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q9p0gq5nl2j0mzlx1b47riphm7im44mq-libxslt-1.1.32.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vwb19wsjg5x240gdy0ayckvwny7phczn-ninja-1.8.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jvy6fgca65qggj4ybhnbj2xq482ayrsg-scons-3.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9lxjsxvqab1x6121hgdbqlm4mfcjac2r-wesnoth-1.14.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9lxjsxvqab1x6121hgdbqlm4mfcjac2r-wesnoth-1.14.3.drv' failed

```

### Steps to reproduce
Run in bash shell:
 `nix-env -j$(nproc) --cores $(nproc) --option binary-caches "" -i wesnoth &> /tmp/nix.log`

In my case `$(nproc)` evals to `4`

For the exact same error log, re-run it after the first time.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.0-6-amd64, Debian GNU/Linux, 9 (stretch)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(name): `"nixpkgs-18.09pre143801.5ac6ab091a4"`
 - nixpkgs: `/home/name/.nix-defexpr/channels/nixpkgs`
```

(Username was redacted to `name`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43122
