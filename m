From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Tue, 21 Feb 2017 06:59:32 +0000
Message-ID: <23026.c281261129@nixpkgs.nixlore.dev>
In-Reply-To: <23026@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#issuecomment-281261129
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a few changes that make the installer tests get farther, but I'm still noticing some weirdness that I haven't figured out yet. I successfully install NixOS and then fail [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/installer.nix#L132), on `nixos-rebuild switch` on the built machine, because it can't hit the internet and appears to be missing some build dependencies to rebuild.
```
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/nix-cache-info’ (Curl error 6)
machine# these derivations will be built:
machine#   /nix/store/1lfgp13jfn183vpb01ib009iminy68w8-xz-5.2.2.tar.bz2.drv
machine#   /nix/store/9a07qfy74aap61kvn2gwyw2i6gq82hdn-bootstrap-tools.tar.xz.drv
machine#   /nix/store/d5kl9r7v9a8hkccyrfachyqw2a37d5dp-busybox.drv
machine#   /nix/store/jkwjgpjzk2x8bsc38vhwvkkz7hd97gkg-bootstrap-tools.drv
machine#   /nix/store/2rggcvlx8dr6jmbpjrjjbd6lbzw0a9zq-stdenv-linux-boot.drv
machine#   /nix/store/9v0pyazk4d36bh2q3x3yslzrqizlypz9-binutils-2.27.tar.bz2.drv
machine#   /nix/store/whpn4xwnvhbcb921gn327z5ia0lranzn-bootstrap-glibc.drv
machine#   /nix/store/584q03x4rmb0xkh70xf8zd2vcy1bzdxj-bootstrap-gcc-wrapper.drv
machine#   /nix/store/if1la35hs9xrzr87rwr3l37dkn5z2hrl-stdenv-linux-boot.drv
machine#   /nix/store/0jk4wzg11sa6cqyw8g7w5lb35axji969-bison-3.0.4.tar.gz.drv
machine#   /nix/store/msyjjsa94dwb4fpgr7bz5hb8iyv1b69m-perl-5.22.2.tar.gz.drv
machine#   /nix/store/lmikn95hbyv1nq8rgq5l389ynpy4j4hh-perl-5.22.2.drv
machine#   /nix/store/qbg663xar2lvp8fgiv45dil429vmjhka-m4-1.4.18.tar.bz2.drv
machine#   /nix/store/vfj4lsk2789f1bqvvb6p6kawf3w217pc-gnum4-1.4.18.drv
machine#   /nix/store/nv9lfpqnc7x2rjhjw7wq66kfrm48rjlg-bison-3.0.4.drv
machine#   /nix/store/wnz60v3mvzqnxdf8jvpj9imxliqf3d3z-zlib-1.2.11.tar.gz.drv
machine#   /nix/store/yflvx1wh9cjy0f7pv5g7413109xmyffz-zlib-1.2.11.drv
machine#   /nix/store/lyfmkmpp2dvz1rg37kbiihz7z9snv0f1-binutils-2.27.drv
machine#   /nix/store/ng11v2xfm747cyinnc5jxpx73nlv24cv-glibc-2.24.tar.gz.drv
machine#   /nix/store/gg4aprv1apwqjszqyl5ikb96xhc46nrc-bootstrap-gcc-wrapper.drv
machine#   /nix/store/wr99dvzilk56dwiw9g7fv7v6flqldjy2-stdenv-linux-boot.drv
machine#   /nix/store/ya8fvzagm3iv4vym8p86fxf3ghsqdbkd-linux-4.4.10.tar.xz.drv
machine#   /nix/store/s3vbfcw1cqc5jncmkflmfa4v47v7d41a-linux-headers-4.4.10.drv
machine#   /nix/store/n20xrh5s3zk5sdq7h4jj60z0r0v69l5y-glibc-2.24.drv
machine#   /nix/store/2xbwfb52c9ifrfk6h1iqry360awbcz0n-bootstrap-gcc-wrapper.drv
machine#   /nix/store/cbv0pbv41zi58w0gamwqg6apff18b8yw-patchelf-0.9.tar.bz2.drv
machine#   /nix/store/b9xnr59rs8ffqdii8yh2jmldca0va1kd-patchelf-0.9.drv
machine#   /nix/store/vsrhhza557w6ji9w81z1xfd9pnxq1x8c-paxctl-0.9.tar.gz.drv
machine#   /nix/store/jdvvmxc5nyyvqs1p4g2cx3g89za3b54r-paxctl-0.9.drv
machine#   /nix/store/xa13ssgxmpb448ysbp6jpv9w9578b4yv-stdenv-linux-boot.drv
machine#   /nix/store/6lx8d3yfq6ckjmp180p928pwcszawsjm-xz-5.2.2.drv
machine#   /nix/store/pb2510i8mylgwslh0yb3x32b132f6vhf-gettext-0.19.8.tar.gz.drv
machine#   /nix/store/0a873a7aw2cny37r253vraac1pr0qxv4-gettext-0.19.8.drv
machine#   /nix/store/1arn4rhjxgwxfnah66vqnmwldp0vcgry-libelf-0.8.13.tar.gz.drv
machine#   /nix/store/8hwq087hb244zzg0aj4rf60vkjiyl0pg-make-4.2.1.tar.bz2.drv
machine#   /nix/store/34i4zfc3advw6a6kjx2bmrfycyvrv4wc-libelf-0.8.13.drv
machine#   /nix/store/kmirmhxw429d0qnyb6g0mkvfnn7fxgk2-which-2.21.tar.gz.drv
machine#   /nix/store/9pj6ksycmfn3f2j352fl521v0knazxh4-which-2.21.drv
machine#   /nix/store/czh06mhrvyry9iv2m8kc9i2d6isaykif-zlib-1.2.11.drv
machine#   /nix/store/r29bqz3f94qvczlh453db1d4fd6rhqld-texinfo-6.3.tar.xz.drv
machine#   /nix/store/hns594qk3ah3rynsjisxxs5i430wqklr-texinfo-6.3.drv
machine#   /nix/store/990piqwwf6sigdx6bvk07vlcmvcn1c27-mpc-1.0.3.tar.gz.drv
machine#   /nix/store/5nrb9rc65gjpy98ppic6m6imfwi7dlgl-gmp-6.1.1.tar.bz2.drv
machine#   /nix/store/mwsm9970prcyjc0n7pwzqz3pm8c6hyib-gmp-6.1.1.drv
machine#   /nix/store/nbd14rg37xizix6hjjz9y6f0np9l76bc-mpfr-3.1.3.tar.bz2.drv
machine#   /nix/store/zy92zssjzqhpibm02fbw6vn73svl2fyn-mpfr-3.1.3.drv
machine#   /nix/store/jb2riy0py5wdvwg8xi0i9s444hhydr3i-libmpc-1.0.3.drv
machine#   /nix/store/ncvpy15854bmmh4jpgcz304w1c27mc83-gcc-5.4.0.tar.bz2.drv
machine#   /nix/store/pb3p5akfd6qnx44mv05w9qk6v1axb66d-isl-0.14.1.tar.xz.drv
machine#   /nix/store/szvv8jjcnasqzx2z14nlg04xw909g9mx-isl-0.14.1.drv
machine#   /nix/store/vv4ikfk1hk5n29yz9q658162ix5483jp-gcc-5.4.0.drv
machine#   /nix/store/3lasd081kr10ax9dya8kqrsj8z3gca0n-gcc-wrapper-5.4.0.drv
machine#   /nix/store/hk6b9vwwn9fb3rvf8lx8c6i72146lq0h-stdenv-linux-boot.drv
machine#   /nix/store/53hb333pdsrzqyfy2yjp14n9xb93rg39-gnumake-4.2.1.drv
machine#   /nix/store/944cg60y38c00js3hsx3f4vbhp5q0n07-paxctl-0.9.drv
machine#   /nix/store/gm4y5ldqzk7z1syb7v7brviq15jnfa70-patchelf-0.9.drv
machine#   /nix/store/pbpan36lq46am4jrhxvqbk9il01l9idp-stdenv.drv
machine#   /nix/store/7mq4f9jx7lhs6q9zi525lvaqfz1b17ix-grub-config.xml.drv
machine#   /nix/store/2kyc6h9gidd2pdff314jnsz0cc5mknlm-install-grub.sh.drv
machine#   /nix/store/6hwmsjg8jplyv5fqji11izavqczgripx-stage-2-init.sh.drv
machine#   /nix/store/7c81n3151pfav1h3zllyxr9y68dpmxf7-nixos-system-nixos-17.03.git.d9d1eb5.drv
machine# building path(s) ‘/nix/store/420qx5p8cc7w4jakspms2c73430xwnyn-make-4.2.1.tar.bz2’
machine# downloading ‘http://ftpmirror.gnu.org/make/make-4.2.1.tar.bz2’... 
machine# error: unable to download ‘http://ftpmirror.gnu.org/make/make-4.2.1.tar.bz2’: Couldn't resolve host name (6)
machine# builder for ‘/nix/store/8hwq087hb244zzg0aj4rf60vkjiyl0pg-make-4.2.1.tar.bz2.drv’ failed with exit code 1
machine# building path(s) ‘/nix/store/rxf5acfv3r1w5ax06dsffsnz5hxrr294-binutils-2.27.tar.bz2’
machine# cannot build derivation ‘/nix/store/53hb333pdsrzqyfy2yjp14n9xb93rg39-gnumake-4.2.1.drv’: 1 dependencies couldn't be built
machine# cannot build derivation ‘/nix/store/pbpan36lq46am4jrhxvqbk9il01l9idp-stdenv.drv’: 1 dependencies couldn't be built
machine# cannot build derivation ‘/nix/store/7c81n3151pfav1h3zllyxr9y68dpmxf7-nixos-system-nixos-17.03.git.d9d1eb5.drv’: 1 dependencies couldn't be built
machine# error: build of ‘/nix/store/7c81n3151pfav1h3zllyxr9y68dpmxf7-nixos-system-nixos-17.03.git.d9d1eb5.drv’ failed
```
I've been studying the current `nixos-install` logic to figure out how it manages to get build-time dependencies into its closure but can't see anything obvious that would do it, yet it works. One thing you'll notice is that I threw `$machine->succeed("nix-build '<nixpkgs/nixos>' -A system >&2");` into the test script right before we edit `configuration.nix` and it does no rebuilding, so the channel configuration appears to be fine. It's only when the test modifies `configuration.nix` and forces it to rebuild some basic stuff that everything falls apart. Normally I'd check `system.extraDependencies`, but given that the test worked before this PR, it's obviously something I'm doing wrong. Does anyone know how the build tools for `nixos-rebuild switch` end up in the store normally?

P.S: please excuse the messy PR right now; I'm trying to post my current state to aid in debugging, and will obviously clean up and improve things (like e.g., the `if true`) once I get it all working smoothly.
