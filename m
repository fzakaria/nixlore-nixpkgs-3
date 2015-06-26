From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Merge pure-darwin stdenv
Date: Fri, 26 Jun 2015 23:36:15 +0000
Message-ID: <8363.c115918498@nixpkgs.nixlore.dev>
In-Reply-To: <8363@nixpkgs.nixlore.dev>
References: <8363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8363#issuecomment-115918498
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wiped my `/nix`, reinstalled nix with sandbox disabled in `/etc/nix/nix.conf`, and tried building perl:

```
λ nix-build ~/src/nixpkgs -A perl520 --option build-use-substitutes false --option build-use-chroot true
these derivations will be built:
  /nix/store/sm35q6rvx22kkrm5346r9yyn2z7ciyrv-trivial-bootstrap-tools.drv
  /nix/store/yigakrj2n236z026n1a03swzzadd5spy-stdenv-darwin-boot-0.drv
  /nix/store/j9m7rhs1f0s0y41smmpdg3y1a8506ldl-mirrors-list.drv
  /nix/store/pjw2sikip2vsqlcva2vs6wdzm7zf5b0x-openssl-1.0.1o.tar.gz.drv
  /nix/store/cq0mk7ajk6pp4wvjk088axhxrwbx0awm-perl-5.20.2.tar.gz.drv
  /nix/store/wgh4fagf8izq81mw5b46zh1wxg9w40nz-CLTools_Executables_OSX109.pkg.drv
  /nix/store/9kffy24d976kvbj5h8s2l8h9gdyymn3p-CLTools_Executables_OSX109.drv
  /nix/store/gj0kp28hzwb1z3jxpcdks7qa6g7l96bi-clang-wrapper-9.9.9.drv
  /nix/store/rq24j19iyp8pqh82a3rkpnqzf007pza7-stdenv-darwin-boot-1.drv
  /nix/store/q64yz4xsz4v8b363r8h8sgkg94zxcsdn-perl-5.20.2.drv
  /nix/store/4cc9bs3fs0bmhajp4wp7zdi401ilsmpi-openssl-1.0.1o.drv
  /nix/store/dpbwsa8kc7kclrldrgmfkjid1a96y0v8-curl-7.43.0.tar.bz2.drv
  /nix/store/1mq4ymwj52gabp0qdbjab9d0kwzqf3zs-libssh2-1.6.0.tar.gz.drv
  /nix/store/rimcg2a86rdrs9097wc1rryc1iy1vpsp-zlib-1.2.8.tar.gz.drv
  /nix/store/v50cr5czs0nyjbwv3llg9ai6l7d3w95p-zlib-1.2.8.drv
  /nix/store/gcnjjrcysbd4rla7hirchzai144gbkki-libssh2-1.6.0.drv
  /nix/store/47wx2jngpsnmhg9vn0zibvzmpv3zjsqc-curl-7.43.0.drv
  /nix/store/ljdvgsjfl9swffms12avjbz9d9mz90dn-mirrors-list.drv
  /nix/store/2x06h3s09bn4frdj4xsa8d6rl8k2gsaf-xz-5.2.1.tar.bz2.drv
  /nix/store/6r19iq2p40dcnlprvq8kb4c11gysksgx-xz-5.2.1.drv
  /nix/store/f23m5si4g0a40475jw2pd17jbndjg3fs-sed-4.2.2.tar.bz2.drv
  /nix/store/k92bm8xyi4jwam74ckbv4ivskf1hws6w-gnused-4.2.2.drv
  /nix/store/p5x566gwwc1dxyn2j0kk03471di020gb-stdenv-darwin-boot-2.drv
  /nix/store/5dimjqy8vznk4clz8z36dmwrk1mqjwmh-mirrors-list.drv
  /nix/store/vkbqq1k9wf266gka20njk2x11hz5kb0a-perl-5.20.2.drv
  /nix/store/2zpc8k9aylly806sv8fp07iww7w2k1yv-openssl-1.0.1o.drv
  /nix/store/p7w0kgchbs2653v2h3hhr4zv4hzaa6dq-zlib-1.2.8.drv
  /nix/store/5zbyilsyfc4jy3j9k7mp839c3k01058l-libssh2-1.6.0.drv
  /nix/store/gifkr0jlzvz2gk5wazpl6yvljfsahrk3-curl-7.43.0.drv
  /nix/store/00ci0mz1ih0fildf4rvij99bvh84h8ns-diffutils-3.3.tar.xz.drv
  /nix/store/026d2vv6nafajiqvc0syzp1wnrrg4x5c-grep-2.21.tar.xz.drv
  /nix/store/0b8mkmpd3kdjdr4r5jb9qvd38hxx8nrd-bash43-038.drv
  /nix/store/0hz55jh0adypc5977fzm6w9015pp77yc-bash43-023.drv
  /nix/store/lajyxxh2is8mxg49qj6vgwpgckg6dlrr-patch-2.7.5.tar.xz.drv
  /nix/store/zxs8p0slrl349vmwfyi1syy6vw6wjy8k-ed-1.10.tar.bz2.drv
  /nix/store/nnbd6jxydc8yj9588h9az6mpvvdg0p89-ed-1.10.drv
  /nix/store/0sap1rmb7vnvmcqik1fi9l0r8rq4iid2-patch-2.7.5.drv
  /nix/store/13mgcgr3j2rjqzjnrbvcn9wzg908xjpb-libedit-20150325-3.1.tar.gz.drv
  /nix/store/zhfzq4h2n5jycr7xsgq6jj56vz91b08w-bzip2-1.0.6.tar.gz.drv
  /nix/store/8n1462gla5gr820r7dd182knwxw2y56q-bzip2-1.0.6.drv
  /nix/store/qxc5wmfjf554gxpyhk0sp33n84602bzk-Python-2.7.10.tar.xz.drv
  /nix/store/186g0mfm22fl7idni734arxhjcjqwa1l-python-2.7.10.drv
  /nix/store/1f74c6pn60n5b1v9rxvrszppmld68h3y-bash43-025.drv
  /nix/store/1gkxddi93ygqxczpiiq8g37hlb99q91i-bash43-032.drv
  /nix/store/1jhbgz9hga8lipxxrcdy1xkvrwj7sabm-bash43-014.drv
  /nix/store/20hvrbj7m742mxi3b3bi1fcwxvjx6aml-expat-2.1.0.tar.gz.drv
  /nix/store/26yx7b962cszyrccs3gz101rra5mpqjf-libcxxabi-3.6.1.src.tar.xz.drv
  /nix/store/2v0p9izmqw8pyibz5qra08p7a9cm5sm6-coreutils-8.23.tar.xz.drv
  /nix/store/2y0wwxmw3vzi1z5yzdf9i6imlyixva3k-bash43-010.drv
  /nix/store/331mgsf70bx00y3j0jzdc3b740fmynpg-libiconv-41.tar.gz.drv
  /nix/store/3b7jdh8fn5wyzf51a5nmmqs304a0xj2k-libiconv-41.drv
  /nix/store/3n6ds80sjqf85pm7wln58z6xqm16lmzl-bash43-036.drv
  /nix/store/3pkbv35ajww55bsa24fcsw2bidncpgh6-bash43-003.drv
  /nix/store/441wb4hyg8l3s5v34708w1dlkgbmp2v3-59d21d2c793c51d205c8b4ab14b9b28e63c72445.tar.gz.drv
  /nix/store/96fh4bqqznwczhk1sf5sz723blhvzdhb-automake-1.15.tar.xz.drv
  /nix/store/k5iyhcd1rqrn4s4pxk6383n7gcah75n7-autoconf-2.69.tar.xz.drv
  /nix/store/agysamcspwr9gv7li2h6znb7h8pkz7hr-m4-1.4.17.tar.bz2.drv
  /nix/store/mwvld1m8qlh5lm98zbc00ch53zcckygm-gnum4-1.4.17.drv
  /nix/store/vc84pyaigq6p4yhwifyfzszlpj49mm2q-autoconf-2.69.drv
  /nix/store/9a2hpqxsiyifb6szzcv7178zm0nc8698-automake-1.15.drv
  /nix/store/iz5v7basb90mjznwf6acbx9qss6dik3z-libtool-2.4.6.tar.gz.drv
  /nix/store/6h02dhkmk7argnh5is1zb4vyqhs2a3hz-help2man-1.47.1.tar.xz.drv
  /nix/store/a1lhdskymx1kk4ylj5h0ld7gsfi72nrr-hook.drv
  /nix/store/4bwyfdwcc5grjqjzlabpgxdbcqi7j7s7-xz-5.2.1.tar.bz2.drv
  /nix/store/898zlmhaz4n87gdgpgx204xmn753rj6h-xz-5.2.1.drv
  /nix/store/gh1cm23cp44rvv6my3q5ymng80af7058-gettext-0.19.4.tar.gz.drv
  /nix/store/lvyw1y57fsg4bmwl7n5a8hgx9sdpacb6-gettext-0.19.4.drv
  /nix/store/f20px91hscqpbjs25lhyh57qhja6i46f-gettext-1.05.tar.gz.drv
  /nix/store/sjbg1cimfyq1wnlcs2nyli7nigvgzd63-perl-LocaleGettext-1.05.drv
  /nix/store/zfiig9jgaqh274vw2nk7gqb3mxxpxblj-help2man-1.47.1.drv
  /nix/store/ahdm1i466biy2daim2rj5njb7mpr8crf-libtool-2.4.6.drv
  /nix/store/ffjqmmyis14gnjb5175wrs37kldi1a5a-libcxx-3.6.1.src.tar.xz.drv
  /nix/store/ir4cvd2sjj1z69isaq1rr8flhh4614nv-llvm-3.6.1.src.tar.xz.drv
  /nix/store/8xl2afafxw98nzdhrkky3dmvqcgf7bqz-cmake-3.2.2.tar.gz.drv
  /nix/store/fykbnz5jgpvk34zj5ax29yy96hw8fn1l-libarchive-3.1.2.tar.gz.drv
  /nix/store/gbq1pb4fvin9k9wsy2qba6mr28ws0cv9-sharutils-4.11.1.tar.bz2.drv
  /nix/store/cf6cw404kasjznp1vlsm5hz3c4ghn0vh-gmp-5.1.3.tar.bz2.drv
  /nix/store/q94bnzr954b34dnq4z47h0aigsdf4l8k-gmp-5.1.3.drv
  /nix/store/gbyz0ayv9x95r0pq1mgmr9yfj1s48sxl-coreutils-8.23.drv
  /nix/store/hzma2hybca86c67yg8m506jplqn8pg0k-sharutils-4.11.1.drv
  /nix/store/llgfv5lff088fn9kfwmqz5yhrdalilnr-libxml2-2.9.2.tar.gz.drv
  /nix/store/w3lxh2gjpl3x6yn0g9h7qgwwbd312azx-hook.drv
  /nix/store/rpjxvkgccr1jyad1607ab57hzw0illln-libxml2-2.9.2.drv
  /nix/store/v0lf8p284rypwpnagr62h5dww23kxrqv-libarchive-3.1.2.drv
  /nix/store/x46z01ms7v3zz3wpf8510f0kzx5v14r0-expat-2.1.0.drv
  /nix/store/gyqm5f4cfw5yqyic6am1ivq686dkhsn9-adv_cmds-153.tar.gz.drv
  /nix/store/zflawsj0vcimp2m2pm1gnxj41hcdsjgs-adv_cmds-153.drv
  /nix/store/p4mnwx9bgyyhk60a6g7s087jg7i1lh4v-cmake-3.2.2.drv
  /nix/store/jyj4q0v8s1jwmlvvpx4lrb9c3jv838a6-libc++abi-3.6.1.drv
  /nix/store/lzz7x51a4sxsav6ypysfrxgylyz0c7mn-objc4-551.1.tar.gz.drv
  /nix/store/qd4liqhi43z878r5gx5159gnvpmf7dxg-objc4-551.1.drv
  /nix/store/47q98zngzdddjwdip1khfba3ys4ypb5k-cctools-port-862.drv
  /nix/store/506hp1kkkqncn7j18q0xfsg3zh6a0kq4-bash43-005.drv
  /nix/store/50bigxva5varfxd2432dj9xqyqrqxmar-bash43-037.drv
  /nix/store/fjv30mgcixcvkq6w7kia9rzb82rkwzvf-hook.drv
  /nix/store/iamqprq6ccph3fh2c6frm0avc686qrwi-tar-1.28.tar.bz2.drv
  /nix/store/5i6d423k43571brpbri6m58ql09k9mfj-gnutar-1.28.drv
  /nix/store/5qjdn5a1lwnrwaa9jia1cmaskqckbq8z-bash43-030.drv
  /nix/store/hhaqs4ilbg1ymdm14hapy0997av4dbi5-pcre-8.37.tar.bz2.drv
  /nix/store/5v767h64w9bagf0ib5qi8kf65d7vcsz2-pcre-8.37.drv
  /nix/store/6g4f4k30h30y1if1l3q22l6524z474jc-cfe-3.6.1.src.tar.xz.drv
  /nix/store/6izq0zf4z026f2z478l531dhbfbw74g5-bison-3.0.4.tar.gz.drv
  /nix/store/dmysdgldnnhgbicj0mr6hf0hkl1q6yk8-sed-4.2.2.tar.bz2.drv
  /nix/store/6nl43x5z4a8hr04w85djyaqxivqqgjaq-gnused-4.2.2.drv
  /nix/store/id9j49m2dr3kxh2p4nnrv9pfdrsb6jp9-ncurses-5.9.tar.gz.drv
  /nix/store/6s4rsr7fw4mqisgplc686ijvzgrqvplj-ncurses-5.9.drv
  /nix/store/6z6gkjqzhfmfnc7adcrshr8a3rk93vwg-diffutils-3.3.drv
  /nix/store/80m7qjj6mg5ks6536cp4zij630ipi649-bash43-004.drv
  /nix/store/8y2swww7vf7xaclirakl7f8lr41fkn5k-bash43-033.drv
  /nix/store/a4fj13xnga9acycfh2g6pfavnafa6r1k-bash43-016.drv
  /nix/store/al0l0f32fg2z8xqsn20wc8l7s9hxhd1y-bash43-034.drv
  /nix/store/l77yiv2yp8cx6djw91fmczqx6bajln6p-make-4.1.tar.bz2.drv
  /nix/store/bf2p4ckn0riyi2jn313d0j9kl8ainc4s-gnumake-4.1.drv
  /nix/store/h3qf15v3v5a02whqkzm82zrx1brw91hs-gawk-4.1.3.tar.xz.drv
  /nix/store/yfa4cj86rlv8jn2zwsypbdka8bh5l3j8-libsigsegv-2.10.tar.gz.drv
  /nix/store/mfmnspw892kr385b1d3wxf4sxp81j1m1-libsigsegv-2.10.drv
  /nix/store/dh017nshyzyn4fbj5168zni9iy3yyvl2-gawk-4.1.3.drv
  /nix/store/hcw6zi3bhk12sg2b0r87zcicwv9mlcw3-gnugrep-2.21.drv
  /nix/store/c48nx94by8wc6aqhcyzrdy2vdf8grsyz-hook.drv
  /nix/store/hw1gwmsqcj4h4118r8npav5bmamdijnk-libc++-3.6.1.drv
  /nix/store/am3y9avan77bv7f36z07khrbjyfglfad-bash43-024.drv
  /nix/store/baz2n2zv02lscq29iicwqi204gaq8qix-bash43-020.drv
  /nix/store/bflgf3kcavgmj5p5697r0n7wnhnm3ar3-bash43-031.drv
  /nix/store/bsmzpxb7h3wnrxh59fbynl5y9hk6q8b1-bash43-013.drv
  /nix/store/cf3isbkrf3yszs1r533kam8m736y39gd-bash43-029.drv
  /nix/store/f3vl8dfamkjbqy9wri89qc4xyjfbahwh-bash43-006.drv
  /nix/store/gs5pih4y4fnqhcbpsiz1vwjxlrmkvm0k-bash43-012.drv
  /nix/store/hfda9f3kybwzgaz036x7fj0qp0kp81al-bash43-026.drv
  /nix/store/hwd71c42azwvcg9b0aj4y7xy59cr8bl3-bash43-015.drv
  /nix/store/jx4sq1gbrq0ryswxi4nfxzcwriymg2ja-bash43-028.drv
  /nix/store/k0aqwya33qsy9akmcb2wg0rv6aii8mfp-bison-3.0.4.drv
  /nix/store/k1blix6732agkp87h38k1h6lmlwrgai9-bash43-022.drv
  /nix/store/k28zvvnlfkx5n4m8avlw8m1rcwn10q31-bash43-019.drv
  /nix/store/kf6wjj2ai8phjy0d9pl6rafa67arwijx-bash43-008.drv
  /nix/store/kql1xslny9szx71fh3g5rljd57m038a1-bash-4.3.tar.gz.drv
  /nix/store/lykrh5986r4j2kxwfpifcjvcbv4pjgj9-bash43-039.drv
  /nix/store/m7w8grj4d0ckqi5x1yq4hbczkd9a653i-bash43-017.drv
  /nix/store/nhsd1apfqh2hz6gcrnk0rfra9yrzv9w2-bash43-027.drv
  /nix/store/pibhcglqj31rghwqk18zkysg3vz0cp8d-bash43-018.drv
  /nix/store/pp7zy2nh2qhc90ppdqpbn37mmddkw6ss-bash43-009.drv
  /nix/store/v24mpari080nzxjxxvdbh4ljsj7n2ghl-bash43-007.drv
  /nix/store/v8ibp9j3riw4vzq09ly5ghhc5dp84n2s-bash43-011.drv
  /nix/store/w03bj4241b6scnhh91zqpr2nnfa0900v-bash43-035.drv
  /nix/store/w5ygq1nfrwlcmqnz7dms31rjqziwf323-bash43-021.drv
  /nix/store/wp6r97f091dq9x8lzcn152rjv560jp68-bash43-001.drv
  /nix/store/yjlj37g227ib023dr1d16w9sy5x6w63k-bash43-002.drv
  /nix/store/v1mmbbxq51q73jisfp9glp63k8kwwafk-bash-4.3-p39.drv
  /nix/store/dnk9mdwb6q89by5dwx03ya1csxbh9hdp-groff-1.22.3.tar.gz.drv
  /nix/store/fxbrf0h2w6dmlbam38k2gb3sjrzfcqh8-groff-1.22.3.drv
  /nix/store/d5sbxm7dh1wpr2ibdxzmghwscjj3xlch-libedit-20150325-3.1.drv
  /nix/store/rihglxc3r81h90vg4846fa3fz7av83wh-compiler-rt-3.6.1.src.tar.xz.drv
  /nix/store/ykvlpmz65lkwv1y821lyyczkkn7w51h3-libffi-3.2.1.tar.gz.drv
  /nix/store/ybgswa7qdca6p2wd6g3wq2xshwycfmlm-libffi-3.2.1.drv
  /nix/store/gmvnj75l0yy9fl0971gb6q23rm72iz2c-llvm-3.6.1.drv
  /nix/store/h4d7wjc9ql5gvmr6br838q7rdcdg902x-clang-tools-extra-3.6.1.src.tar.xz.drv
  /nix/store/wlimfzb4fpzwnsc38nlv153y3fgzk1q1-clang-3.6.1.drv
  /nix/store/hxcs8c70nz9vc201dlq8vghb1jsh4bw4-clang-wrapper-3.6.1.drv
  /nix/store/mn7csjfz9d7b8k1gvgjfm3bmmb5fi0ms-gzip-1.6.tar.xz.drv
  /nix/store/nlfylic1vhalfgflcygkhhm4jdl78mdm-gzip-1.6.drv
  /nix/store/ciy8cvfd5kn18qv832k0g7q70g57i55p-findutils-4.4.2.tar.gz.drv
  /nix/store/wscaxd75gy1m5xds8sccclyd8qfh09j6-findutils-4.4.2.drv
  /nix/store/al8cgl1jvlsklspdf7fps7kimpfc4bzk-stdenv-darwin-boot-3.drv
  /nix/store/zapn15agh177jlvbhrsvi8idc01sbb0n-perl-5.20.2.drv
building path(s) ‘/nix/store/mpmc2ik3kgkc69y998ypr1bizxf37syj-trivial-bootstrap-tools’
sandbox-exec: /bin/sh: Operation not permitted
builder for ‘/nix/store/sm35q6rvx22kkrm5346r9yyn2z7ciyrv-trivial-bootstrap-tools.drv’ failed with exit code 71
cannot build derivation ‘/nix/store/dpbwsa8kc7kclrldrgmfkjid1a96y0v8-curl-7.43.0.tar.bz2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/1mq4ymwj52gabp0qdbjab9d0kwzqf3zs-libssh2-1.6.0.tar.gz.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/pjw2sikip2vsqlcva2vs6wdzm7zf5b0x-openssl-1.0.1o.tar.gz.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/cq0mk7ajk6pp4wvjk088axhxrwbx0awm-perl-5.20.2.tar.gz.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/p5x566gwwc1dxyn2j0kk03471di020gb-stdenv-darwin-boot-2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/rimcg2a86rdrs9097wc1rryc1iy1vpsp-zlib-1.2.8.tar.gz.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zapn15agh177jlvbhrsvi8idc01sbb0n-perl-5.20.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/zapn15agh177jlvbhrsvi8idc01sbb0n-perl-5.20.2.drv’ failed
```
