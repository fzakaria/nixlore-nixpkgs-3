From: "jackrsteiner" <jackrsteiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: json-glib-1.2.0 not installing on Darwin
Date: Wed, 13 Jul 2016 04:03:19 +0000
Message-ID: <16615.c232251043@nixpkgs.nixlore.dev>
In-Reply-To: <16615@nixpkgs.nixlore.dev>
References: <16615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16615#issuecomment-232251043
X-GitHub-Login: jackrsteiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm now actually testing the new expression I was asked to. It fails, but in a new way. Don't know if this is useful at all.

```
$ nix-env -f ~/Downloads/nixpkgs-994c845405c7f2cae01a89125b8781f66e6b83fa -i json-glib
replacing old ‘json-glib-1.2.0’
installing ‘json-glib-1.2.0’
these derivations will be built:
  /nix/store/2jp5m53957lir7a42881qhx46j465pxa-xnu-osx-10.9.5.drv
  /nix/store/xkzpb85yk88q35cfjyyyx05snq87sy17-IOKit-osx-10.10.5.drv
  /nix/store/30p9gxdmmb1fa1mrczndqqcr14bhyn27-configd-osx-10.8.5.drv
  /nix/store/0gp4y5pmrb5548f3h2n0gx8wwibkkcq6-libresolv-osx-10.10.5.drv
  /nix/store/0ssg98k6v1zzsg2vcw1ppwf9jipmgbzx-python-2.7.11.drv
  /nix/store/y2c8kyk21p0yv594xr07x1mk46lcf1as-libxml2-2.9.4.drv
  /nix/store/hz0lm64i51nnb4d1f297ma4jcvsa1ys7-libarchive-3.1.2.drv
  /nix/store/r7xzgx4ina4khfz2zzrxz0rnfscl19gd-cmake-3.4.3.drv
  /nix/store/z35k2xhqz3k4h5rhr21by2j3j17dw1b1-libc++abi-3.7.1.drv
  /nix/store/6f59cfbvc46g6am8vv0af6f8i7vxz5wb-libc++-3.7.1.drv
  /nix/store/1anqyci6cwk2854bi9w8yajzia0w3n1i-libpthread-osx-10.10.5.drv
  /nix/store/9idjgkgncy0m6l5h627c3d670h4nap3q-cctools-port-877.5.drv
  /nix/store/7ny3vxsv550lks4sfy95facx54hcs8yf-Libsystem-osx-10.9.5.drv
  /nix/store/744v4mb0yvfhkzf5dpbv25pl0zks401r-clang-wrapper-9.9.9.drv
  /nix/store/grv1ia6pnamzhnmmdm99j1av6r6302q1-stdenv-darwin-boot-2.drv
  /nix/store/0r0w37j36612wx6mwi0wcx3nq1v5f7z4-hook.drv
  /nix/store/4b9qv4kihgjwp3ybb3s08gzd8wps53wf-binutils-2.26.drv
  /nix/store/g8608g6z9p2bi3ds320qhkwvfj9zcp5c-help2man-1.47.4.drv
  /nix/store/i8qfs8628wwg44dg7jb1wyxnrjxwm34p-libtool-2.4.6.drv
  /nix/store/sklhaq0mp4lrni6bi1vzybzq6dy5dk03-libc++abi-3.7.1.drv
  /nix/store/xmaqqih14l62zcnwxlxll1smi2mdnbcr-objc4-osx-10.9.5.drv
  /nix/store/gyypl74g5skg2p1fcrj8a7lclainqi6y-cctools-port-877.5.drv
  /nix/store/lzvr8ywvkk2as19zvailwcbg8nanppnx-cctools-binutils-darwin.drv
  /nix/store/1ybmhh66c9nsm59wysb1fnq3wdlfm1w8-bash-4.3-p42.drv
  /nix/store/3b8ady8niabg3d2nya9w2sq9wsj17sy3-hook.drv
  /nix/store/nagagzpifrv445b5i5j3m9n68bbyzdpq-libc++-3.7.1.drv
  /nix/store/k34s5kljch26q3r4wbhj3ldfyqcva1bp-bsdmake-dev-tools-3.2.6.drv
  /nix/store/szs6qi09izw44v1c89hsxaijc929phq8-adv_cmds-osx-10.5.8.drv
  /nix/store/vq0y1g7ckbs740nid09m326xnnyvyrrz-clang-wrapper-9.9.9.drv
  /nix/store/xgcp3mq4bm1g4zwrxzymi9rmk12pcpjy-CF-osx-10.9.5.drv
  /nix/store/sizn1xqyv8qldyp002zyfd3jhzq11m6j-stdenv-darwin-boot-3.drv
  /nix/store/39qaz2dqqwg0a1jx87a0klrg6gm35p9g-clang-wrapper-9.9.9.drv
  /nix/store/99kbbhk1f8y81ymw8v24xlm4ppmqnbbg-xz-5.2.2.drv
  /nix/store/a2khyjdwvl5crcf69dbvj89v5qpg09wh-hook.drv
  /nix/store/zpb7gqgsx22q5v8hk7jppds2g1fz08si-icu4c-56.1.drv
  /nix/store/ii5dws2vdmv73rcbrvzvzk7w167walf9-CF-osx-10.9.5.drv
  /nix/store/5vff6srcznkbf0lchnqymqfswdhmx211-stdenv-darwin-boot-4.drv
  /nix/store/czy5z1h583bnz1rxqwkjyfqfym3s8svy-gnum4-1.4.17.drv
  /nix/store/y6s1mjpavckzvr1v5zizmy9kx26wa29z-perl-5.22.2.drv
  /nix/store/hlrr1dcgindlls720p1nmrix6cjmnh3q-bison-3.0.4.drv
  /nix/store/wpbs5kjpgdjcly4qzrpc77jib18mzmm4-zlib-1.2.8.drv
  /nix/store/1kq3kzm3a4qndvbhnik7lprdd8paabil-binutils-2.26.drv
  /nix/store/26kjycmi01qvml7s9ijz8176p61ya711-gnumake-4.1.drv
  /nix/store/iaimnlsb7zzxdxkih2igrs22cvrpxjas-libsigsegv-2.10.drv
  /nix/store/3gf5czpl5q92kxdqm4hqjbkgwslq2a3x-gawk-4.1.3.drv
  /nix/store/sq6srav7z5n2np51fpca7j1vxs90ia3k-libiconv-osx-10.9.5.drv
  /nix/store/v149llibxj66yqk578d2bjj9in42iakg-pcre-8.38.drv
  /nix/store/3zr6q082fi8280cn3ks5dd4q0sj84qyy-gnugrep-2.25.drv
  /nix/store/gy9fszjjsfcpy62p7jvj0ji0dcyxqgrc-autoconf-2.69.drv
  /nix/store/lx67lz9a0favyx510wmxn26xylbs0dsw-objc4-osx-10.9.5.drv
  /nix/store/q01p0igrc4bn5r1hdlh38qmfijh0fm45-automake-1.15.drv
  /nix/store/x0nyhmrgssw8c7nqdsk2p73zv35xm3c6-openssl-1.0.2h.drv
  /nix/store/whq4nmvcwq1d427z4b8az0zmf8kgga84-gettext-0.19.7.drv
  /nix/store/iz4ih97zdzc6w4pfjpar2wf8krmkids3-perl-LocaleGettext-1.05.drv
  /nix/store/jk9ci84kp9zak2pzmb49viikmvxpqhj0-hook.drv
  /nix/store/vsaadmrffl0dn9y05caqaagvms8rk64i-help2man-1.47.4.drv
  /nix/store/y4d7q5zah6h713qgcn26xdjqwh0yvg56-libtool-2.4.6.drv
  /nix/store/f5mw63m6gk5hgn33gr9lrlgrn3y4ba5p-cctools-port-877.5.drv
  /nix/store/7c96bl3n6l5ily377wz7bknbrf8kzb0m-cctools-binutils-darwin.drv
  /nix/store/4k7zs7m0zy3xwpih6qw4b83r1z37pzvw-ncurses-5.9.drv
  /nix/store/7h1cm0fpxfv33jgasfgb7xwvn5ak583a-libedit-20150325-3.1.drv
  /nix/store/cdjmcdy02bbwk0wyr77fm529piyx1pp9-libffi-3.2.1.drv
  /nix/store/cx0g55mcb1srn3jm6wx1f6qnwrn05g1w-hook.drv
  /nix/store/pl7gsjg72rcm6d402532iw4b2nyrcqk4-libxml2-2.9.4.drv
  /nix/store/dxr3mv5snpfvrag7ib2lhl6kmzr1idp1-llvm-3.7.1.drv
  /nix/store/ryqxsag81a3sqz6g85wpnxm6bb9qp1a2-clang-3.7.1.drv
  /nix/store/69qxnzgkj5jr3gf6hf72nwknhpgcaxsz-gmp-6.1.0.drv
  /nix/store/xqd8jzgy37kin7l0rn4cji3q4x29v1h9-coreutils-8.25.drv
  /nix/store/42vawbc35n225lxrcdggawv5nz9g8afh-clang-wrapper-3.7.1.drv
  /nix/store/82090ffhcmyiry4d6f2xcdr4h3910rni-gnused-4.2.2.drv
  /nix/store/ksz0xrwzkk5ksqjjd46hdja3dmwfvzcq-ed-1.13.drv
  /nix/store/d2n4563mryxw0igrrm3xbzrw58mlw0i7-patch-2.7.5.drv
  /nix/store/fi9839g1z31ww64cz64jq3481cjf467q-diffutils-3.3.drv
  /nix/store/hbkkiixxnsjqzafnlwq3kh8dqlar3d7v-bzip2-1.0.6.0.1.drv
  /nix/store/iv76g2n2g68sgry5lxnb4lj9w4liw754-findutils-4.6.0.drv
  /nix/store/viw68g5mwsisycllyy3ipxbfrw798n7v-hook.drv
  /nix/store/kgp7m748gr6v58y60cq4cxm9yycry076-gnutar-1.29.drv
  /nix/store/wgfqdz3ny793snqddjhqwrgiwmd9dk4l-gzip-1.8.drv
  /nix/store/ijh401jyxydx07lgjk0b905kq06wwz63-hook.drv
  /nix/store/xmgc6bh4hmysn296rwj5y95zh45f6q8a-icu4c-56.1.drv
  /nix/store/6shq0774cj6a1b8hp13amkm2vyjcrlv2-libdispatch-osx-10.9.5.drv
  /nix/store/q0dgv18g4dfrh2cqdk7yiy0kj1nhr8w2-libclosure-osx-10.10.5.drv
  /nix/store/q8h01v35626licmvykclrl50zrzhamxn-launchd-osx-10.9.5.drv
  /nix/store/z5jwy26mvh4pl5m2gckf79jkrcdhyac9-CF-osx-10.9.5.drv
  /nix/store/hs6hsjb3n5vih0j9dr8y8yibkjx5fdyx-stdenv-darwin.drv
  /nix/store/3a7k3ihzx40s9zzdp57p2v4aa5nhd7a7-unifdef-2.11.drv
  /nix/store/a515b4116xlx5v6dx93d8znqaada99gp-gettext-0.19.7.drv
  /nix/store/ckf49yrcb5fs8mvp72jvnm5iimjnks2j-libelf-0.8.13.drv
  /nix/store/dsm4l88wcbc2kyaa9plr8wwwq639wg7f-pkg-config-0.29.drv
  /nix/store/w2axc4qsw9ksy34vrj5b7nl7mydmiy33-perl-5.22.2.drv
  /nix/store/lz23607v1p8sa2bpsrvfn6pgmr0m8gbn-libdispatch-osx-10.9.5.drv
  /nix/store/x6amnr2dm2mvjrms9axylgbfpy7fivq9-libclosure-osx-10.10.5.drv
  /nix/store/zrlclgzh7209b70ymrhbgydxkv87vikf-launchd-osx-10.9.5.drv
  /nix/store/ab2w9wzcqq7dixmrvmsbgp6q9xnck0mk-CF-osx-10.9.5.drv
  /nix/store/c984dzbnabhfa27aqv5fn9cqsaddigmn-Security-osx-10.9.5.drv
  /nix/store/ilax4xr87aka0imb4lrswlrs2800w9a5-eap8021x-osx-10.10.5.drv
  /nix/store/mz9f8xdw7nvkiiqak8cbn0aqzd6qkgdi-gnum4-1.4.17.drv
  /nix/store/pbizqac364i9vvf9059ky1fnfvxcvjld-bison-3.0.4.drv
  /nix/store/appcymg8d59mlwqs7yw308nc4gf6zggq-flex-2.6.0.drv
  /nix/store/sxhx2rq18b8652a35yrrvj5id17bn9qm-bootstrap_cmds-dev-tools-7.0.drv
  /nix/store/qvchav8ab64a6v8g2vpcdaylr1xk7aml-xnu-osx-10.9.5.drv
  /nix/store/rv6dnsxnyh4f2s9zsh48yfrck89si24s-ppp-osx-10.10.5.drv
  /nix/store/y6lm2f7ivpggv4w2gwwccyvrldq4rl21-IOKit-osx-10.10.5.drv
  /nix/store/ls76kqslaqppiwp1ydgrd2b75n5p908d-configd-osx-10.8.5.drv
  /nix/store/yjd53z07yrqgvqiysymc020kcsyrmci5-openssl-1.0.2h.drv
  /nix/store/wq3gdd2pzs5x2aq468d2ib8nd56b59vk-python-2.7.11.drv
  /nix/store/ajv7pgwifkiba0dyw3c2q99j5nf2zjqq-glib-2.48.1.drv
  /nix/store/qa7lzck3a0im72z9pz5q10jwpn5nb2s4-absolute_shlib_path.patch.drv
  /nix/store/9vr46qypz7w9nd928cijxghh5fv01apc-gobject-introspection-1.48.0.drv
  /nix/store/55ha1dlg344jfym2b2hi9dbdp3zn4nq4-json-glib-1.2.0.drv
building path(s) ‘/nix/store/h18g2pnxyvfvac7m8a99v3b7fk7gg6ww-xnu-osx-10.9.5’
unpacking sources
unpacking source archive /nix/store/7gxwp10zdb0jfb70lfp9f9ap9lc06bjr-xnu-2422.115.4.tar.gz
source root is xnu-2422.115.4
setting SOURCE_DATE_EPOCH to timestamp 1411507865 of file xnu-2422.115.4/tools/tests/unit_tests/cpu_monitor_tests_11646922_src/cpu_hog/cpu_hog.m
patching sources
patching script interpreter paths in .
./bsd/kern/makesyscalls.sh: interpreter directive changed from " /bin/sh -" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh - "
./bsd/miscfs/devfs/reproto.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh  "
./bsd/sys/make_posix_availability.sh: interpreter directive changed from " /bin/sh -" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh - "
./bsd/sys/make_symbol_aliasing.sh: interpreter directive changed from " /bin/bash -" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/bash - "
./bsd/vfs/vnode_if.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh - "
./config/generate_linker_exports.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh  "
./config/list_supported.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/bash  "
./config/newvers.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/3jzr78dipwc6za54kh2i73yql00i5vpv-perl-5.22.2/bin/perl  "
./libsyscall/xcodescripts/compat-symlinks.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh  "
./libsyscall/xcodescripts/compile-syscalls.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/3jzr78dipwc6za54kh2i73yql00i5vpv-perl-5.22.2/bin/perl  "
./libsyscall/xcodescripts/create-syscalls.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/3jzr78dipwc6za54kh2i73yql00i5vpv-perl-5.22.2/bin/perl  "
./libsyscall/xcodescripts/mach_install_mig.sh: interpreter directive changed from "/bin/sh -x" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh -x "
./SETUP/newvers: interpreter directive changed from "/bin/sh -" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh - "
./tools/remote_build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/bash  "
./tools/tests/execperf/test.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh  "
./tools/tests/libMicro/bench.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh  "
./tools/tests/libMicro/benchDS.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh  "
./tools/tests/libMicro/coreos_bench.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh  "
./tools/tests/libMicro/create_stuff.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh  "
./tools/tests/libMicro/embd_bench.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh  "
./tools/tests/libMicro/mk_tarball: interpreter directive changed from "/bin/sh -x" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh -x "
./tools/tests/libMicro/multiview.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh  "
./tools/tests/libMicro/od_account_create.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/bash  "
./tools/tests/libMicro/od_account_delete.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/bash  "
./tools/tests/libMicro/wrapper.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh  "
./tools/tests/unit_tests/build_tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/bash "
./tools/xcrun_cache.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sh  "
installing
make[1]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4'
make[2]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj'
make[3]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/config'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/config'
HOST_CC externs.o
HOST_BISON parser.c
HOST_CC main.o
HOST_CC mkglue.o
HOST_CC mkheaders.o
HOST_CC mkioconf.o
HOST_CC mkmakefile.o
HOST_CC mkswapconf.o
HOST_CC openp.o
HOST_CC searchp.o
HOST_FLEX lexer.yy.c
HOST_CC lexer.yy.o
lexer.yy.c:1351:16: warning: function 'input' is not needed and will not be emitted [-Wunneeded-internal-declaration]
    static int input  (void)
               ^
1 warning generated.
HOST_CC parser.o
HOST_LD config
HOST_CODESIGN config
dummy_codesign -s - config
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/config'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/config'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/kextsymboltool'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/kextsymboltool'
HOST_CC kextsymboltool.o
HOST_LD kextsymboltool
HOST_CODESIGN kextsymboltool
dummy_codesign -s - kextsymboltool
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/kextsymboltool'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/kextsymboltool'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/setsegname'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/setsegname'
HOST_CC setsegname.o
HOST_LD setsegname
HOST_CODESIGN setsegname
dummy_codesign -s - setsegname
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/setsegname'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/setsegname'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/decomment'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/decomment'
HOST_CC decomment.o
HOST_LD decomment
HOST_CODESIGN decomment
dummy_codesign -s - decomment
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/decomment'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/decomment'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/installfile'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/installfile'
HOST_CC installfile.o
HOST_LD installfile
HOST_CODESIGN installfile
dummy_codesign -s - installfile
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/installfile'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP/installfile'
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/SETUP'
make[3]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj'
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj'
make[2]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj'
make[2]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64'
make[3]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/bsm'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/bsm'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/bsm'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/bsm'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/dev'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/dev/random'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/dev/random'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/dev/random'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/dev/random'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/dev'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/hfs'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/hfs'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/hfs'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/hfs'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/libkern'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/libkern'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/libkern'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/libkern'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/machine'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/machine'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/machine'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/machine'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/devfs'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/devfs'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/devfs'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/devfs'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/fifofs'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/fifofs'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/fifofs'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/fifofs'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/specfs'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/specfs'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/specfs'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/specfs'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/union'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/union'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/union'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/union'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netinet'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netinet'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netinet'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netinet'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netinet6'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netinet6'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netinet6'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netinet6'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netkey'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netkey'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netkey'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netkey'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/security'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/security/audit'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/security/audit'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/security/audit'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/security/audit'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/security'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/sys'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/sys/_types'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/sys/_types'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/sys/_types'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/sys/_types'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/sys'
Generating bsd/sys/syscall.h from /private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/bsd/kern/syscalls.master
awk: cmd. line:459: warning: escape sequence `\*' treated as plain `*'
awk: cmd. line:555: warning: escape sequence `\(' treated as plain `('
awk: cmd. line:555: warning: escape sequence `\)' treated as plain `)'
Generating bsd/sys/sysproto.h from /private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/bsd/kern/syscalls.master
awk: cmd. line:459: warning: escape sequence `\*' treated as plain `*'
awk: cmd. line:555: warning: escape sequence `\(' treated as plain `('
awk: cmd. line:555: warning: escape sequence `\)' treated as plain `)'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/sys'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/sys'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/uuid'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/uuid'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/uuid'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/uuid'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/vfs'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/vfs'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/vfs'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/vfs'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/vm'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/vm'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/vm'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/vm'
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd'
make[3]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/nvram'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/nvram'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/nvram'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/nvram'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/platform'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/platform'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/platform'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/platform'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/power'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/power'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/power'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/power'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/pwr_mgt'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/pwr_mgt'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/pwr_mgt'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/pwr_mgt'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/rtc'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/rtc'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/rtc'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/rtc'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/system_management'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/system_management'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/system_management'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/system_management'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit'
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit'
make[3]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach/machine'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach/machine'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach/machine'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach/machine'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach'
MIG clock.h
MIG clock_priv.h
MIG host_priv.h
MIG host_security.h
MIG lock_set.h
MIG mach_host.h
MIG mach_port.h
MIG mach_vm.h
MIG memory_object_control.h
MIG memory_object_name.h
MIG processor.h
MIG processor_set.h
MIG security.h
MIG task.h
MIG task_access.h
MIG thread_act.h
MIG upl.h
MIG vm_map.h
MIG audit_triggers_server.h
MIG clock_reply_server.h
MIG exc_server.h
MIG mach_exc_server.h
MIG memory_object_server.h
MIG memory_object_default_server.h
MIG notify_server.h
MIG task_access_server.h
MIG telemetry_notification_server.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/device'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/device'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/device'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/device'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/default_pager'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/default_pager'
MIG default_pager_object.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/default_pager'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/default_pager'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach_debug'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach_debug'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach_debug'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach_debug'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kern'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kern'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kern'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kern'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kdp'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kdp'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kdp'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kdp'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/ipc'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/ipc'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/ipc'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/ipc'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/machine'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/machine'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/machine'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/machine'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/UserNotification'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/UserNotification'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/UserNotification'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/UserNotification'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/gssd'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/gssd'
MIG gssd_mach.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/gssd'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/gssd'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kextd'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kextd'
MIG kextd_mach.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kextd'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kextd'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/lockd'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/lockd'
MIG lockd_mach.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/lockd'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/lockd'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/vm'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/vm'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/vm'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/vm'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/libsa'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/libsa'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/libsa'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/libsa'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/console'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/console'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/console'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/console'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/pmc'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/pmc'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/pmc'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/pmc'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kperf'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kperf'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kperf'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kperf'
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk'
make[3]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert/pexpert'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert/pexpert/machine'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert/pexpert/machine'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert/pexpert/machine'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert/pexpert/machine'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert/pexpert'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert/pexpert'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert/pexpert'
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert'
make[3]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/machine'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/machine'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/machine'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/machine'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/c++'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/c++'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/c++'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/c++'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/crypto'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/crypto'
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/crypto'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/crypto'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern'
Generating libkern/version.h from /private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/libkern/libkern/version.h.template
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern'
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern'
make[3]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libsa'
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libsa'
make[3]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/security'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/security'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/security'
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/security'
make[3]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/config'
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/config'
make[2]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64'
make[2]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64'
make[3]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/bsm'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/bsm'
INSTALLHDR audit.h
INSTALLHDR audit_domain.h
INSTALLHDR audit_errno.h
INSTALLHDR audit_fcntl.h
INSTALLHDR audit_internal.h
INSTALLHDR audit_kevents.h
INSTALLHDR audit_record.h
INSTALLHDR audit_socket_type.h
INSTALLHDR audit.h
INSTALLHDR audit.h
INSTALLHDR audit_domain.h
INSTALLHDR audit_errno.h
INSTALLHDR audit_fcntl.h
INSTALLHDR audit_internal.h
INSTALLHDR audit_kevents.h
INSTALLHDR audit_record.h
INSTALLHDR audit_socket_type.h
INSTALLHDR audit.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/bsm'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/bsm'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/crypto'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/crypto/blowfish'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/crypto/blowfish'
INSTALLHDR blowfish.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/crypto/blowfish'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/crypto/blowfish'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/crypto/cast128'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/crypto/cast128'
INSTALLHDR cast128.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/crypto/cast128'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/crypto/cast128'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/crypto/rc4'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/crypto/rc4'
INSTALLHDR rc4.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/crypto/rc4'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/crypto/rc4'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/crypto'
INSTALLHDR sha1.h
INSTALLHDR sha2.h
INSTALLHDR des.h
INSTALLHDR aes.h
INSTALLHDR aesxts.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/crypto'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/crypto'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/dev'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/dev'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/hfs'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/hfs'
INSTALLHDR hfs_encodings.h
INSTALLHDR hfs_format.h
INSTALLHDR hfs_mount.h
INSTALLHDR hfs_unistr.h
INSTALLHDR hfs_encodings.h
INSTALLHDR hfs_format.h
INSTALLHDR hfs_mount.h
INSTALLHDR hfs_unistr.h
INSTALLHDR hfs_encodings.h
INSTALLHDR hfs_format.h
INSTALLHDR hfs_mount.h
INSTALLHDR hfs_unistr.h
INSTALLHDR hfs.h
INSTALLHDR hfs_attrlist.h
INSTALLHDR hfs_catalog.h
INSTALLHDR hfs_cnode.h
INSTALLHDR hfs_endian.h
INSTALLHDR hfs_fsctl.h
INSTALLHDR hfs_macos_defs.h
INSTALLHDR hfs_quota.h
INSTALLHDR rangelist.h
INSTALLHDR hfs_encodings.h
INSTALLHDR hfs_format.h
INSTALLHDR hfs_mount.h
INSTALLHDR hfs_unistr.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/hfs'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/hfs'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/libkern'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/libkern'
INSTALLHDR libkern.h
INSTALLHDR libkern.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/libkern'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/libkern'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/machine'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/machine'
INSTALLHDR byte_order.h
INSTALLHDR endian.h
INSTALLHDR fasttrap_isa.h
INSTALLHDR limits.h
INSTALLHDR param.h
INSTALLHDR profile.h
INSTALLHDR setjmp.h
INSTALLHDR signal.h
INSTALLHDR types.h
INSTALLHDR vmparam.h
INSTALLHDR _structs.h
INSTALLHDR _types.h
INSTALLHDR _limits.h
INSTALLHDR _param.h
INSTALLHDR _mcontext.h
INSTALLHDR disklabel.h
INSTALLHDR byte_order.h
INSTALLHDR endian.h
INSTALLHDR limits.h
INSTALLHDR param.h
INSTALLHDR profile.h
INSTALLHDR signal.h
INSTALLHDR spl.h
INSTALLHDR types.h
INSTALLHDR vmparam.h
INSTALLHDR _structs.h
INSTALLHDR _types.h
INSTALLHDR _limits.h
INSTALLHDR _param.h
INSTALLHDR _mcontext.h
INSTALLHDR byte_order.h
INSTALLHDR endian.h
INSTALLHDR fasttrap_isa.h
INSTALLHDR limits.h
INSTALLHDR param.h
INSTALLHDR profile.h
INSTALLHDR setjmp.h
INSTALLHDR signal.h
INSTALLHDR types.h
INSTALLHDR vmparam.h
INSTALLHDR _structs.h
INSTALLHDR _types.h
INSTALLHDR _limits.h
INSTALLHDR _param.h
INSTALLHDR _mcontext.h
INSTALLHDR disklabel.h
INSTALLHDR disklabel.h
INSTALLHDR byte_order.h
INSTALLHDR endian.h
INSTALLHDR limits.h
INSTALLHDR param.h
INSTALLHDR profile.h
INSTALLHDR signal.h
INSTALLHDR spl.h
INSTALLHDR types.h
INSTALLHDR vmparam.h
INSTALLHDR _structs.h
INSTALLHDR _types.h
INSTALLHDR _limits.h
INSTALLHDR _param.h
INSTALLHDR _mcontext.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/machine'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/machine'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/devfs'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/devfs'
INSTALLHDR devfs.h
INSTALLHDR devfs.h
INSTALLHDR devfs.h
INSTALLHDR devfs.h
INSTALLHDR devfs_proto.h
INSTALLHDR devfsdefs.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/devfs'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/devfs'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/fifofs'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/fifofs'
INSTALLHDR fifo.h
INSTALLHDR fifo.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/fifofs'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/fifofs'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/specfs'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/specfs'
INSTALLHDR specdev.h
INSTALLHDR specdev.h
INSTALLHDR specdev.h
INSTALLHDR specdev.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/specfs'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/specfs'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/union'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/union'
INSTALLHDR union.h
INSTALLHDR union.h
INSTALLHDR union.h
INSTALLHDR union.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/union'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs/union'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/miscfs'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net/altq'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net/altq'
INSTALLHDR altq.h
INSTALLHDR altq_cbq.h
INSTALLHDR altq_fairq.h
INSTALLHDR altq_hfsc.h
INSTALLHDR altq_priq.h
INSTALLHDR altq_qfq.h
INSTALLHDR altq.h
INSTALLHDR altq_cbq.h
INSTALLHDR altq_fairq.h
INSTALLHDR altq_hfsc.h
INSTALLHDR altq_priq.h
INSTALLHDR altq_qfq.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net/altq'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net/altq'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net/classq'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net/classq'
INSTALLHDR classq.h
INSTALLHDR classq_blue.h
INSTALLHDR classq_red.h
INSTALLHDR classq_rio.h
INSTALLHDR classq_sfb.h
INSTALLHDR if_classq.h
INSTALLHDR classq.h
INSTALLHDR classq_blue.h
INSTALLHDR classq_red.h
INSTALLHDR classq_rio.h
INSTALLHDR classq_sfb.h
INSTALLHDR if_classq.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net/classq'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net/classq'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net/pktsched'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net/pktsched'
INSTALLHDR pktsched.h
INSTALLHDR pktsched_cbq.h
INSTALLHDR pktsched_fairq.h
INSTALLHDR pktsched_hfsc.h
INSTALLHDR pktsched_priq.h
INSTALLHDR pktsched_tcq.h
INSTALLHDR pktsched_rmclass.h
INSTALLHDR pktsched_qfq.h
INSTALLHDR pktsched.h
INSTALLHDR pktsched_cbq.h
INSTALLHDR pktsched_fairq.h
INSTALLHDR pktsched_hfsc.h
INSTALLHDR pktsched_priq.h
INSTALLHDR pktsched_tcq.h
INSTALLHDR pktsched_rmclass.h
INSTALLHDR pktsched_qfq.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net/pktsched'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net/pktsched'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net'
INSTALLHDR bpf.h
INSTALLHDR dlil.h
INSTALLHDR ethernet.h
INSTALLHDR if.h
INSTALLHDR if_arp.h
INSTALLHDR if_dl.h
INSTALLHDR if_llc.h
INSTALLHDR if_media.h
INSTALLHDR if_mib.h
INSTALLHDR if_types.h
INSTALLHDR if_var.h
INSTALLHDR if_utun.h
INSTALLHDR kext_net.h
INSTALLHDR ndrv.h
INSTALLHDR pfkeyv2.h
INSTALLHDR route.h
INSTALLHDR bpf.h
INSTALLHDR dlil.h
INSTALLHDR ethernet.h
INSTALLHDR if.h
INSTALLHDR if_arp.h
INSTALLHDR if_dl.h
INSTALLHDR if_llc.h
INSTALLHDR if_media.h
INSTALLHDR if_mib.h
INSTALLHDR if_types.h
INSTALLHDR if_var.h
INSTALLHDR if_utun.h
INSTALLHDR kext_net.h
INSTALLHDR ndrv.h
INSTALLHDR pfkeyv2.h
INSTALLHDR route.h
INSTALLHDR kpi_interface.h
INSTALLHDR kpi_interfacefilter.h
INSTALLHDR kpi_protocol.h
INSTALLHDR if_ether.h
INSTALLHDR init.h
INSTALLHDR radix.h
INSTALLHDR bpf.h
INSTALLHDR dlil.h
INSTALLHDR ethernet.h
INSTALLHDR if.h
INSTALLHDR if_arp.h
INSTALLHDR if_dl.h
INSTALLHDR if_llc.h
INSTALLHDR if_media.h
INSTALLHDR if_mib.h
INSTALLHDR if_types.h
INSTALLHDR if_var.h
INSTALLHDR if_utun.h
INSTALLHDR kext_net.h
INSTALLHDR ndrv.h
INSTALLHDR pfkeyv2.h
INSTALLHDR route.h
INSTALLHDR if_vlan_var.h
INSTALLHDR if_ppp.h
INSTALLHDR firewire.h
INSTALLHDR ppp_defs.h
INSTALLHDR radix.h
INSTALLHDR if_bond_var.h
INSTALLHDR if_bond_internal.h
INSTALLHDR lacp.h
INSTALLHDR ndrv_var.h
INSTALLHDR netsrc.h
INSTALLHDR raw_cb.h
INSTALLHDR etherdefs.h
INSTALLHDR if_pflog.h
INSTALLHDR pfvar.h
INSTALLHDR if_bridgevar.h
INSTALLHDR ntstat.h
INSTALLHDR iptap.h
INSTALLHDR if_llreach.h
INSTALLHDR if_utun_crypto.h
INSTALLHDR if_utun_crypto_ipsec.h
INSTALLHDR if_utun_crypto_dtls.h
INSTALLHDR pktap.h
INSTALLHDR if_ipsec.h
INSTALLHDR bpf.h
INSTALLHDR dlil.h
INSTALLHDR ethernet.h
INSTALLHDR if.h
INSTALLHDR if_arp.h
INSTALLHDR if_dl.h
INSTALLHDR if_llc.h
INSTALLHDR if_media.h
INSTALLHDR if_mib.h
INSTALLHDR if_types.h
INSTALLHDR if_var.h
INSTALLHDR if_utun.h
INSTALLHDR kext_net.h
INSTALLHDR ndrv.h
INSTALLHDR pfkeyv2.h
INSTALLHDR route.h
INSTALLHDR if_vlan_var.h
INSTALLHDR if_ppp.h
INSTALLHDR firewire.h
INSTALLHDR ppp_defs.h
INSTALLHDR radix.h
INSTALLHDR if_bond_var.h
INSTALLHDR if_bond_internal.h
INSTALLHDR lacp.h
INSTALLHDR ndrv_var.h
INSTALLHDR netsrc.h
INSTALLHDR raw_cb.h
INSTALLHDR etherdefs.h
INSTALLHDR if_pflog.h
INSTALLHDR pfvar.h
INSTALLHDR if_bridgevar.h
INSTALLHDR ntstat.h
INSTALLHDR iptap.h
INSTALLHDR if_llreach.h
INSTALLHDR if_utun_crypto.h
INSTALLHDR if_utun_crypto_ipsec.h
INSTALLHDR if_utun_crypto_dtls.h
INSTALLHDR pktap.h
INSTALLHDR if_ipsec.h
INSTALLHDR kpi_interface.h
INSTALLHDR kpi_interfacefilter.h
INSTALLHDR kpi_protocol.h
INSTALLHDR if_ether.h
INSTALLHDR init.h
INSTALLHDR bpfdesc.h
INSTALLHDR ppp_comp.h
INSTALLHDR zlib.h
INSTALLHDR bpf_compat.h
INSTALLHDR net_osdep.h
INSTALLHDR flowadv.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/net'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netinet'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netinet'
INSTALLHDR bootp.h
INSTALLHDR icmp6.h
INSTALLHDR if_ether.h
INSTALLHDR icmp_var.h
INSTALLHDR igmp.h
INSTALLHDR igmp_var.h
INSTALLHDR in.h
INSTALLHDR in_pcb.h
INSTALLHDR in_systm.h
INSTALLHDR in_var.h
INSTALLHDR ip.h
INSTALLHDR ip6.h
INSTALLHDR ip_icmp.h
INSTALLHDR ip_mroute.h
INSTALLHDR ip_var.h
INSTALLHDR tcp.h
INSTALLHDR tcp_fsm.h
INSTALLHDR tcp_seq.h
INSTALLHDR tcp_timer.h
INSTALLHDR tcp_var.h
INSTALLHDR tcpip.h
INSTALLHDR udp.h
INSTALLHDR udp_var.h
INSTALLHDR bootp.h
INSTALLHDR icmp6.h
INSTALLHDR if_ether.h
INSTALLHDR icmp_var.h
INSTALLHDR igmp.h
INSTALLHDR igmp_var.h
INSTALLHDR in.h
INSTALLHDR in_pcb.h
INSTALLHDR in_systm.h
INSTALLHDR in_var.h
INSTALLHDR ip.h
INSTALLHDR ip6.h
INSTALLHDR ip_icmp.h
INSTALLHDR ip_mroute.h
INSTALLHDR ip_var.h
INSTALLHDR tcp.h
INSTALLHDR tcp_fsm.h
INSTALLHDR tcp_seq.h
INSTALLHDR tcp_timer.h
INSTALLHDR tcp_var.h
INSTALLHDR tcpip.h
INSTALLHDR udp.h
INSTALLHDR udp_var.h
INSTALLHDR kpi_ipfilter.h
INSTALLHDR in_arp.h
INSTALLHDR bootp.h
INSTALLHDR icmp6.h
INSTALLHDR if_ether.h
INSTALLHDR icmp_var.h
INSTALLHDR igmp.h
INSTALLHDR igmp_var.h
INSTALLHDR in.h
INSTALLHDR in_pcb.h
INSTALLHDR in_systm.h
INSTALLHDR in_var.h
INSTALLHDR ip.h
INSTALLHDR ip6.h
INSTALLHDR ip_icmp.h
INSTALLHDR ip_mroute.h
INSTALLHDR ip_var.h
INSTALLHDR tcp.h
INSTALLHDR tcp_fsm.h
INSTALLHDR tcp_seq.h
INSTALLHDR tcp_timer.h
INSTALLHDR tcp_var.h
INSTALLHDR tcpip.h
INSTALLHDR udp.h
INSTALLHDR udp_var.h
INSTALLHDR ip_dummynet.h
INSTALLHDR ip_flowid.h
INSTALLHDR ip_fw.h
INSTALLHDR ip_fw2.h
INSTALLHDR tcp_debug.h
INSTALLHDR in_gif.h
INSTALLHDR ip_compat.h
INSTALLHDR flow_divert_proto.h
INSTALLHDR bootp.h
INSTALLHDR icmp6.h
INSTALLHDR if_ether.h
INSTALLHDR icmp_var.h
INSTALLHDR igmp.h
INSTALLHDR igmp_var.h
INSTALLHDR in.h
INSTALLHDR in_pcb.h
INSTALLHDR in_systm.h
INSTALLHDR in_var.h
INSTALLHDR ip.h
INSTALLHDR ip6.h
INSTALLHDR ip_icmp.h
INSTALLHDR ip_mroute.h
INSTALLHDR ip_var.h
INSTALLHDR tcp.h
INSTALLHDR tcp_fsm.h
INSTALLHDR tcp_seq.h
INSTALLHDR tcp_timer.h
INSTALLHDR tcp_var.h
INSTALLHDR tcpip.h
INSTALLHDR udp.h
INSTALLHDR udp_var.h
INSTALLHDR ip_dummynet.h
INSTALLHDR ip_flowid.h
INSTALLHDR ip_fw.h
INSTALLHDR ip_fw2.h
INSTALLHDR tcp_debug.h
INSTALLHDR in_gif.h
INSTALLHDR ip_compat.h
INSTALLHDR flow_divert_proto.h
INSTALLHDR kpi_ipfilter.h
INSTALLHDR in_arp.h
INSTALLHDR ip_ecn.h
INSTALLHDR ip_encap.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netinet'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netinet'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netinet6'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netinet6'
INSTALLHDR ah.h
INSTALLHDR ipsec.h
INSTALLHDR pim6.h
INSTALLHDR esp.h
INSTALLHDR in6.h
INSTALLHDR ipcomp.h
INSTALLHDR raw_ip6.h
INSTALLHDR in6_var.h
INSTALLHDR ip6_mroute.h
INSTALLHDR nd6.h
INSTALLHDR ah.h
INSTALLHDR ipsec.h
INSTALLHDR pim6.h
INSTALLHDR esp.h
INSTALLHDR in6.h
INSTALLHDR ipcomp.h
INSTALLHDR raw_ip6.h
INSTALLHDR in6_var.h
INSTALLHDR ip6_mroute.h
INSTALLHDR nd6.h
INSTALLHDR ah.h
INSTALLHDR ipsec.h
INSTALLHDR pim6.h
INSTALLHDR esp.h
INSTALLHDR in6.h
INSTALLHDR ipcomp.h
INSTALLHDR raw_ip6.h
INSTALLHDR in6_var.h
INSTALLHDR ip6_mroute.h
INSTALLHDR nd6.h
INSTALLHDR in6_pcb.h
INSTALLHDR ip6_var.h
INSTALLHDR pim6_var.h
INSTALLHDR mld6_var.h
INSTALLHDR ip6_fw.h
INSTALLHDR ah.h
INSTALLHDR ipsec.h
INSTALLHDR pim6.h
INSTALLHDR esp.h
INSTALLHDR in6.h
INSTALLHDR ipcomp.h
INSTALLHDR raw_ip6.h
INSTALLHDR in6_var.h
INSTALLHDR ip6_mroute.h
INSTALLHDR nd6.h
INSTALLHDR in6_pcb.h
INSTALLHDR ip6_var.h
INSTALLHDR pim6_var.h
INSTALLHDR mld6_var.h
INSTALLHDR ip6_fw.h
INSTALLHDR ah6.h
INSTALLHDR esp6.h
INSTALLHDR esp_rijndael.h
INSTALLHDR in6_gif.h
INSTALLHDR in6_ifattach.h
INSTALLHDR ip6_ecn.h
INSTALLHDR ip6protosw.h
INSTALLHDR ipcomp6.h
INSTALLHDR ipsec6.h
INSTALLHDR scope6_var.h
INSTALLHDR tcp6_var.h
INSTALLHDR udp6_var.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netinet6'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netinet6'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netkey'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netkey'
INSTALLHDR keysock.h
INSTALLHDR keysock.h
INSTALLHDR keysock.h
INSTALLHDR key_debug.h
INSTALLHDR keydb.h
INSTALLHDR key_var.h
INSTALLHDR keysock.h
INSTALLHDR key_debug.h
INSTALLHDR keydb.h
INSTALLHDR key_var.h
INSTALLHDR key.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netkey'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/netkey'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/nfs'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/nfs'
INSTALLHDR krpc.h
INSTALLHDR nfs.h
INSTALLHDR nfsdiskless.h
INSTALLHDR nfsm_subs.h
INSTALLHDR nfsmount.h
INSTALLHDR nfsnode.h
INSTALLHDR nfs_lock.h
INSTALLHDR nfs_gss.h
INSTALLHDR nfs_ioctl.h
INSTALLHDR nfsproto.h
INSTALLHDR nfsrvcache.h
INSTALLHDR rpcv2.h
INSTALLHDR xdr_subs.h
INSTALLHDR krpc.h
INSTALLHDR nfs.h
INSTALLHDR nfsdiskless.h
INSTALLHDR nfsm_subs.h
INSTALLHDR nfsmount.h
INSTALLHDR nfsnode.h
INSTALLHDR nfs_lock.h
INSTALLHDR nfs_gss.h
INSTALLHDR nfs_ioctl.h
INSTALLHDR nfsproto.h
INSTALLHDR nfsrvcache.h
INSTALLHDR rpcv2.h
INSTALLHDR xdr_subs.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/nfs'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/nfs'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/security'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/security/audit'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/security/audit'
INSTALLHDR audit_ioctl.h
INSTALLHDR audit_ioctl.h
INSTALLHDR audit_ioctl.h
INSTALLHDR audit_ioctl.h
INSTALLHDR audit.h
INSTALLHDR audit_bsd.h
INSTALLHDR audit_private.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/security/audit'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/security/audit'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/security'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/sys'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/sys/_types'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/sys/_types'
INSTALLHDR ___offsetof.h
INSTALLHDR _blkcnt_t.h
INSTALLHDR _blksize_t.h
INSTALLHDR _clock_t.h
INSTALLHDR _ct_rune_t.h
INSTALLHDR _dev_t.h
INSTALLHDR _errno_t.h
INSTALLHDR _fd_clr.h
INSTALLHDR _fd_copy.h
INSTALLHDR _fd_def.h
INSTALLHDR _fd_isset.h
INSTALLHDR _fd_set.h
INSTALLHDR _fd_setsize.h
INSTALLHDR _fd_zero.h
INSTALLHDR _filesec_t.h
INSTALLHDR _fsblkcnt_t.h
INSTALLHDR _fsfilcnt_t.h
INSTALLHDR _gid_t.h
INSTALLHDR _guid_t.h
INSTALLHDR _id_t.h
INSTALLHDR _in_addr_t.h
INSTALLHDR _in_port_t.h
INSTALLHDR _ino64_t.h
INSTALLHDR _ino_t.h
INSTALLHDR _int16_t.h
INSTALLHDR _int32_t.h
INSTALLHDR _int64_t.h
INSTALLHDR _int8_t.h
INSTALLHDR _intptr_t.h
INSTALLHDR _iovec_t.h
INSTALLHDR _key_t.h
INSTALLHDR _mach_port_t.h
INSTALLHDR _mbstate_t.h
INSTALLHDR _mode_t.h
INSTALLHDR _nlink_t.h
INSTALLHDR _null.h
INSTALLHDR _o_dsync.h
INSTALLHDR _o_sync.h
INSTALLHDR _off_t.h
INSTALLHDR _os_inline.h
INSTALLHDR _pid_t.h
INSTALLHDR _posix_vdisable.h
INSTALLHDR _pthread_attr_t.h
INSTALLHDR _pthread_cond_t.h
INSTALLHDR _pthread_condattr_t.h
INSTALLHDR _pthread_key_t.h
INSTALLHDR _pthread_mutex_t.h
INSTALLHDR _pthread_mutexattr_t.h
INSTALLHDR _pthread_once_t.h
INSTALLHDR _pthread_rwlock_t.h
INSTALLHDR _pthread_rwlockattr_t.h
INSTALLHDR _pthread_t.h
INSTALLHDR _ptrdiff_t.h
INSTALLHDR _rsize_t.h
INSTALLHDR _rune_t.h
INSTALLHDR _s_ifmt.h
INSTALLHDR _sa_family_t.h
INSTALLHDR _seek_set.h
INSTALLHDR _sigaltstack.h
INSTALLHDR _sigset_t.h
INSTALLHDR _size_t.h
INSTALLHDR _socklen_t.h
INSTALLHDR _ssize_t.h
INSTALLHDR _suseconds_t.h
INSTALLHDR _time_t.h
INSTALLHDR _timespec.h
INSTALLHDR _timeval.h
INSTALLHDR _timeval32.h
INSTALLHDR _ucontext.h
INSTALLHDR _ucontext64.h
INSTALLHDR _uid_t.h
INSTALLHDR _uintptr_t.h
INSTALLHDR _useconds_t.h
INSTALLHDR _uuid_t.h
INSTALLHDR _va_list.h
INSTALLHDR _wchar_t.h
INSTALLHDR _wint_t.h
INSTALLHDR ___offsetof.h
INSTALLHDR _blkcnt_t.h
INSTALLHDR _blksize_t.h
INSTALLHDR _clock_t.h
INSTALLHDR _ct_rune_t.h
INSTALLHDR _dev_t.h
INSTALLHDR _errno_t.h
INSTALLHDR _fd_clr.h
INSTALLHDR _fd_copy.h
INSTALLHDR _fd_def.h
INSTALLHDR _fd_isset.h
INSTALLHDR _fd_set.h
INSTALLHDR _fd_setsize.h
INSTALLHDR _fd_zero.h
INSTALLHDR _filesec_t.h
INSTALLHDR _fsblkcnt_t.h
INSTALLHDR _fsfilcnt_t.h
INSTALLHDR _gid_t.h
INSTALLHDR _guid_t.h
INSTALLHDR _id_t.h
INSTALLHDR _in_addr_t.h
INSTALLHDR _in_port_t.h
INSTALLHDR _ino64_t.h
INSTALLHDR _ino_t.h
INSTALLHDR _int16_t.h
INSTALLHDR _int32_t.h
INSTALLHDR _int64_t.h
INSTALLHDR _int8_t.h
INSTALLHDR _intptr_t.h
INSTALLHDR _iovec_t.h
INSTALLHDR _key_t.h
INSTALLHDR _mach_port_t.h
INSTALLHDR _mbstate_t.h
INSTALLHDR _mode_t.h
INSTALLHDR _nlink_t.h
INSTALLHDR _null.h
INSTALLHDR _o_dsync.h
INSTALLHDR _o_sync.h
INSTALLHDR _off_t.h
INSTALLHDR _os_inline.h
INSTALLHDR _pid_t.h
INSTALLHDR _posix_vdisable.h
INSTALLHDR _pthread_attr_t.h
INSTALLHDR _pthread_cond_t.h
INSTALLHDR _pthread_condattr_t.h
INSTALLHDR _pthread_key_t.h
INSTALLHDR _pthread_mutex_t.h
INSTALLHDR _pthread_mutexattr_t.h
INSTALLHDR _pthread_once_t.h
INSTALLHDR _pthread_rwlock_t.h
INSTALLHDR _pthread_rwlockattr_t.h
INSTALLHDR _pthread_t.h
INSTALLHDR _ptrdiff_t.h
INSTALLHDR _rsize_t.h
INSTALLHDR _rune_t.h
INSTALLHDR _s_ifmt.h
INSTALLHDR _sa_family_t.h
INSTALLHDR _seek_set.h
INSTALLHDR _sigaltstack.h
INSTALLHDR _sigset_t.h
INSTALLHDR _size_t.h
INSTALLHDR _socklen_t.h
INSTALLHDR _ssize_t.h
INSTALLHDR _suseconds_t.h
INSTALLHDR _time_t.h
INSTALLHDR _timespec.h
INSTALLHDR _timeval.h
INSTALLHDR _timeval32.h
INSTALLHDR _ucontext.h
INSTALLHDR _ucontext64.h
INSTALLHDR _uid_t.h
INSTALLHDR _uintptr_t.h
INSTALLHDR _useconds_t.h
INSTALLHDR _uuid_t.h
INSTALLHDR _va_list.h
INSTALLHDR _wchar_t.h
INSTALLHDR _wint_t.h
INSTALLHDR _user_timespec.h
INSTALLHDR _user64_timespec.h
INSTALLHDR _user32_timespec.h
INSTALLHDR _user_timeval.h
INSTALLHDR _user64_timeval.h
INSTALLHDR _user32_timeval.h
INSTALLHDR _user64_itimerval.h
INSTALLHDR _user32_itimerval.h
INSTALLHDR ___offsetof.h
INSTALLHDR _blkcnt_t.h
INSTALLHDR _blksize_t.h
INSTALLHDR _clock_t.h
INSTALLHDR _ct_rune_t.h
INSTALLHDR _dev_t.h
INSTALLHDR _errno_t.h
INSTALLHDR _fd_clr.h
INSTALLHDR _fd_copy.h
INSTALLHDR _fd_def.h
INSTALLHDR _fd_isset.h
INSTALLHDR _fd_set.h
INSTALLHDR _fd_setsize.h
INSTALLHDR _fd_zero.h
INSTALLHDR _filesec_t.h
INSTALLHDR _fsblkcnt_t.h
INSTALLHDR _fsfilcnt_t.h
INSTALLHDR _gid_t.h
INSTALLHDR _guid_t.h
INSTALLHDR _id_t.h
INSTALLHDR _in_addr_t.h
INSTALLHDR _in_port_t.h
INSTALLHDR _ino64_t.h
INSTALLHDR _ino_t.h
INSTALLHDR _int16_t.h
INSTALLHDR _int32_t.h
INSTALLHDR _int64_t.h
INSTALLHDR _int8_t.h
INSTALLHDR _intptr_t.h
INSTALLHDR _iovec_t.h
INSTALLHDR _key_t.h
INSTALLHDR _mach_port_t.h
INSTALLHDR _mbstate_t.h
INSTALLHDR _mode_t.h
INSTALLHDR _nlink_t.h
INSTALLHDR _null.h
INSTALLHDR _o_dsync.h
INSTALLHDR _o_sync.h
INSTALLHDR _off_t.h
INSTALLHDR _os_inline.h
INSTALLHDR _pid_t.h
INSTALLHDR _posix_vdisable.h
INSTALLHDR _pthread_attr_t.h
INSTALLHDR _pthread_cond_t.h
INSTALLHDR _pthread_condattr_t.h
INSTALLHDR _pthread_key_t.h
INSTALLHDR _pthread_mutex_t.h
INSTALLHDR _pthread_mutexattr_t.h
INSTALLHDR _pthread_once_t.h
INSTALLHDR _pthread_rwlock_t.h
INSTALLHDR _pthread_rwlockattr_t.h
INSTALLHDR _pthread_t.h
INSTALLHDR _ptrdiff_t.h
INSTALLHDR _rsize_t.h
INSTALLHDR _rune_t.h
INSTALLHDR _s_ifmt.h
INSTALLHDR _sa_family_t.h
INSTALLHDR _seek_set.h
INSTALLHDR _sigaltstack.h
INSTALLHDR _sigset_t.h
INSTALLHDR _size_t.h
INSTALLHDR _socklen_t.h
INSTALLHDR _ssize_t.h
INSTALLHDR _suseconds_t.h
INSTALLHDR _time_t.h
INSTALLHDR _timespec.h
INSTALLHDR _timeval.h
INSTALLHDR _timeval32.h
INSTALLHDR _ucontext.h
INSTALLHDR _ucontext64.h
INSTALLHDR _uid_t.h
INSTALLHDR _uintptr_t.h
INSTALLHDR _useconds_t.h
INSTALLHDR _uuid_t.h
INSTALLHDR _va_list.h
INSTALLHDR _wchar_t.h
INSTALLHDR _wint_t.h
INSTALLHDR ___offsetof.h
INSTALLHDR _blkcnt_t.h
INSTALLHDR _blksize_t.h
INSTALLHDR _clock_t.h
INSTALLHDR _ct_rune_t.h
INSTALLHDR _dev_t.h
INSTALLHDR _errno_t.h
INSTALLHDR _fd_clr.h
INSTALLHDR _fd_copy.h
INSTALLHDR _fd_def.h
INSTALLHDR _fd_isset.h
INSTALLHDR _fd_set.h
INSTALLHDR _fd_setsize.h
INSTALLHDR _fd_zero.h
INSTALLHDR _filesec_t.h
INSTALLHDR _fsblkcnt_t.h
INSTALLHDR _fsfilcnt_t.h
INSTALLHDR _gid_t.h
INSTALLHDR _guid_t.h
INSTALLHDR _id_t.h
INSTALLHDR _in_addr_t.h
INSTALLHDR _in_port_t.h
INSTALLHDR _ino64_t.h
INSTALLHDR _ino_t.h
INSTALLHDR _int16_t.h
INSTALLHDR _int32_t.h
INSTALLHDR _int64_t.h
INSTALLHDR _int8_t.h
INSTALLHDR _intptr_t.h
INSTALLHDR _iovec_t.h
INSTALLHDR _key_t.h
INSTALLHDR _mach_port_t.h
INSTALLHDR _mbstate_t.h
INSTALLHDR _mode_t.h
INSTALLHDR _nlink_t.h
INSTALLHDR _null.h
INSTALLHDR _o_dsync.h
INSTALLHDR _o_sync.h
INSTALLHDR _off_t.h
INSTALLHDR _os_inline.h
INSTALLHDR _pid_t.h
INSTALLHDR _posix_vdisable.h
INSTALLHDR _pthread_attr_t.h
INSTALLHDR _pthread_cond_t.h
INSTALLHDR _pthread_condattr_t.h
INSTALLHDR _pthread_key_t.h
INSTALLHDR _pthread_mutex_t.h
INSTALLHDR _pthread_mutexattr_t.h
INSTALLHDR _pthread_once_t.h
INSTALLHDR _pthread_rwlock_t.h
INSTALLHDR _pthread_rwlockattr_t.h
INSTALLHDR _pthread_t.h
INSTALLHDR _ptrdiff_t.h
INSTALLHDR _rsize_t.h
INSTALLHDR _rune_t.h
INSTALLHDR _s_ifmt.h
INSTALLHDR _sa_family_t.h
INSTALLHDR _seek_set.h
INSTALLHDR _sigaltstack.h
INSTALLHDR _sigset_t.h
INSTALLHDR _size_t.h
INSTALLHDR _socklen_t.h
INSTALLHDR _ssize_t.h
INSTALLHDR _suseconds_t.h
INSTALLHDR _time_t.h
INSTALLHDR _timespec.h
INSTALLHDR _timeval.h
INSTALLHDR _timeval32.h
INSTALLHDR _ucontext.h
INSTALLHDR _ucontext64.h
INSTALLHDR _uid_t.h
INSTALLHDR _uintptr_t.h
INSTALLHDR _useconds_t.h
INSTALLHDR _uuid_t.h
INSTALLHDR _va_list.h
INSTALLHDR _wchar_t.h
INSTALLHDR _wint_t.h
INSTALLHDR _user_timespec.h
INSTALLHDR _user64_timespec.h
INSTALLHDR _user32_timespec.h
INSTALLHDR _user_timeval.h
INSTALLHDR _user64_timeval.h
INSTALLHDR _user32_timeval.h
INSTALLHDR _user64_itimerval.h
INSTALLHDR _user32_itimerval.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/sys/_types'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/sys/_types'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/sys'
INSTALLHDR appleapiopts.h
INSTALLHDR acct.h
INSTALLHDR aio.h
INSTALLHDR attr.h
INSTALLHDR buf.h
INSTALLHDR cdefs.h
INSTALLHDR conf.h
INSTALLHDR dir.h
INSTALLHDR dirent.h
INSTALLHDR disk.h
INSTALLHDR dkstat.h
INSTALLHDR dtrace.h
INSTALLHDR dtrace_glue.h
INSTALLHDR dtrace_impl.h
INSTALLHDR errno.h
INSTALLHDR ev.h
INSTALLHDR event.h
INSTALLHDR fasttrap.h
INSTALLHDR fasttrap_isa.h
INSTALLHDR fcntl.h
INSTALLHDR file.h
INSTALLHDR filedesc.h
INSTALLHDR filio.h
INSTALLHDR gmon.h
INSTALLHDR ioccom.h
INSTALLHDR ioctl.h
INSTALLHDR ioctl_compat.h
INSTALLHDR ipc.h
INSTALLHDR kernel.h
INSTALLHDR kernel_types.h
INSTALLHDR kern_event.h
INSTALLHDR loadable_fs.h
INSTALLHDR lock.h
INSTALLHDR lockf.h
INSTALLHDR kauth.h
INSTALLHDR kdebug.h
INSTALLHDR kern_control.h
INSTALLHDR kern_memorystatus.h
INSTALLHDR lctx.h
INSTALLHDR malloc.h
INSTALLHDR mbuf.h
INSTALLHDR mman.h
INSTALLHDR mount.h
INSTALLHDR msg.h
INSTALLHDR msgbuf.h
INSTALLHDR netport.h
INSTALLHDR param.h
INSTALLHDR paths.h
INSTALLHDR pipe.h
INSTALLHDR poll.h
INSTALLHDR proc.h
INSTALLHDR proc_info.h
INSTALLHDR ptrace.h
INSTALLHDR queue.h
INSTALLHDR quota.h
INSTALLHDR random.h
INSTALLHDR reboot.h
INSTALLHDR resource.h
INSTALLHDR resourcevar.h
INSTALLHDR sbuf.h
INSTALLHDR posix_sem.h
INSTALLHDR posix_shm.h
INSTALLHDR sdt.h
INSTALLHDR select.h
INSTALLHDR sem.h
INSTALLHDR semaphore.h
INSTALLHDR shm.h
INSTALLHDR signal.h
INSTALLHDR signalvar.h
INSTALLHDR socket.h
INSTALLHDR socketvar.h
INSTALLHDR sockio.h
INSTALLHDR stat.h
INSTALLHDR sysctl.h
INSTALLHDR syslimits.h
INSTALLHDR syslog.h
INSTALLHDR sys_domain.h
INSTALLHDR termios.h
INSTALLHDR time.h
INSTALLHDR timeb.h
INSTALLHDR times.h
INSTALLHDR tprintf.h
INSTALLHDR trace.h
INSTALLHDR tty.h
INSTALLHDR ttychars.h
INSTALLHDR ttycom.h
INSTALLHDR ttydefaults.h
INSTALLHDR ttydev.h
INSTALLHDR types.h
INSTALLHDR ubc.h
INSTALLHDR ucontext.h
INSTALLHDR ucred.h
INSTALLHDR uio.h
INSTALLHDR un.h
INSTALLHDR unistd.h
INSTALLHDR unpcb.h
INSTALLHDR user.h
INSTALLHDR utfconv.h
INSTALLHDR utsname.h
INSTALLHDR vadvise.h
INSTALLHDR vcmd.h
INSTALLHDR vm.h
INSTALLHDR vmmeter.h
INSTALLHDR vmparam.h
INSTALLHDR vnioctl.h
INSTALLHDR vnode.h
INSTALLHDR vnode_if.h
INSTALLHDR vstat.h
INSTALLHDR wait.h
INSTALLHDR xattr.h
INSTALLHDR _select.h
INSTALLHDR _structs.h
INSTALLHDR _types.h
INSTALLHDR _endian.h
INSTALLHDR domain.h
INSTALLHDR protosw.h
INSTALLHDR spawn.h
INSTALLHDR syscall.h
Generating bsd/sys/_posix_availability.h
INSTALLHDR _posix_availability.h
Generating bsd/sys/_symbol_aliasing.h
INSTALLHDR _symbol_aliasing.h
INSTALLHDR appleapiopts.h
INSTALLHDR attr.h
INSTALLHDR buf.h
INSTALLHDR cdefs.h
INSTALLHDR conf.h
INSTALLHDR dir.h
INSTALLHDR dirent.h
INSTALLHDR disk.h
INSTALLHDR disklabel.h
INSTALLHDR dkstat.h
INSTALLHDR errno.h
INSTALLHDR ev.h
INSTALLHDR event.h
INSTALLHDR fcntl.h
INSTALLHDR file.h
INSTALLHDR filio.h
INSTALLHDR ioccom.h
INSTALLHDR ioctl.h
INSTALLHDR ipc.h
INSTALLHDR ioctl_compat.h
INSTALLHDR kernel.h
INSTALLHDR kernel_types.h
INSTALLHDR kern_event.h
INSTALLHDR lctx.h
INSTALLHDR lock.h
INSTALLHDR lockf.h
INSTALLHDR kauth.h
INSTALLHDR kdebug.h
INSTALLHDR md5.h
INSTALLHDR kern_control.h
INSTALLHDR kern_memorystatus.h
INSTALLHDR imgact.h
INSTALLHDR malloc.h
INSTALLHDR namei.h
INSTALLHDR mman.h
INSTALLHDR mbuf.h
INSTALLHDR mount.h
INSTALLHDR netport.h
INSTALLHDR param.h
INSTALLHDR paths.h
INSTALLHDR proc.h
INSTALLHDR queue.h
INSTALLHDR random.h
INSTALLHDR resource.h
INSTALLHDR sbuf.h
INSTALLHDR posix_sem.h
INSTALLHDR posix_shm.h
INSTALLHDR sem.h
INSTALLHDR shm.h
INSTALLHDR select.h
INSTALLHDR signal.h
INSTALLHDR socket.h
INSTALLHDR socketvar.h
INSTALLHDR sockio.h
INSTALLHDR stat.h
INSTALLHDR sysctl.h
INSTALLHDR syslimits.h
INSTALLHDR syslog.h
INSTALLHDR systm.h
INSTALLHDR sys_domain.h
INSTALLHDR time.h
INSTALLHDR types.h
INSTALLHDR ubc.h
INSTALLHDR ucontext.h
INSTALLHDR ucred.h
INSTALLHDR uio.h
INSTALLHDR un.h
INSTALLHDR unistd.h
INSTALLHDR unpcb.h
INSTALLHDR utfconv.h
INSTALLHDR vm.h
INSTALLHDR vmparam.h
INSTALLHDR vnode.h
INSTALLHDR vnode_if.h
INSTALLHDR xattr.h
INSTALLHDR _select.h
INSTALLHDR _structs.h
INSTALLHDR _types.h
INSTALLHDR _endian.h
INSTALLHDR protosw.h
INSTALLHDR domain.h
INSTALLHDR kpi_mbuf.h
INSTALLHDR kpi_socket.h
INSTALLHDR kpi_socketfilter.h
INSTALLHDR ttycom.h
INSTALLHDR termios.h
INSTALLHDR msg.h
INSTALLHDR wait.h
INSTALLHDR spawn.h
INSTALLHDR syscall.h
INSTALLHDR sysproto.h
INSTALLHDR appleapiopts.h
INSTALLHDR acct.h
INSTALLHDR aio.h
INSTALLHDR attr.h
INSTALLHDR buf.h
INSTALLHDR cdefs.h
INSTALLHDR conf.h
INSTALLHDR dir.h
INSTALLHDR dirent.h
INSTALLHDR disk.h
INSTALLHDR dkstat.h
INSTALLHDR dtrace.h
INSTALLHDR dtrace_glue.h
INSTALLHDR dtrace_impl.h
INSTALLHDR errno.h
INSTALLHDR ev.h
INSTALLHDR event.h
INSTALLHDR fasttrap.h
INSTALLHDR fasttrap_isa.h
INSTALLHDR fcntl.h
INSTALLHDR file.h
INSTALLHDR filedesc.h
INSTALLHDR filio.h
INSTALLHDR gmon.h
INSTALLHDR ioccom.h
INSTALLHDR ioctl.h
INSTALLHDR ioctl_compat.h
INSTALLHDR ipc.h
INSTALLHDR kernel.h
INSTALLHDR kernel_types.h
INSTALLHDR kern_event.h
INSTALLHDR loadable_fs.h
INSTALLHDR lock.h
INSTALLHDR lockf.h
INSTALLHDR kauth.h
INSTALLHDR kdebug.h
INSTALLHDR kern_control.h
INSTALLHDR kern_memorystatus.h
INSTALLHDR lctx.h
INSTALLHDR malloc.h
INSTALLHDR mbuf.h
INSTALLHDR mman.h
INSTALLHDR mount.h
INSTALLHDR msg.h
INSTALLHDR msgbuf.h
INSTALLHDR netport.h
INSTALLHDR param.h
INSTALLHDR paths.h
INSTALLHDR pipe.h
INSTALLHDR poll.h
INSTALLHDR proc.h
INSTALLHDR proc_info.h
INSTALLHDR ptrace.h
INSTALLHDR queue.h
INSTALLHDR quota.h
INSTALLHDR random.h
INSTALLHDR reboot.h
INSTALLHDR resource.h
INSTALLHDR resourcevar.h
INSTALLHDR sbuf.h
INSTALLHDR posix_sem.h
INSTALLHDR posix_shm.h
INSTALLHDR sdt.h
INSTALLHDR select.h
INSTALLHDR sem.h
INSTALLHDR semaphore.h
INSTALLHDR shm.h
INSTALLHDR signal.h
INSTALLHDR signalvar.h
INSTALLHDR socket.h
INSTALLHDR socketvar.h
INSTALLHDR sockio.h
INSTALLHDR stat.h
INSTALLHDR sysctl.h
INSTALLHDR syslimits.h
INSTALLHDR syslog.h
INSTALLHDR sys_domain.h
INSTALLHDR termios.h
INSTALLHDR time.h
INSTALLHDR timeb.h
INSTALLHDR times.h
INSTALLHDR tprintf.h
INSTALLHDR trace.h
INSTALLHDR tty.h
INSTALLHDR ttychars.h
INSTALLHDR ttycom.h
INSTALLHDR ttydefaults.h
INSTALLHDR ttydev.h
INSTALLHDR types.h
INSTALLHDR ubc.h
INSTALLHDR ucontext.h
INSTALLHDR ucred.h
INSTALLHDR uio.h
INSTALLHDR un.h
INSTALLHDR unistd.h
INSTALLHDR unpcb.h
INSTALLHDR user.h
INSTALLHDR utfconv.h
INSTALLHDR utsname.h
INSTALLHDR vadvise.h
INSTALLHDR vcmd.h
INSTALLHDR vm.h
INSTALLHDR vmmeter.h
INSTALLHDR vmparam.h
INSTALLHDR vnioctl.h
INSTALLHDR vnode.h
INSTALLHDR vnode_if.h
INSTALLHDR vstat.h
INSTALLHDR wait.h
INSTALLHDR xattr.h
INSTALLHDR _select.h
INSTALLHDR _structs.h
INSTALLHDR _types.h
INSTALLHDR _endian.h
INSTALLHDR domain.h
INSTALLHDR protosw.h
INSTALLHDR spawn.h
INSTALLHDR codesign.h
INSTALLHDR content_protection.h
INSTALLHDR decmpfs.h
INSTALLHDR disklabel.h
INSTALLHDR fileport.h
INSTALLHDR fsctl.h
INSTALLHDR fsgetpath.h
INSTALLHDR fslog.h
INSTALLHDR guarded.h
INSTALLHDR imgsrc.h
INSTALLHDR ipcs.h
INSTALLHDR kas_info.h
INSTALLHDR kern_overrides.h
INSTALLHDR shm_internal.h
INSTALLHDR spawn_internal.h
INSTALLHDR tree.h
INSTALLHDR ux_exception.h
INSTALLHDR process_policy.h
INSTALLHDR proc_uuid_policy.h
INSTALLHDR priv.h
INSTALLHDR syscall.h
INSTALLHDR _posix_availability.h
INSTALLHDR _symbol_aliasing.h
INSTALLHDR appleapiopts.h
INSTALLHDR attr.h
INSTALLHDR buf.h
INSTALLHDR cdefs.h
INSTALLHDR conf.h
INSTALLHDR dir.h
INSTALLHDR dirent.h
INSTALLHDR disk.h
INSTALLHDR disklabel.h
INSTALLHDR dkstat.h
INSTALLHDR errno.h
INSTALLHDR ev.h
INSTALLHDR event.h
INSTALLHDR fcntl.h
INSTALLHDR file.h
INSTALLHDR filio.h
INSTALLHDR ioccom.h
INSTALLHDR ioctl.h
INSTALLHDR ipc.h
INSTALLHDR ioctl_compat.h
INSTALLHDR kernel.h
INSTALLHDR kernel_types.h
INSTALLHDR kern_event.h
INSTALLHDR lctx.h
INSTALLHDR lock.h
INSTALLHDR lockf.h
INSTALLHDR kauth.h
INSTALLHDR kdebug.h
INSTALLHDR md5.h
INSTALLHDR kern_control.h
INSTALLHDR kern_memorystatus.h
INSTALLHDR imgact.h
INSTALLHDR malloc.h
INSTALLHDR namei.h
INSTALLHDR mman.h
INSTALLHDR mbuf.h
INSTALLHDR mount.h
INSTALLHDR netport.h
INSTALLHDR param.h
INSTALLHDR paths.h
INSTALLHDR proc.h
INSTALLHDR queue.h
INSTALLHDR random.h
INSTALLHDR resource.h
INSTALLHDR sbuf.h
INSTALLHDR posix_sem.h
INSTALLHDR posix_shm.h
INSTALLHDR sem.h
INSTALLHDR shm.h
INSTALLHDR select.h
INSTALLHDR signal.h
INSTALLHDR socket.h
INSTALLHDR socketvar.h
INSTALLHDR sockio.h
INSTALLHDR stat.h
INSTALLHDR sysctl.h
INSTALLHDR syslimits.h
INSTALLHDR syslog.h
INSTALLHDR systm.h
INSTALLHDR sys_domain.h
INSTALLHDR time.h
INSTALLHDR types.h
INSTALLHDR ubc.h
INSTALLHDR ucontext.h
INSTALLHDR ucred.h
INSTALLHDR uio.h
INSTALLHDR un.h
INSTALLHDR unistd.h
INSTALLHDR unpcb.h
INSTALLHDR utfconv.h
INSTALLHDR vm.h
INSTALLHDR vmparam.h
INSTALLHDR vnode.h
INSTALLHDR vnode_if.h
INSTALLHDR xattr.h
INSTALLHDR _select.h
INSTALLHDR _structs.h
INSTALLHDR _types.h
INSTALLHDR _endian.h
INSTALLHDR protosw.h
INSTALLHDR domain.h
INSTALLHDR kpi_mbuf.h
INSTALLHDR kpi_socket.h
INSTALLHDR kpi_socketfilter.h
INSTALLHDR ttycom.h
INSTALLHDR termios.h
INSTALLHDR msg.h
INSTALLHDR wait.h
INSTALLHDR spawn.h
INSTALLHDR codesign.h
INSTALLHDR cprotect.h
INSTALLHDR content_protection.h
INSTALLHDR decmpfs.h
INSTALLHDR disktab.h
INSTALLHDR fbt.h
INSTALLHDR fileport.h
INSTALLHDR fsctl.h
INSTALLHDR fslog.h
INSTALLHDR mach_swapon.h
INSTALLHDR msgbuf.h
INSTALLHDR eventvar.h
INSTALLHDR pthread_shims.h
INSTALLHDR quota.h
INSTALLHDR sem_internal.h
INSTALLHDR shm_internal.h
INSTALLHDR signalvar.h
INSTALLHDR tty.h
INSTALLHDR ttychars.h
INSTALLHDR ttydefaults.h
INSTALLHDR ttydev.h
INSTALLHDR user.h
INSTALLHDR vfs_context.h
INSTALLHDR vmmeter.h
INSTALLHDR spawn_internal.h
INSTALLHDR priv.h
INSTALLHDR sysproto.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/sys'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/sys'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/uuid'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/uuid'
INSTALLHDR uuid.h
INSTALLHDR uuid.h
INSTALLHDR uuid.h
INSTALLHDR uuid.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/uuid'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/uuid'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/vfs'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/vfs'
INSTALLHDR vfs_support.h
INSTALLHDR vfs_support.h
INSTALLHDR vfs_support.h
INSTALLHDR vfs_support.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/vfs'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd/vfs'
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/bsd'
make[3]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/nvram'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/nvram'
INSTALLHDR IONVRAMController.h
INSTALLHDR IONVRAMController.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/nvram'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/nvram'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/platform'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/platform'
INSTALLHDR AppleMacIO.h
INSTALLHDR AppleMacIODevice.h
INSTALLHDR AppleNMI.h
INSTALLHDR ApplePlatformExpert.h
INSTALLHDR AppleMacIO.h
INSTALLHDR AppleMacIODevice.h
INSTALLHDR AppleNMI.h
INSTALLHDR ApplePlatformExpert.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/platform'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/platform'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/power'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/power'
INSTALLHDR IOPwrController.h
INSTALLHDR IOPwrController.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/power'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/power'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/pwr_mgt'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/pwr_mgt'
INSTALLHDR IOPMLibDefs.h
INSTALLHDR IOPM.h
INSTALLHDR IOPM.h
INSTALLHDR IOPMLibDefs.h
INSTALLHDR IOPMPowerSource.h
INSTALLHDR IOPMPowerSourceList.h
INSTALLHDR IOPMpowerState.h
INSTALLHDR IOPowerConnection.h
INSTALLHDR RootDomain.h
INSTALLHDR IOPMPrivate.h
INSTALLHDR IOPM.h
INSTALLHDR IOPMLibDefs.h
INSTALLHDR IOPMPowerSource.h
INSTALLHDR IOPMPowerSourceList.h
INSTALLHDR IOPMpowerState.h
INSTALLHDR IOPowerConnection.h
INSTALLHDR RootDomain.h
INSTALLHDR IOPMPrivate.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/pwr_mgt'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/pwr_mgt'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/rtc'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/rtc'
INSTALLHDR IORTCController.h
INSTALLHDR IORTCController.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/rtc'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/rtc'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/system_management'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/system_management'
INSTALLHDR IOWatchDogTimer.h
INSTALLHDR IOWatchDogTimer.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/system_management'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit/system_management'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit'
INSTALLHDR IOBSD.h
INSTALLHDR IOKitKeys.h
INSTALLHDR IOKitServer.h
INSTALLHDR IOReturn.h
INSTALLHDR IOSharedLock.h
INSTALLHDR IOTypes.h
INSTALLHDR OSMessageNotification.h
INSTALLHDR IODataQueueShared.h
INSTALLHDR IOMessage.h
INSTALLHDR IOBSD.h
INSTALLHDR IOBufferMemoryDescriptor.h
INSTALLHDR IOCatalogue.h
INSTALLHDR IOCommand.h
INSTALLHDR IOCommandGate.h
INSTALLHDR IOCommandPool.h
INSTALLHDR IOConditionLock.h
INSTALLHDR IODMACommand.h
INSTALLHDR IODMAController.h
INSTALLHDR IODMAEventSource.h
INSTALLHDR IODataQueue.h
INSTALLHDR IODataQueueShared.h
INSTALLHDR IODeviceMemory.h
INSTALLHDR IODeviceTreeSupport.h
INSTALLHDR IOEventSource.h
INSTALLHDR IOFilterInterruptEventSource.h
INSTALLHDR IOInterleavedMemoryDescriptor.h
INSTALLHDR IOInterruptController.h
INSTALLHDR IOInterruptEventSource.h
INSTALLHDR IOInterrupts.h
INSTALLHDR IOKitDebug.h
INSTALLHDR IOKitKeys.h
INSTALLHDR IOKitServer.h
INSTALLHDR IOLib.h
INSTALLHDR IOLocks.h
INSTALLHDR IOMapper.h
INSTALLHDR IOMemoryCursor.h
INSTALLHDR IOMemoryDescriptor.h
INSTALLHDR IOMessage.h
INSTALLHDR IOMultiMemoryDescriptor.h
INSTALLHDR IONVRAM.h
INSTALLHDR IONotifier.h
INSTALLHDR IOPlatformExpert.h
INSTALLHDR IORangeAllocator.h
INSTALLHDR IORegistryEntry.h
INSTALLHDR IOReportTypes.h
INSTALLHDR IOReturn.h
INSTALLHDR IOService.h
INSTALLHDR IOServicePM.h
INSTALLHDR IOSharedDataQueue.h
INSTALLHDR IOSharedLock.h
INSTALLHDR IOSubMemoryDescriptor.h
INSTALLHDR IOTimeStamp.h
INSTALLHDR IOTimerEventSource.h
INSTALLHDR IOTypes.h
INSTALLHDR IOUserClient.h
INSTALLHDR IOWorkLoop.h
INSTALLHDR OSMessageNotification.h
INSTALLHDR assert.h
INSTALLHDR system.h
INSTALLHDR IOKitKeysPrivate.h
INSTALLHDR IOHibernatePrivate.h
INSTALLHDR IOLocksPrivate.h
INSTALLHDR IOStatistics.h
INSTALLHDR AppleKeyStoreInterface.h
INSTALLHDR IOReportTypes.h
INSTALLHDR AppleKeyStoreInterface.h
INSTALLHDR IOBSD.h
INSTALLHDR IOBufferMemoryDescriptor.h
INSTALLHDR IOCPU.h
INSTALLHDR IOCatalogue.h
INSTALLHDR IOCommand.h
INSTALLHDR IOCommandGate.h
INSTALLHDR IOCommandPool.h
INSTALLHDR IOCommandQueue.h
INSTALLHDR IOConditionLock.h
INSTALLHDR IODMACommand.h
INSTALLHDR IODMAController.h
INSTALLHDR IODMAEventSource.h
INSTALLHDR IODataQueue.h
INSTALLHDR IODataQueueShared.h
INSTALLHDR IODeviceMemory.h
INSTALLHDR IODeviceTreeSupport.h
INSTALLHDR IOEventSource.h
INSTALLHDR IOFilterInterruptEventSource.h
INSTALLHDR IOHibernatePrivate.h
INSTALLHDR IOInterleavedMemoryDescriptor.h
INSTALLHDR IOInterruptController.h
INSTALLHDR IOInterruptEventSource.h
INSTALLHDR IOInterrupts.h
INSTALLHDR IOKitDebug.h
INSTALLHDR IOKitKeys.h
INSTALLHDR IOKitKeysPrivate.h
INSTALLHDR IOKitServer.h
INSTALLHDR IOLib.h
INSTALLHDR IOLocks.h
INSTALLHDR IOLocksPrivate.h
INSTALLHDR IOMapper.h
INSTALLHDR IOMemoryCursor.h
INSTALLHDR IOMemoryDescriptor.h
INSTALLHDR IOMessage.h
INSTALLHDR IOMultiMemoryDescriptor.h
INSTALLHDR IONVRAM.h
INSTALLHDR IONotifier.h
INSTALLHDR IOPlatformExpert.h
INSTALLHDR IOPolledInterface.h
INSTALLHDR IORangeAllocator.h
INSTALLHDR IORegistryEntry.h
INSTALLHDR IOReportTypes.h
INSTALLHDR IOReturn.h
INSTALLHDR IOService.h
INSTALLHDR IOServicePM.h
INSTALLHDR IOSharedDataQueue.h
INSTALLHDR IOSharedLock.h
INSTALLHDR IOStatistics.h
INSTALLHDR IOStatisticsPrivate.h
INSTALLHDR IOSubMemoryDescriptor.h
INSTALLHDR IOSyncer.h
INSTALLHDR IOTimeStamp.h
INSTALLHDR IOTimerEventSource.h
INSTALLHDR IOTypes.h
INSTALLHDR IOUserClient.h
INSTALLHDR IOWorkLoop.h
INSTALLHDR OSMessageNotification.h
INSTALLHDR assert.h
INSTALLHDR system.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit/IOKit'
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/iokit'
make[3]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach/machine'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach/machine'
INSTALLHDR asm.h
INSTALLHDR boolean.h
INSTALLHDR exception.h
INSTALLHDR kern_return.h
INSTALLHDR ndr_def.h
INSTALLHDR rpc.h
INSTALLHDR processor_info.h
INSTALLHDR thread_state.h
INSTALLHDR thread_status.h
INSTALLHDR vm_param.h
INSTALLHDR vm_types.h
INSTALLHDR machine_types.defs
INSTALLHDR syscall_sw.h
INSTALLHDR sdt.h
INSTALLHDR sdt_isa.h
INSTALLHDR asm.h
INSTALLHDR boolean.h
INSTALLHDR exception.h
INSTALLHDR kern_return.h
INSTALLHDR ndr_def.h
INSTALLHDR rpc.h
INSTALLHDR processor_info.h
INSTALLHDR thread_state.h
INSTALLHDR thread_status.h
INSTALLHDR vm_param.h
INSTALLHDR vm_types.h
INSTALLHDR machine_types.defs
INSTALLHDR syscall_sw.h
INSTALLHDR sdt.h
INSTALLHDR sdt_isa.h
INSTALLHDR asm.h
INSTALLHDR boolean.h
INSTALLHDR exception.h
INSTALLHDR kern_return.h
INSTALLHDR ndr_def.h
INSTALLHDR rpc.h
INSTALLHDR processor_info.h
INSTALLHDR thread_state.h
INSTALLHDR thread_status.h
INSTALLHDR vm_param.h
INSTALLHDR vm_types.h
INSTALLHDR machine_types.defs
INSTALLHDR syscall_sw.h
INSTALLHDR sdt.h
INSTALLHDR sdt_isa.h
INSTALLHDR asm.h
INSTALLHDR boolean.h
INSTALLHDR exception.h
INSTALLHDR kern_return.h
INSTALLHDR ndr_def.h
INSTALLHDR rpc.h
INSTALLHDR processor_info.h
INSTALLHDR thread_state.h
INSTALLHDR thread_status.h
INSTALLHDR vm_param.h
INSTALLHDR vm_types.h
INSTALLHDR machine_types.defs
INSTALLHDR syscall_sw.h
INSTALLHDR sdt.h
INSTALLHDR sdt_isa.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach/machine'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach/machine'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach'
INSTALLHDR bootstrap.h
INSTALLHDR boolean.h
INSTALLHDR clock_types.h
INSTALLHDR error.h
INSTALLHDR exception.h
INSTALLHDR exception_types.h
INSTALLHDR host_notify.h
INSTALLHDR host_info.h
INSTALLHDR host_reboot.h
INSTALLHDR host_special_ports.h
INSTALLHDR kern_return.h
INSTALLHDR kmod.h
INSTALLHDR mach_param.h
INSTALLHDR mach_time.h
INSTALLHDR mach_traps.h
INSTALLHDR mach_types.h
INSTALLHDR machine.h
INSTALLHDR mach_syscalls.h
INSTALLHDR memory_object_types.h
INSTALLHDR message.h
INSTALLHDR mig.h
INSTALLHDR mig_errors.h
INSTALLHDR ndr.h
INSTALLHDR notify.h
INSTALLHDR policy.h
INSTALLHDR port.h
INSTALLHDR processor_info.h
INSTALLHDR rpc.h
INSTALLHDR sdt.h
INSTALLHDR semaphore.h
INSTALLHDR shared_memory_server.h
INSTALLHDR shared_region.h
INSTALLHDR std_types.h
INSTALLHDR sync_policy.h
INSTALLHDR syscall_sw.h
INSTALLHDR task_info.h
INSTALLHDR task_policy.h
INSTALLHDR task_special_ports.h
INSTALLHDR thread_info.h
INSTALLHDR thread_policy.h
INSTALLHDR thread_special_ports.h
INSTALLHDR thread_status.h
INSTALLHDR thread_switch.h
INSTALLHDR time_value.h
INSTALLHDR vm_attributes.h
INSTALLHDR vm_behavior.h
INSTALLHDR vm_inherit.h
INSTALLHDR vm_param.h
INSTALLHDR vm_prot.h
INSTALLHDR vm_purgable.h
INSTALLHDR vm_region.h
INSTALLHDR vm_statistics.h
INSTALLHDR vm_sync.h
INSTALLHDR vm_types.h
INSTALLHDR clock_types.defs
INSTALLHDR mach_types.defs
INSTALLHDR std_types.defs
INSTALLHDR audit_triggers.defs
INSTALLHDR clock.defs
INSTALLHDR clock_priv.defs
INSTALLHDR clock_reply.defs
INSTALLHDR exc.defs
INSTALLHDR host_notify_reply.defs
INSTALLHDR host_priv.defs
INSTALLHDR host_security.defs
INSTALLHDR lock_set.defs
INSTALLHDR mach_exc.defs
INSTALLHDR mach_host.defs
INSTALLHDR mach_port.defs
INSTALLHDR mach_vm.defs
INSTALLHDR notify.defs
INSTALLHDR processor.defs
INSTALLHDR processor_set.defs
INSTALLHDR security.defs
INSTALLHDR task.defs
INSTALLHDR task_access.defs
INSTALLHDR telemetry_notification.defs
INSTALLHDR thread_act.defs
INSTALLHDR vm_map.defs
INSTALLHDR mach_interface.h
INSTALLHDR boolean.h
INSTALLHDR clock_types.h
INSTALLHDR error.h
INSTALLHDR exception.h
INSTALLHDR exception_types.h
INSTALLHDR host_notify.h
INSTALLHDR host_info.h
INSTALLHDR host_reboot.h
INSTALLHDR host_special_ports.h
INSTALLHDR kern_return.h
INSTALLHDR kmod.h
INSTALLHDR mach_param.h
INSTALLHDR mach_time.h
INSTALLHDR mach_types.h
INSTALLHDR machine.h
INSTALLHDR memory_object_types.h
INSTALLHDR message.h
INSTALLHDR mig.h
INSTALLHDR mig_errors.h
INSTALLHDR ndr.h
INSTALLHDR notify.h
INSTALLHDR policy.h
INSTALLHDR port.h
INSTALLHDR processor_info.h
INSTALLHDR rpc.h
INSTALLHDR sdt.h
INSTALLHDR semaphore.h
INSTALLHDR shared_memory_server.h
INSTALLHDR shared_region.h
INSTALLHDR std_types.h
INSTALLHDR sync_policy.h
INSTALLHDR syscall_sw.h
INSTALLHDR task_info.h
INSTALLHDR task_policy.h
INSTALLHDR task_special_ports.h
INSTALLHDR thread_info.h
INSTALLHDR thread_policy.h
INSTALLHDR thread_special_ports.h
INSTALLHDR thread_status.h
INSTALLHDR time_value.h
INSTALLHDR vm_attributes.h
INSTALLHDR vm_behavior.h
INSTALLHDR vm_inherit.h
INSTALLHDR vm_param.h
INSTALLHDR vm_prot.h
INSTALLHDR vm_purgable.h
INSTALLHDR vm_region.h
INSTALLHDR vm_statistics.h
INSTALLHDR vm_sync.h
INSTALLHDR vm_types.h
INSTALLHDR clock_types.defs
INSTALLHDR mach_types.defs
INSTALLHDR std_types.defs
INSTALLHDR audit_triggers.defs
INSTALLHDR clock.defs
INSTALLHDR clock_priv.defs
INSTALLHDR clock_reply.defs
INSTALLHDR exc.defs
INSTALLHDR host_notify_reply.defs
INSTALLHDR host_priv.defs
INSTALLHDR host_security.defs
INSTALLHDR lock_set.defs
INSTALLHDR mach_exc.defs
INSTALLHDR mach_host.defs
INSTALLHDR mach_port.defs
INSTALLHDR mach_vm.defs
INSTALLHDR notify.defs
INSTALLHDR processor.defs
INSTALLHDR processor_set.defs
INSTALLHDR security.defs
INSTALLHDR task.defs
INSTALLHDR task_access.defs
INSTALLHDR telemetry_notification.defs
INSTALLHDR thread_act.defs
INSTALLHDR vm_map.defs
INSTALLHDR clock.h
INSTALLHDR clock_priv.h
INSTALLHDR host_priv.h
INSTALLHDR host_security.h
INSTALLHDR lock_set.h
INSTALLHDR mach_host.h
INSTALLHDR mach_port.h
INSTALLHDR mach_vm.h
INSTALLHDR memory_object_control.h
INSTALLHDR memory_object_name.h
INSTALLHDR processor.h
INSTALLHDR processor_set.h
INSTALLHDR security.h
INSTALLHDR task.h
INSTALLHDR task_access.h
INSTALLHDR thread_act.h
INSTALLHDR upl.h
INSTALLHDR vm_map.h
INSTALLHDR audit_triggers_server.h
INSTALLHDR clock_reply_server.h
INSTALLHDR exc_server.h
INSTALLHDR mach_exc_server.h
INSTALLHDR memory_object_server.h
INSTALLHDR memory_object_default_server.h
INSTALLHDR notify_server.h
INSTALLHDR task_access_server.h
INSTALLHDR telemetry_notification_server.h
INSTALLHDR bootstrap.h
INSTALLHDR boolean.h
INSTALLHDR clock_types.h
INSTALLHDR error.h
INSTALLHDR exception.h
INSTALLHDR exception_types.h
INSTALLHDR host_notify.h
INSTALLHDR host_info.h
INSTALLHDR host_reboot.h
INSTALLHDR host_special_ports.h
INSTALLHDR kern_return.h
INSTALLHDR kmod.h
INSTALLHDR mach_param.h
INSTALLHDR mach_time.h
INSTALLHDR mach_traps.h
INSTALLHDR mach_types.h
INSTALLHDR machine.h
INSTALLHDR mach_syscalls.h
INSTALLHDR memory_object_types.h
INSTALLHDR message.h
INSTALLHDR mig.h
INSTALLHDR mig_errors.h
INSTALLHDR ndr.h
INSTALLHDR notify.h
INSTALLHDR policy.h
INSTALLHDR port.h
INSTALLHDR processor_info.h
INSTALLHDR rpc.h
INSTALLHDR sdt.h
INSTALLHDR semaphore.h
INSTALLHDR shared_memory_server.h
INSTALLHDR shared_region.h
INSTALLHDR std_types.h
INSTALLHDR sync_policy.h
INSTALLHDR syscall_sw.h
INSTALLHDR task_info.h
INSTALLHDR task_policy.h
INSTALLHDR task_special_ports.h
INSTALLHDR thread_info.h
INSTALLHDR thread_policy.h
INSTALLHDR thread_special_ports.h
INSTALLHDR thread_status.h
INSTALLHDR thread_switch.h
INSTALLHDR time_value.h
INSTALLHDR vm_attributes.h
INSTALLHDR vm_behavior.h
INSTALLHDR vm_inherit.h
INSTALLHDR vm_param.h
INSTALLHDR vm_prot.h
INSTALLHDR vm_purgable.h
INSTALLHDR vm_region.h
INSTALLHDR vm_statistics.h
INSTALLHDR vm_sync.h
INSTALLHDR vm_types.h
INSTALLHDR clock_types.defs
INSTALLHDR mach_types.defs
INSTALLHDR std_types.defs
INSTALLHDR audit_triggers.defs
INSTALLHDR clock.defs
INSTALLHDR clock_priv.defs
INSTALLHDR clock_reply.defs
INSTALLHDR exc.defs
INSTALLHDR host_notify_reply.defs
INSTALLHDR host_priv.defs
INSTALLHDR host_security.defs
INSTALLHDR lock_set.defs
INSTALLHDR mach_exc.defs
INSTALLHDR mach_host.defs
INSTALLHDR mach_port.defs
INSTALLHDR mach_vm.defs
INSTALLHDR notify.defs
INSTALLHDR processor.defs
INSTALLHDR processor_set.defs
INSTALLHDR security.defs
INSTALLHDR task.defs
INSTALLHDR task_access.defs
INSTALLHDR telemetry_notification.defs
INSTALLHDR thread_act.defs
INSTALLHDR vm_map.defs
INSTALLHDR mach_interface.h
INSTALLHDR boolean.h
INSTALLHDR clock_types.h
INSTALLHDR error.h
INSTALLHDR exception.h
INSTALLHDR exception_types.h
INSTALLHDR host_notify.h
INSTALLHDR host_info.h
INSTALLHDR host_reboot.h
INSTALLHDR host_special_ports.h
INSTALLHDR kern_return.h
INSTALLHDR kmod.h
INSTALLHDR mach_param.h
INSTALLHDR mach_time.h
INSTALLHDR mach_types.h
INSTALLHDR machine.h
INSTALLHDR memory_object_types.h
INSTALLHDR message.h
INSTALLHDR mig.h
INSTALLHDR mig_errors.h
INSTALLHDR ndr.h
INSTALLHDR notify.h
INSTALLHDR policy.h
INSTALLHDR port.h
INSTALLHDR processor_info.h
INSTALLHDR rpc.h
INSTALLHDR sdt.h
INSTALLHDR semaphore.h
INSTALLHDR shared_memory_server.h
INSTALLHDR shared_region.h
INSTALLHDR std_types.h
INSTALLHDR sync_policy.h
INSTALLHDR syscall_sw.h
INSTALLHDR task_info.h
INSTALLHDR task_policy.h
INSTALLHDR task_special_ports.h
INSTALLHDR thread_info.h
INSTALLHDR thread_policy.h
INSTALLHDR thread_special_ports.h
INSTALLHDR thread_status.h
INSTALLHDR time_value.h
INSTALLHDR vm_attributes.h
INSTALLHDR vm_behavior.h
INSTALLHDR vm_inherit.h
INSTALLHDR vm_param.h
INSTALLHDR vm_prot.h
INSTALLHDR vm_purgable.h
INSTALLHDR vm_region.h
INSTALLHDR vm_statistics.h
INSTALLHDR vm_sync.h
INSTALLHDR vm_types.h
INSTALLHDR clock_types.defs
INSTALLHDR mach_types.defs
INSTALLHDR std_types.defs
INSTALLHDR audit_triggers.defs
INSTALLHDR clock.defs
INSTALLHDR clock_priv.defs
INSTALLHDR clock_reply.defs
INSTALLHDR exc.defs
INSTALLHDR host_notify_reply.defs
INSTALLHDR host_priv.defs
INSTALLHDR host_security.defs
INSTALLHDR lock_set.defs
INSTALLHDR mach_exc.defs
INSTALLHDR mach_host.defs
INSTALLHDR mach_port.defs
INSTALLHDR mach_vm.defs
INSTALLHDR notify.defs
INSTALLHDR processor.defs
INSTALLHDR processor_set.defs
INSTALLHDR security.defs
INSTALLHDR task.defs
INSTALLHDR task_access.defs
INSTALLHDR telemetry_notification.defs
INSTALLHDR thread_act.defs
INSTALLHDR vm_map.defs
INSTALLHDR clock.h
INSTALLHDR clock_priv.h
INSTALLHDR host_priv.h
INSTALLHDR host_security.h
INSTALLHDR lock_set.h
INSTALLHDR mach_host.h
INSTALLHDR mach_port.h
INSTALLHDR mach_vm.h
INSTALLHDR memory_object_control.h
INSTALLHDR memory_object_name.h
INSTALLHDR processor.h
INSTALLHDR processor_set.h
INSTALLHDR security.h
INSTALLHDR task.h
INSTALLHDR task_access.h
INSTALLHDR thread_act.h
INSTALLHDR upl.h
INSTALLHDR vm_map.h
INSTALLHDR audit_triggers_server.h
INSTALLHDR clock_reply_server.h
INSTALLHDR exc_server.h
INSTALLHDR mach_exc_server.h
INSTALLHDR memory_object_server.h
INSTALLHDR memory_object_default_server.h
INSTALLHDR notify_server.h
INSTALLHDR task_access_server.h
INSTALLHDR telemetry_notification_server.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/device'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/device'
INSTALLHDR device_types.h
INSTALLHDR device_port.h
INSTALLHDR device_types.defs
INSTALLHDR device.defs
INSTALLHDR device_types.h
INSTALLHDR device_port.h
INSTALLHDR device_types.defs
INSTALLHDR device.defs
INSTALLHDR device_types.h
INSTALLHDR device_port.h
INSTALLHDR device_types.defs
INSTALLHDR device.defs
INSTALLHDR device_types.h
INSTALLHDR device_port.h
INSTALLHDR device_types.defs
INSTALLHDR device.defs
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/device'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/device'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/default_pager'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/default_pager'
INSTALLHDR default_pager_types.h
INSTALLHDR default_pager_alerts.defs
INSTALLHDR default_pager_object.h
INSTALLHDR default_pager_types.h
INSTALLHDR default_pager_alerts.defs
INSTALLHDR default_pager_object.h
INSTALLHDR default_pager_types.h
INSTALLHDR default_pager_alerts.defs
INSTALLHDR default_pager_object.h
INSTALLHDR default_pager_types.h
INSTALLHDR default_pager_alerts.defs
INSTALLHDR default_pager_object.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/default_pager'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/default_pager'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach_debug'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach_debug'
INSTALLHDR mach_debug.h
INSTALLHDR hash_info.h
INSTALLHDR ipc_info.h
INSTALLHDR vm_info.h
INSTALLHDR zone_info.h
INSTALLHDR page_info.h
INSTALLHDR mach_debug_types.h
INSTALLHDR lockgroup_info.h
INSTALLHDR mach_debug_types.defs
INSTALLHDR mach_debug.h
INSTALLHDR hash_info.h
INSTALLHDR ipc_info.h
INSTALLHDR vm_info.h
INSTALLHDR zone_info.h
INSTALLHDR page_info.h
INSTALLHDR mach_debug_types.h
INSTALLHDR lockgroup_info.h
INSTALLHDR mach_debug_types.defs
INSTALLHDR mach_debug.h
INSTALLHDR hash_info.h
INSTALLHDR ipc_info.h
INSTALLHDR vm_info.h
INSTALLHDR zone_info.h
INSTALLHDR page_info.h
INSTALLHDR mach_debug_types.h
INSTALLHDR lockgroup_info.h
INSTALLHDR mach_debug_types.defs
INSTALLHDR mach_debug.h
INSTALLHDR hash_info.h
INSTALLHDR ipc_info.h
INSTALLHDR vm_info.h
INSTALLHDR zone_info.h
INSTALLHDR page_info.h
INSTALLHDR mach_debug_types.h
INSTALLHDR lockgroup_info.h
INSTALLHDR mach_debug_types.defs
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach_debug'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/mach_debug'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kern'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kern'
INSTALLHDR exc_resource.h
INSTALLHDR affinity.h
INSTALLHDR assert.h
INSTALLHDR audit_sessionport.h
INSTALLHDR call_entry.h
INSTALLHDR clock.h
INSTALLHDR cpu_number.h
INSTALLHDR cpu_data.h
INSTALLHDR debug.h
INSTALLHDR extmod_statistics.h
INSTALLHDR ipc_mig.h
INSTALLHDR ipc_misc.h
INSTALLHDR kalloc.h
INSTALLHDR kext_alloc.h
INSTALLHDR kern_types.h
INSTALLHDR kpc.h
INSTALLHDR ledger.h
INSTALLHDR lock.h
INSTALLHDR locks.h
INSTALLHDR host.h
INSTALLHDR mach_param.h
INSTALLHDR macro_help.h
INSTALLHDR page_decrypt.h
INSTALLHDR pms.h
INSTALLHDR processor.h
INSTALLHDR queue.h
INSTALLHDR sched_prim.h
INSTALLHDR simple_lock.h
INSTALLHDR startup.h
INSTALLHDR task.h
INSTALLHDR telemetry.h
INSTALLHDR thread.h
INSTALLHDR thread_call.h
INSTALLHDR timer_call.h
INSTALLHDR wait_queue.h
INSTALLHDR zalloc.h
INSTALLHDR exc_resource.h
INSTALLHDR affinity.h
INSTALLHDR assert.h
INSTALLHDR audit_sessionport.h
INSTALLHDR call_entry.h
INSTALLHDR clock.h
INSTALLHDR cpu_number.h
INSTALLHDR cpu_data.h
INSTALLHDR debug.h
INSTALLHDR extmod_statistics.h
INSTALLHDR ipc_mig.h
INSTALLHDR ipc_misc.h
INSTALLHDR kalloc.h
INSTALLHDR kext_alloc.h
INSTALLHDR kern_types.h
INSTALLHDR kpc.h
INSTALLHDR ledger.h
INSTALLHDR lock.h
INSTALLHDR locks.h
INSTALLHDR host.h
INSTALLHDR mach_param.h
INSTALLHDR macro_help.h
INSTALLHDR page_decrypt.h
INSTALLHDR pms.h
INSTALLHDR processor.h
INSTALLHDR queue.h
INSTALLHDR sched_prim.h
INSTALLHDR simple_lock.h
INSTALLHDR startup.h
INSTALLHDR task.h
INSTALLHDR telemetry.h
INSTALLHDR thread.h
INSTALLHDR thread_call.h
INSTALLHDR timer_call.h
INSTALLHDR wait_queue.h
INSTALLHDR zalloc.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kern'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kern'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/ipc'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/ipc'
INSTALLHDR ipc_types.h
INSTALLHDR ipc_types.h
INSTALLHDR ipc_port.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/ipc'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/ipc'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/machine'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/machine'
INSTALLHDR cpu_capabilities.h
INSTALLHDR cpu_number.h
INSTALLHDR io_map_entries.h
INSTALLHDR lock.h
INSTALLHDR locks.h
INSTALLHDR machine_cpuid.h
INSTALLHDR machine_routines.h
INSTALLHDR machine_kpc.h
INSTALLHDR pal_routines.h
INSTALLHDR pal_hibernate.h
INSTALLHDR simple_lock.h
INSTALLHDR cpu_capabilities.h
INSTALLHDR cpu_capabilities.h
INSTALLHDR cpu_number.h
INSTALLHDR io_map_entries.h
INSTALLHDR lock.h
INSTALLHDR locks.h
INSTALLHDR machine_cpuid.h
INSTALLHDR machine_routines.h
INSTALLHDR machine_kpc.h
INSTALLHDR pal_routines.h
INSTALLHDR pal_hibernate.h
INSTALLHDR simple_lock.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/machine'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/machine'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/UserNotification'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/UserNotification'
INSTALLHDR KUNCUserNotifications.h
INSTALLHDR UNDTypes.h
INSTALLHDR UNDTypes.defs
INSTALLHDR UNDRequest.defs
INSTALLHDR UNDReply.defs
INSTALLHDR UNDTypes.h
INSTALLHDR UNDTypes.defs
INSTALLHDR UNDRequest.defs
INSTALLHDR UNDReply.defs
INSTALLHDR KUNCUserNotifications.h
INSTALLHDR UNDTypes.h
INSTALLHDR UNDTypes.defs
INSTALLHDR UNDRequest.defs
INSTALLHDR UNDReply.defs
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/UserNotification'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/UserNotification'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/gssd'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/gssd'
INSTALLHDR gssd_mach_types.h
INSTALLHDR gssd_mach.defs
INSTALLHDR gssd_mach.h
INSTALLHDR gssd_mach_types.h
INSTALLHDR gssd_mach.defs
INSTALLHDR gssd_mach_types.h
INSTALLHDR gssd_mach.defs
INSTALLHDR gssd_mach.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/gssd'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/gssd'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kextd'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kextd'
INSTALLHDR kextd_mach.defs
INSTALLHDR kextd_mach.h
INSTALLHDR kextd_mach.defs
INSTALLHDR kextd_mach.defs
INSTALLHDR kextd_mach.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kextd'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kextd'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/lockd'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/lockd'
INSTALLHDR lockd_mach_types.h
INSTALLHDR lockd_mach.defs
INSTALLHDR lockd_mach.h
INSTALLHDR lockd_mach_types.h
INSTALLHDR lockd_mach.defs
INSTALLHDR lockd_mach_types.h
INSTALLHDR lockd_mach.defs
INSTALLHDR lockd_mach.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/lockd'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/lockd'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/vm'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/vm'
INSTALLHDR pmap.h
INSTALLHDR vm_fault.h
INSTALLHDR vm_kern.h
INSTALLHDR vm_map.h
INSTALLHDR vm_options.h
INSTALLHDR vm_pageout.h
INSTALLHDR vm_protos.h
INSTALLHDR vm_shared_region.h
INSTALLHDR WKdm_new.h
INSTALLHDR pmap.h
INSTALLHDR vm_fault.h
INSTALLHDR vm_kern.h
INSTALLHDR vm_map.h
INSTALLHDR vm_options.h
INSTALLHDR vm_pageout.h
INSTALLHDR vm_protos.h
INSTALLHDR vm_shared_region.h
INSTALLHDR WKdm_new.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/vm'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/vm'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/libsa'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/libsa'
INSTALLHDR string.h
INSTALLHDR string.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/libsa'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/libsa'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kdp'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kdp'
INSTALLHDR kdp_callout.h
INSTALLHDR kdp_en_debugger.h
INSTALLHDR kdp_callout.h
INSTALLHDR kdp_en_debugger.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kdp'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kdp'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/pmc'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/pmc'
INSTALLHDR pmc.h
INSTALLHDR pmc.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/pmc'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/pmc'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kperf'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kperf'
INSTALLHDR context.h
INSTALLHDR timetrigger.h
INSTALLHDR pet.h
INSTALLHDR kperfbsd.h
INSTALLHDR action.h
INSTALLHDR kperf.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kperf'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk/kperf'
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/osfmk'
make[3]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert/pexpert'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert/pexpert/machine'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert/pexpert/machine'
INSTALLHDR boot.h
INSTALLHDR protos.h
INSTALLHDR boot.h
INSTALLHDR protos.h
INSTALLHDR boot.h
INSTALLHDR protos.h
INSTALLHDR boot.h
INSTALLHDR protos.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert/pexpert/machine'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert/pexpert/machine'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert/pexpert'
INSTALLHDR boot.h
INSTALLHDR protos.h
INSTALLHDR pexpert.h
INSTALLHDR boot.h
INSTALLHDR protos.h
INSTALLHDR pexpert.h
INSTALLHDR device_tree.h
INSTALLHDR boot.h
INSTALLHDR protos.h
INSTALLHDR pexpert.h
INSTALLHDR boot.h
INSTALLHDR protos.h
INSTALLHDR pexpert.h
INSTALLHDR device_tree.h
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert/pexpert'
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert/pexpert'
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/pexpert'
make[3]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern'
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/machine'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/machine'
INSTALLHDR OSByteOrder.h
INSTALLHDR OSByteOrder.h
INSTALLHDR OSByteOrder.h
INSTALLHDR OSByteOrder.h
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/machine'
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/machine'
make[5]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/c++'
make[6]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/c++'
INSTALLHDR OSArray.h
INSTALLHDR OSBoolean.h
INSTALLHDR OSCollection.h
INSTALLHDR OSCollectionIterator.h
INSTALLHDR OSContainers.h
INSTALLHDR OSCPPDebug.h
INSTALLHDR OSData.h
INSTALLHDR OSDictionary.h
INSTALLHDR OSEndianTypes.h
unifdef: /private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/libkern/libkern/c++//OSEndianTypes.h: 187: Premature EOF (#if line 125 depth 1)
unifdef: Output may be truncated
Parse failure for /private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/libkern/libkern/c++//OSEndianTypes.h
/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/makedefs/MakeInc.rule:112: recipe for target '/nix/store/h18g2pnxyvfvac7m8a99v3b7fk7gg6ww-xnu-osx-10.9.5//System/Library/Frameworks/Kernel.framework/Versions/A/Headers/libkern/c++/OSEndianTypes.h' failed
make[6]: *** [/nix/store/h18g2pnxyvfvac7m8a99v3b7fk7gg6ww-xnu-osx-10.9.5//System/Library/Frameworks/Kernel.framework/Versions/A/Headers/libkern/c++/OSEndianTypes.h] Error 1
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/c++'
/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/makedefs/MakeInc.dir:64: recipe for target 'build_installhdrs_mi' failed
make[5]: *** [build_installhdrs_mi] Error 2
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/c++'
/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/makedefs/MakeInc.dir:64: recipe for target 'build_installhdrs_mi_recurse_into_c++' failed
make[4]: *** [build_installhdrs_mi_recurse_into_c++] Error 2
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern'
/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/makedefs/MakeInc.dir:64: recipe for target 'build_installhdrs_mi_recurse_into_libkern' failed
make[3]: *** [build_installhdrs_mi_recurse_into_libkern] Error 2
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern'
/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/makedefs/MakeInc.dir:64: recipe for target 'build_installhdrs_mi_recurse_into_libkern' failed
make[2]: *** [build_installhdrs_mi_recurse_into_libkern] Error 2
make[2]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64'
/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/makedefs/MakeInc.top:308: recipe for target 'build_installhdrs_mi_bootstrap_RELEASE^X86_64^NONE' failed
make[1]: *** [build_installhdrs_mi_bootstrap_RELEASE^X86_64^NONE] Error 2
make[1]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4'
Makefile:137: recipe for target 'installhdrs' failed
make: *** [installhdrs] Error 2
builder for ‘/nix/store/2jp5m53957lir7a42881qhx46j465pxa-xnu-osx-10.9.5.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/7ny3vxsv550lks4sfy95facx54hcs8yf-Libsystem-osx-10.9.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/30p9gxdmmb1fa1mrczndqqcr14bhyn27-configd-osx-10.8.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/39qaz2dqqwg0a1jx87a0klrg6gm35p9g-clang-wrapper-9.9.9.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/w2axc4qsw9ksy34vrj5b7nl7mydmiy33-perl-5.22.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/y6s1mjpavckzvr1v5zizmy9kx26wa29z-perl-5.22.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0ssg98k6v1zzsg2vcw1ppwf9jipmgbzx-python-2.7.11.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/wq3gdd2pzs5x2aq468d2ib8nd56b59vk-python-2.7.11.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/grv1ia6pnamzhnmmdm99j1av6r6302q1-stdenv-darwin-boot-2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/sizn1xqyv8qldyp002zyfd3jhzq11m6j-stdenv-darwin-boot-3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/hs6hsjb3n5vih0j9dr8y8yibkjx5fdyx-stdenv-darwin.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/55ha1dlg344jfym2b2hi9dbdp3zn4nq4-json-glib-1.2.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/55ha1dlg344jfym2b2hi9dbdp3zn4nq4-json-glib-1.2.0.drv’ failed
```
