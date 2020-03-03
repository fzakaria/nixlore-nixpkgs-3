From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Tue, 03 Mar 2020 20:26:31 +0000
Message-ID: <80812.c594151440@nixpkgs.nixlore.dev>
In-Reply-To: <80812@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#issuecomment-594151440
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always thought that the difference between `buildInputs` and `nativeBuildInputs` is as between runtime dependencies and build only dependencies (`makedepends`). I'm using NixOS for a long time and I think I got finally a little bit better understanding of I dependencies in Nixpkgs.. I still get lost though when reading https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies .

@erikarvstedt I know you won't completely agree with me about this but I'd like to ask you anyway perhaps only for the sake of me learning: Say I have several binaries in `./result/bin/*`. I can run:
```
$ ldd ./result/bin/*
```
Which gives:
```
./result/bin/connmanctl:
	linux-vdso.so.1 (0x00007ffffdd1a000)
	libdbus-1.so.3 => /nix/store/srvy3fwc6655kq9a274dfaw8iczna9b9-dbus-1.12.16-lib/lib/libdbus-1.so.3 (0x00007fb48c3e5000)
	libglib-2.0.so.0 => /nix/store/vwvjrh97byihk40gwl26f0lnb3w405cv-glib-2.62.4/lib/libglib-2.0.so.0 (0x00007fb48c2be000)
	libreadline.so.6 => /nix/store/j0hlpbcs6j3phqxsv09wjrvwxv17lg50-readline-6.3p08/lib/libreadline.so.6 (0x00007fb48c274000)
	libdl.so.2 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/libdl.so.2 (0x00007fb48c26f000)
	libc.so.6 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/libc.so.6 (0x00007fb48c0b0000)
	libpthread.so.0 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/libpthread.so.0 (0x00007fb48c08d000)
	libsystemd.so.0 => /nix/store/2n66ha7fnk87jr0yq6ihnl8czwa7iknw-systemd-243.4-lib/lib/libsystemd.so.0 (0x00007fb48bfd1000)
	libpcre.so.1 => /nix/store/b5sam900j8278388zwirpwap5gw8m4l4-pcre-8.43/lib/libpcre.so.1 (0x00007fb48bf5e000)
	libncursesw.so.6 => /nix/store/7yjv8l75a8b1x3vmmnbsdwd5b0gzngga-ncurses-6.1-20190112/lib/libncursesw.so.6 (0x00007fb48beed000)
	/nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/ld-linux-x86-64.so.2 => /nix/store/y9zg6ryffgc5c9y67fcmfdkyyiivjzpj-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007fb48c43b000)
	librt.so.1 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/librt.so.1 (0x00007fb48bee1000)
	liblzma.so.5 => /nix/store/yvsjlr772hagwpdwg9qlsfpdf68wyjmg-xz-5.2.4/lib/liblzma.so.5 (0x00007fb48beb7000)
	liblz4.so.1 => /nix/store/5handm3cwbix8zys1llznzdcxpxwj06i-lz4-1.9.1/lib/liblz4.so.1 (0x00007fb48be84000)
	libcap.so.2 => /nix/store/3yc4gjawd1w9gvp1539li3lil2icdzdz-libcap-2.27-lib/lib/libcap.so.2 (0x00007fb48be7d000)
	libgcrypt.so.20 => /nix/store/7wjbixabz2vq6kp0wfp64djg6bcb0x5r-libgcrypt-1.8.5/lib/libgcrypt.so.20 (0x00007fb48bd5e000)
	libgpg-error.so.0 => /nix/store/zzipnaayyzfvga0q3c70y861d58gdjc0-libgpg-error-1.36/lib/libgpg-error.so.0 (0x00007fb48bd38000)
./result/bin/connmand:
	linux-vdso.so.1 (0x00007ffe0617c000)
	libglib-2.0.so.0 => /nix/store/vwvjrh97byihk40gwl26f0lnb3w405cv-glib-2.62.4/lib/libglib-2.0.so.0 (0x00007f79f65da000)
	libdbus-1.so.3 => /nix/store/srvy3fwc6655kq9a274dfaw8iczna9b9-dbus-1.12.16-lib/lib/libdbus-1.so.3 (0x00007f79f6586000)
	libgnutls.so.30 => /nix/store/5sn08v4z5agv2k659szh95c8nklrcb61-gnutls-3.6.12/lib/libgnutls.so.30 (0x00007f79f63ac000)
	libresolv.so.2 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/libresolv.so.2 (0x00007f79f6393000)
	libdl.so.2 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/libdl.so.2 (0x00007f79f638e000)
	librt.so.1 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/librt.so.1 (0x00007f79f6382000)
	libxtables.so.12 => /nix/store/7jcgvxhmicwbvl4jw78l4q939f8596ax-iptables-1.8.4/lib/libxtables.so.12 (0x00007f79f636f000)
	libc.so.6 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/libc.so.6 (0x00007f79f61b0000)
	libpcre.so.1 => /nix/store/b5sam900j8278388zwirpwap5gw8m4l4-pcre-8.43/lib/libpcre.so.1 (0x00007f79f613d000)
	libpthread.so.0 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/libpthread.so.0 (0x00007f79f611c000)
	libsystemd.so.0 => /nix/store/2n66ha7fnk87jr0yq6ihnl8czwa7iknw-systemd-243.4-lib/lib/libsystemd.so.0 (0x00007f79f605e000)
	libp11-kit.so.0 => /nix/store/w02i4w7r4hpycmyryh7xr6aa6l3v1dsb-p11-kit-0.23.19/lib/libp11-kit.so.0 (0x00007f79f5f2d000)
	libunistring.so.2 => /nix/store/mxaxvp33wg9sim8qh2kkw041v492bvxj-libunistring-0.9.10/lib/libunistring.so.2 (0x00007f79f5daa000)
	libtasn1.so.6 => /nix/store/kzmdmkpp960v5d1czbwzzj2zzxrg4wxl-libtasn1-4.16.0/lib/libtasn1.so.6 (0x00007f79f5d94000)
	libnettle.so.7 => /nix/store/g3s0wk5b0d7hcy5xlw7x0fmyfdf5yxy2-nettle-3.5.1/lib/libnettle.so.7 (0x00007f79f5d57000)
	libhogweed.so.5 => /nix/store/g3s0wk5b0d7hcy5xlw7x0fmyfdf5yxy2-nettle-3.5.1/lib/libhogweed.so.5 (0x00007f79f5d1c000)
	libgmp.so.10 => /nix/store/r05vk4zq34sps98izq4v4n9h7m1a6wgx-gmp-6.2.0/lib/libgmp.so.10 (0x00007f79f5c7a000)
	/nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/ld-linux-x86-64.so.2 => /nix/store/y9zg6ryffgc5c9y67fcmfdkyyiivjzpj-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f79f6703000)
	libpcap.so.1 => /nix/store/1prpyz7vis4wwakqzabca3qpsk6yvb4r-libpcap-1.9.1/lib/libpcap.so.1 (0x00007f79f5c30000)
	libmnl.so.0 => /nix/store/p6mzr73njz01989c685ci346ldmglm5z-libmnl-1.0.4/lib/libmnl.so.0 (0x00007f79f5c28000)
	libnftnl.so.11 => /nix/store/r1f53qxf42mqxfad9sbffibxr0irqdlz-libnftnl-1.1.5/lib/libnftnl.so.11 (0x00007f79f5bf5000)
	liblzma.so.5 => /nix/store/yvsjlr772hagwpdwg9qlsfpdf68wyjmg-xz-5.2.4/lib/liblzma.so.5 (0x00007f79f5bcb000)
	liblz4.so.1 => /nix/store/5handm3cwbix8zys1llznzdcxpxwj06i-lz4-1.9.1/lib/liblz4.so.1 (0x00007f79f5b98000)
	libcap.so.2 => /nix/store/3yc4gjawd1w9gvp1539li3lil2icdzdz-libcap-2.27-lib/lib/libcap.so.2 (0x00007f79f5b91000)
	libgcrypt.so.20 => /nix/store/7wjbixabz2vq6kp0wfp64djg6bcb0x5r-libgcrypt-1.8.5/lib/libgcrypt.so.20 (0x00007f79f5a70000)
	libffi.so.7 => /nix/store/phwyg24nm8z4r91iyrhmdfljxpw1ihd5-libffi-3.3/lib/../lib64/libffi.so.7 (0x00007f79f5a63000)
	libgpg-error.so.0 => /nix/store/zzipnaayyzfvga0q3c70y861d58gdjc0-libgpg-error-1.36/lib/libgpg-error.so.0 (0x00007f79f5a3f000)
./result/bin/connmand-wait-online:
	linux-vdso.so.1 (0x00007ffc367bc000)
	libglib-2.0.so.0 => /nix/store/vwvjrh97byihk40gwl26f0lnb3w405cv-glib-2.62.4/lib/libglib-2.0.so.0 (0x00007f04d9133000)
	libdbus-1.so.3 => /nix/store/srvy3fwc6655kq9a274dfaw8iczna9b9-dbus-1.12.16-lib/lib/libdbus-1.so.3 (0x00007f04d90df000)
	libc.so.6 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/libc.so.6 (0x00007f04d8f20000)
	libpcre.so.1 => /nix/store/b5sam900j8278388zwirpwap5gw8m4l4-pcre-8.43/lib/libpcre.so.1 (0x00007f04d8ead000)
	libpthread.so.0 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/libpthread.so.0 (0x00007f04d8e8c000)
	libsystemd.so.0 => /nix/store/2n66ha7fnk87jr0yq6ihnl8czwa7iknw-systemd-243.4-lib/lib/libsystemd.so.0 (0x00007f04d8dce000)
	/nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/ld-linux-x86-64.so.2 => /nix/store/y9zg6ryffgc5c9y67fcmfdkyyiivjzpj-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f04d925c000)
	librt.so.1 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/librt.so.1 (0x00007f04d8dc4000)
	liblzma.so.5 => /nix/store/yvsjlr772hagwpdwg9qlsfpdf68wyjmg-xz-5.2.4/lib/liblzma.so.5 (0x00007f04d8d9a000)
	liblz4.so.1 => /nix/store/5handm3cwbix8zys1llznzdcxpxwj06i-lz4-1.9.1/lib/liblz4.so.1 (0x00007f04d8d67000)
	libcap.so.2 => /nix/store/3yc4gjawd1w9gvp1539li3lil2icdzdz-libcap-2.27-lib/lib/libcap.so.2 (0x00007f04d8d5e000)
	libgcrypt.so.20 => /nix/store/7wjbixabz2vq6kp0wfp64djg6bcb0x5r-libgcrypt-1.8.5/lib/libgcrypt.so.20 (0x00007f04d8c3f000)
	libgpg-error.so.0 => /nix/store/zzipnaayyzfvga0q3c70y861d58gdjc0-libgpg-error-1.36/lib/libgpg-error.so.0 (0x00007f04d8c1b000)
./result/bin/connman-vpnd:
	linux-vdso.so.1 (0x00007ffdff9e8000)
	libglib-2.0.so.0 => /nix/store/vwvjrh97byihk40gwl26f0lnb3w405cv-glib-2.62.4/lib/libglib-2.0.so.0 (0x00007f928de62000)
	libdbus-1.so.3 => /nix/store/srvy3fwc6655kq9a274dfaw8iczna9b9-dbus-1.12.16-lib/lib/libdbus-1.so.3 (0x00007f928de0e000)
	libgnutls.so.30 => /nix/store/5sn08v4z5agv2k659szh95c8nklrcb61-gnutls-3.6.12/lib/libgnutls.so.30 (0x00007f928dc34000)
	libresolv.so.2 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/libresolv.so.2 (0x00007f928dc1b000)
	libdl.so.2 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/libdl.so.2 (0x00007f928dc16000)
	libc.so.6 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/libc.so.6 (0x00007f928da55000)
	libpcre.so.1 => /nix/store/b5sam900j8278388zwirpwap5gw8m4l4-pcre-8.43/lib/libpcre.so.1 (0x00007f928d9e2000)
	libpthread.so.0 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/libpthread.so.0 (0x00007f928d9c1000)
	libsystemd.so.0 => /nix/store/2n66ha7fnk87jr0yq6ihnl8czwa7iknw-systemd-243.4-lib/lib/libsystemd.so.0 (0x00007f928d905000)
	libp11-kit.so.0 => /nix/store/w02i4w7r4hpycmyryh7xr6aa6l3v1dsb-p11-kit-0.23.19/lib/libp11-kit.so.0 (0x00007f928d7d2000)
	libunistring.so.2 => /nix/store/mxaxvp33wg9sim8qh2kkw041v492bvxj-libunistring-0.9.10/lib/libunistring.so.2 (0x00007f928d64f000)
	libtasn1.so.6 => /nix/store/kzmdmkpp960v5d1czbwzzj2zzxrg4wxl-libtasn1-4.16.0/lib/libtasn1.so.6 (0x00007f928d639000)
	libnettle.so.7 => /nix/store/g3s0wk5b0d7hcy5xlw7x0fmyfdf5yxy2-nettle-3.5.1/lib/libnettle.so.7 (0x00007f928d5fe000)
	libhogweed.so.5 => /nix/store/g3s0wk5b0d7hcy5xlw7x0fmyfdf5yxy2-nettle-3.5.1/lib/libhogweed.so.5 (0x00007f928d5c3000)
	libgmp.so.10 => /nix/store/r05vk4zq34sps98izq4v4n9h7m1a6wgx-gmp-6.2.0/lib/libgmp.so.10 (0x00007f928d51f000)
	/nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/ld-linux-x86-64.so.2 => /nix/store/y9zg6ryffgc5c9y67fcmfdkyyiivjzpj-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f928df8b000)
	librt.so.1 => /nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib/librt.so.1 (0x00007f928d515000)
	liblzma.so.5 => /nix/store/yvsjlr772hagwpdwg9qlsfpdf68wyjmg-xz-5.2.4/lib/liblzma.so.5 (0x00007f928d4eb000)
	liblz4.so.1 => /nix/store/5handm3cwbix8zys1llznzdcxpxwj06i-lz4-1.9.1/lib/liblz4.so.1 (0x00007f928d4b8000)
	libcap.so.2 => /nix/store/3yc4gjawd1w9gvp1539li3lil2icdzdz-libcap-2.27-lib/lib/libcap.so.2 (0x00007f928d4af000)
	libgcrypt.so.20 => /nix/store/7wjbixabz2vq6kp0wfp64djg6bcb0x5r-libgcrypt-1.8.5/lib/libgcrypt.so.20 (0x00007f928d390000)
	libffi.so.7 => /nix/store/phwyg24nm8z4r91iyrhmdfljxpw1ihd5-libffi-3.3/lib/../lib64/libffi.so.7 (0x00007f928d383000)
	libgpg-error.so.0 => /nix/store/zzipnaayyzfvga0q3c70y861d58gdjc0-libgpg-error-1.36/lib/libgpg-error.so.0 (0x00007f928d35f000)
```
This gives a view of the actual runtime dependencies. As for an executable there calling (e.g) openvpn or a like, we can't ever know that by looking at `ldd`'s output so let's ignore this scenario for the sake of simplicity.

In comparison to `ldd`'s output, this is the output of `nix-store -q --references $(nix-build -A connmanFull)`:
```
/nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30
/nix/store/00rilbj1qjpr8kzi7rasmsiw9v1czrd6-vpnc-0.5.3-post-r550
/nix/store/5sn08v4z5agv2k659szh95c8nklrcb61-gnutls-3.6.12
/nix/store/p6mzr73njz01989c685ci346ldmglm5z-libmnl-1.0.4
/nix/store/7jcgvxhmicwbvl4jw78l4q939f8596ax-iptables-1.8.4
/nix/store/injg047z5jv8ng0yxa8ds54nfrhhs5g7-ppp-2.4.7
/nix/store/80nkg3kcivbkavb9nxpf7pfd7vhnxvgp-pptp-1.10.0
/nix/store/bmqdvxbsc6zncmbjw8lf82wsmm6jc579-openvpn-2.4.7
/nix/store/j0hlpbcs6j3phqxsv09wjrvwxv17lg50-readline-6.3p08
/nix/store/rvf426ps2bai9fcghdnn0lxc2j7dq1gi-openconnect-8.05
/nix/store/srvy3fwc6655kq9a274dfaw8iczna9b9-dbus-1.12.16-lib
/nix/store/vwvjrh97byihk40gwl26f0lnb3w405cv-glib-2.62.4
/nix/store/wgd0b14rjh59c75rmv35gxma8kghlmxp-connman-1.38
```
Say I would like to remove the reference to ppp, openvpn, vpnc and openconnect. How should I construct the inputs in such a way that they will only be used in build time, but wouldn't be strictly required for running?
