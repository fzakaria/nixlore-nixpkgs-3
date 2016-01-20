From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: silent mis-continuation of rebuild-switch in face of a (network) failure
Date: Wed, 20 Jan 2016 18:41:48 +0000
Message-ID: <12504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12504
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: very recently updated `closure-size` (which has fresh `master` and `staging` merged.

It seems that `nixos-rebuild switch` silently continues on a futile attempt to finish a configuration build after it failed to obtain source tarballs (look for the ======= marker) -- only a Ctrl-C stopped the process:

```
building path(s) ‘/nix/store/8w3i8xq2skyvrr99b07z4bjgk15g79fx-mpfr-3.1.3’, ‘/nix/store/ll60kv0qq8yr9w75zqdhrb6g1bqq0z9x-mpfr-3.1.3-doc’, ‘/nix/store/xjj03ihzr9fxipp24iyxmn4qqvn56887-mpfr-3.1.3-dev’
building path(s) ‘/nix/store/4jca6hpxp331s1wfsz71aks6f2klwl4q-cloog-0.18.3’
building path(s) ‘/nix/store/lhbrkk3pcgkx6jdnf0gny8i874qyjrkl-libmpc-1.0.3’
building path(s) ‘/nix/store/08hz8vb17gx0sqs810axsaf6849sjh67-gcc-4.9.3’, ‘/nix/store/0xf8nqi40a386rc22s5ms267ssbl7sv3-gcc-4.9.3-lib’, ‘/nix/store/bv4qwm5gwm73pn0vnhhfb3p7jr35w821-gcc-4.9.3-info’, ‘/nix/store/p3cxdbmfy0kgcr469k7g8sb12509jp9q-gcc-4.9.3-man’
building path(s) ‘/nix/store/56sm56z6k724z1w4jp6z2qmms628nz76-gcc-wrapper-4.9.3’
building path(s) ‘/nix/store/7gx42xwf00fcskf05qx17v6pgkflbhv7-stdenv-linux-boot’
building path(s) ‘/nix/store/ifm4aiavs7fb7k52aqff00na4aknflk0-attr-2.4.47-doc’, ‘/nix/store/kh8ffl6ajiwjcbib4b97x155scbwvn9w-attr-2.4.47-bin’, ‘/nix/store/kz6ywl3biqdlg4a4jlnjbjl62zacgfwl-attr-2.4.47-dev’, ‘/nix/store/vrwqnxxb2lsm8y06d5fdp3qnzxdkik8i-attr-2.4.47’
building path(s) ‘/nix/store/fr7b51ng0j52d2n6nd55mwj8ynzwx7ry-bison-3.0.4’
building path(s) ‘/nix/store/fqklbam0lvmbp0063ww2l4ym9lw5df8l-bzip2-1.0.6-bin’, ‘/nix/store/qh4l9mxwm5319h96fs7q49hjb24d5qy1-bzip2-1.0.6-static’, ‘/nix/store/v4wda233n175svkxyggxgy1girkvm6b5-bzip2-1.0.6-dev’, ‘/nix/store/zi160xadkdxnfx71r2gghcsy757000ng-bzip2-1.0.6’
building path(s) ‘/nix/store/i8swh4wc98wgivjf449p7jf6w4176r77-ed-1.12’
building path(s) ‘/nix/store/1v8pnxxvbzcjlski6ij4crgc6zc5lvdw-gnumake-4.1’, ‘/nix/store/8fysq3vhd60r83mcxc5f4kyf4nb2d070-gnumake-4.1-doc’
building path(s) ‘/nix/store/2za2ydl1l3lh45nk9632ajcqsjq2r9iq-gnused-4.2.2’, ‘/nix/store/i9v1xsiw0fg36ivczf78bi9m3xs649qs-gnused-4.2.2-info’
building path(s) ‘/nix/store/fnf5qdm40j8p5dsapw8m34dfdsinfkv4-libsigsegv-2.10’
building path(s) ‘/nix/store/47rsp97zq68gckf99aig6d9322s7xd3q-patchelf-0.8’
building path(s) ‘/nix/store/gy1s3prjlaw8ywr8jbbnvfp0blcdzpgq-paxctl-0.9’
building path(s) ‘/nix/store/rkb683l3xbjpi3kz1zy7xv4cc6d1fqyy-patch-2.7.5’
building path(s) ‘/nix/store/9icir69xw7pi0bpqqkc5v6k9djb89ksl-pcre-8.37-dev’, ‘/nix/store/ai5r9vymdkrz86igzp9sp1xh5npd4sik-pcre-8.37-bin’, ‘/nix/store/f8zrvw7jbmq3xxl05mf29zy71vb5ahbm-pcre-8.37-doc’, ‘/nix/store/lxx8f4w53j2q7xbi3s6x8kraq8qim0ra-pcre-8.37-man’, ‘/nix/store/mhkphk9ps2h37i07by6n398icqz6r9g4-pcre-8.37’
building path(s) ‘/nix/store/40mz52sz54bkwrilvi8gl72200j5jw4w-xz-5.2.2-bin’, ‘/nix/store/8988cghifhpalmrq7vl97460ldk5744i-xz-5.2.2-doc’, ‘/nix/store/aws2i4yrn0yq6asawi1w7lmcdq10f039-xz-5.2.2-dev’, ‘/nix/store/cfy9gdh1lacjadnv71yb98zal50fb8gj-xz-5.2.2’, ‘/nix/store/si1r20b8v7sxxk6bh1r7f63dpgs5lsni-xz-5.2.2-man’
building path(s) ‘/nix/store/3654fwwi1bwzyv8a4n163gzai23jgar0-acl-2.2.52-bin’, ‘/nix/store/40qf1kqlhz3cr3ns3jvdx0y9f5867zib-acl-2.2.52’, ‘/nix/store/pdck8w41yysazr14qbpqakm8djdyq7gy-acl-2.2.52-doc’, ‘/nix/store/z2by1qmyfa6xhdlr3x8n2blv3y88mm2w-acl-2.2.52-dev’
building path(s) ‘/nix/store/032z0kf235ayizxqb9cbzhdq9a1jqcaf-gnutar-1.28-info’, ‘/nix/store/q0rlln5xsilrdx2vkbbliq1a9v8ldg2w-gnutar-1.28’
building path(s) ‘/nix/store/8nj49njaw5nvn05vl9jm7cs24jzfg8ab-gnugrep-2.22-info’, ‘/nix/store/sxr5wv9l0kbsyirz38im41wzjcy91bq1-gnugrep-2.22’
building path(s) ‘/nix/store/hbgyjw4527gwh281psazbblc4vdv3fcb-coreutils-8.24-info’, ‘/nix/store/p723zi0kxs88j11v6s1xd0r2yxs820ia-coreutils-8.24’
building path(s) ‘/nix/store/7v9axmgvn5r5kr160ih01y8vc7vhx88i-gawk-4.1.3-man’, ‘/nix/store/8fwmwxi9fh5j2p0jlp9s49ylgglvyll9-gawk-4.1.3’, ‘/nix/store/fvz0j4rkgzc6yjfh0f24vvsq55n26sdc-gawk-4.1.3-info’
building path(s) ‘/nix/store/27s3a4xm51shn1g3vff1m5m5336kzy0z-gzip-1.6-man’, ‘/nix/store/76ylrvimgy5j2b9s3v90rvh81mv3pa51-gzip-1.6’, ‘/nix/store/qr99zrs5c0v5chx8lcs92nnwv21ibpiy-gzip-1.6-info’
building path(s) ‘/nix/store/hjy27fk6nvyyidzaqcgi2plaks71j3hf-bash-4.3-p42-doc’, ‘/nix/store/q0yqjxm9p9x8y5rrz1cslamxv41mg93m-bash-4.3-p42’
building path(s) ‘/nix/store/3gngqwwd33mvdh8dy9n7zszqkfkdr7np-binutils-2.23.1-info’, ‘/nix/store/9aa9n8175w0xjgi3rmbzs0k0pwblxskl-binutils-2.23.1’, ‘/nix/store/x8fly6pj2z1703bln9c1ylhqd4wlfs37-binutils-2.23.1-dev’
building path(s) ‘/nix/store/a706ryw1b4hpzbavzvaplfgagvjpf0xy-diffutils-3.3’, ‘/nix/store/yvxx3gf56vfqxaypj4y5374jvggb5qsc-diffutils-3.3-info’
building path(s) ‘/nix/store/8yz3hf140gymrrymc3ykq3kfr5n40bkj-findutils-4.4.2’, ‘/nix/store/mqs24fkkbsh0wnajaqrc82nsyanp240p-findutils-4.4.2-info’
building path(s) ‘/nix/store/56zbw0cks8wj4ygivc4q9vy842jzw4cp-gcc-wrapper-4.9.3’
building path(s) ‘/nix/store/wnkphylh7486l12m33qj5c48rmby0g3m-stdenv’
building path(s) ‘/nix/store/qpbw8hk287rxkaha1zcqp6vncmbnccqp-mirrors-list’
building path(s) ‘/nix/store/2k7fd7rk8m0pv4n2bgz46d9cm2xmr3pq-perl-5.20.3-man’, ‘/nix/store/kkkkpn69jjmll8xhrwpbwd292rgai03q-perl-5.20.3’, ‘/nix/store/qpibyli19a9yick65s28wqnrh2s9k741-perl-5.20.3-docdev’
building path(s) ‘/nix/store/873m2lbblkvvs0a1j9bjlkikcvzqkkjv-pkg-config-0.29’
building path(s) ‘/nix/store/9sjc2mhwgfl5lr5nn7dzq68i1ymv3b64-openssl-1.0.1q’, ‘/nix/store/g53vqk7slb6binmfc8c6bdn2a5pvjb0g-openssl-1.0.1q-bin’, ‘/nix/store/pvivrl2n3xk7nc5y0p7x538fqbpc6lmh-openssl-1.0.1q-man’, ‘/nix/store/qz5vyq2j29kznzr0vsylf7yvlazjbh28-openssl-1.0.1q-dev’
building path(s) ‘/nix/store/53mnl6bygg2k7s9hhb7mfj23aim4g5ms-libssh2-1.6.0’, ‘/nix/store/g94fy9d56ifyh53jz2j02skmpqpjigp5-libssh2-1.6.0-docdev’, ‘/nix/store/ks7rmkyrb9sb0qd4ybdml5mdsfmnq1l6-libssh2-1.6.0-dev’
building path(s) ‘/nix/store/2fc6zmh27gfy6k8w6zsbnwd683xp8bhw-curl-7.45.0-dev’, ‘/nix/store/94ws9j7amg1dkjh77x4hfxjsr3lybybh-curl-7.45.0-docdev’, ‘/nix/store/hqfvp34csri0kwmd0a8sz82j5vijqrds-curl-7.45.0-bin’, ‘/nix/store/jkpdjvs67pa8lmqgy8k3klw373278h6p-curl-7.45.0’, ‘/nix/store/pqx2xp34w4bwxcis1pnaj1lwwsyikcvm-curl-7.45.0-man’
==============    Network failure happens   ================
building path(s) ‘/nix/store/ddfa20mx16y0f9qb95q3r67pkn85b2gv-DBD-SQLite-1.48.tar.gz’
building path(s) ‘/nix/store/cfrxgznzd4c175l7fmnvwsbcmkdg2rjq-DBI-1.634.tar.gz’
building path(s) ‘/nix/store/nfs4i79xa4rrvml40y6xpr3j9ww32n9a-WWW-Curl-4.17.tar.gz’
building path(s) ‘/nix/store/f4rx8qsxx1znvhkdsbd0gqcx5iwh47qw-gc-7.2f.tar.gz’
building path(s) ‘/nix/store/dc4jnyd7dgvzin4swak6wp0zy8vl0fg9-libsodium-1.0.6.tar.gz’
building path(s) ‘/nix/store/aymhkd65g8fy03ar4c3yssp180dnh4pv-nix-1.10.tar.xz’
building path(s) ‘/nix/store/bl62pfg3zj6ywcgbr8q6gqwds4vqv262-sqlite-autoconf-3090200.tar.gz’
builder for ‘/nix/store/x8h4ash5ilccn8r645dgypbphq0fwqly-gc-7.2f.tar.gz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/x1m3llaz17d8q38488qdx7nqrarn3w9b-boehm-gc-7.2f.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/iwdn1wa4ic8gc95wck1jqdl56539c576-nix-1.10.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/iwdn1wa4ic8gc95wck1jqdl56539c576-nix-1.10.drv’ failed
these derivations will be built:
  /nix/store/37f6dj04rv3bc9avz6zr5025gv46glvl-WWW-Curl-4.17.tar.gz.drv
  /nix/store/x7fk1ih8akkq8yzc6lang56pq0mnaidf-sqlite-autoconf-3090200.tar.gz.drv
  /nix/store/4cywgxzh8jipabih4gxc3qpr40g63ja3-sqlite-3.9.2.drv
  /nix/store/531zxz6a2rkwdam5chma2fmc071c4wbz-DBD-SQLite-1.48.tar.gz.drv
  /nix/store/cja7z28lyi35w8x8crs9m2j3glq8m1wl-DBI-1.634.tar.gz.drv
  /nix/store/csgmr7agzpzcpvdy7w1k1jkx1xm0s2vd-perl-WWW-Curl-4.17.drv
  /nix/store/gyfvsnq72icwskyinzapzq8j5wj9la29-libsodium-1.0.6.tar.gz.drv
  /nix/store/p1ivl359isfjy9fc0si651j8ii70pchj-libsodium-1.0.6.drv
  /nix/store/s0h2wwp37azskag623mhqarwkbnp3s1l-perl-DBI-1.634.drv
  /nix/store/x8h4ash5ilccn8r645dgypbphq0fwqly-gc-7.2f.tar.gz.drv
  /nix/store/x1m3llaz17d8q38488qdx7nqrarn3w9b-boehm-gc-7.2f.drv
  /nix/store/x3lqqn32m3yplx2rkha680ds1lyw9nh2-nix-1.11pre4379_786046c.tar.xz.drv
  /nix/store/yavx4lxpb635sn8ipmnpsv3bwyklripd-perl-DBD-SQLite-1.48.drv
  /nix/store/n51a5b7wr9kdz3ajh79gdxdiarx8j7dn-nix-1.11pre4379_786046c.drv
building path(s) ‘/nix/store/2nvvwbcr7hlfpn3kkf6w9k8p64b5fs6d-nix-1.11pre4379_786046c.tar.xz’
building path(s) ‘/nix/store/ddfa20mx16y0f9qb95q3r67pkn85b2gv-DBD-SQLite-1.48.tar.gz’
building path(s) ‘/nix/store/cfrxgznzd4c175l7fmnvwsbcmkdg2rjq-DBI-1.634.tar.gz’
building path(s) ‘/nix/store/nfs4i79xa4rrvml40y6xpr3j9ww32n9a-WWW-Curl-4.17.tar.gz’
building path(s) ‘/nix/store/f4rx8qsxx1znvhkdsbd0gqcx5iwh47qw-gc-7.2f.tar.gz’
building path(s) ‘/nix/store/dc4jnyd7dgvzin4swak6wp0zy8vl0fg9-libsodium-1.0.6.tar.gz’
building path(s) ‘/nix/store/bl62pfg3zj6ywcgbr8q6gqwds4vqv262-sqlite-autoconf-3090200.tar.gz’
builder for ‘/nix/store/x3lqqn32m3yplx2rkha680ds1lyw9nh2-nix-1.11pre4379_786046c.tar.xz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/n51a5b7wr9kdz3ajh79gdxdiarx8j7dn-nix-1.11pre4379_786046c.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/n51a5b7wr9kdz3ajh79gdxdiarx8j7dn-nix-1.11pre4379_786046c.drv’ failed
these derivations will be built:
  /nix/store/37f6dj04rv3bc9avz6zr5025gv46glvl-WWW-Curl-4.17.tar.gz.drv
  /nix/store/x7fk1ih8akkq8yzc6lang56pq0mnaidf-sqlite-autoconf-3090200.tar.gz.drv
  /nix/store/4cywgxzh8jipabih4gxc3qpr40g63ja3-sqlite-3.9.2.drv
  /nix/store/531zxz6a2rkwdam5chma2fmc071c4wbz-DBD-SQLite-1.48.tar.gz.drv
  /nix/store/cja7z28lyi35w8x8crs9m2j3glq8m1wl-DBI-1.634.tar.gz.drv
  /nix/store/csgmr7agzpzcpvdy7w1k1jkx1xm0s2vd-perl-WWW-Curl-4.17.drv
  /nix/store/gyfvsnq72icwskyinzapzq8j5wj9la29-libsodium-1.0.6.tar.gz.drv
  /nix/store/h4lqbqwik3l66ihln8n9mmvlchg44vlh-nix-1.10.tar.xz.drv
  /nix/store/p1ivl359isfjy9fc0si651j8ii70pchj-libsodium-1.0.6.drv
  /nix/store/s0h2wwp37azskag623mhqarwkbnp3s1l-perl-DBI-1.634.drv
  /nix/store/x8h4ash5ilccn8r645dgypbphq0fwqly-gc-7.2f.tar.gz.drv
  /nix/store/x1m3llaz17d8q38488qdx7nqrarn3w9b-boehm-gc-7.2f.drv
  /nix/store/yavx4lxpb635sn8ipmnpsv3bwyklripd-perl-DBD-SQLite-1.48.drv
  /nix/store/iwdn1wa4ic8gc95wck1jqdl56539c576-nix-1.10.drv
building path(s) ‘/nix/store/aymhkd65g8fy03ar4c3yssp180dnh4pv-nix-1.10.tar.xz’
building path(s) ‘/nix/store/ddfa20mx16y0f9qb95q3r67pkn85b2gv-DBD-SQLite-1.48.tar.gz’
building path(s) ‘/nix/store/cfrxgznzd4c175l7fmnvwsbcmkdg2rjq-DBI-1.634.tar.gz’
building path(s) ‘/nix/store/nfs4i79xa4rrvml40y6xpr3j9ww32n9a-WWW-Curl-4.17.tar.gz’
building path(s) ‘/nix/store/f4rx8qsxx1znvhkdsbd0gqcx5iwh47qw-gc-7.2f.tar.gz’
building path(s) ‘/nix/store/dc4jnyd7dgvzin4swak6wp0zy8vl0fg9-libsodium-1.0.6.tar.gz’
building path(s) ‘/nix/store/bl62pfg3zj6ywcgbr8q6gqwds4vqv262-sqlite-autoconf-3090200.tar.gz’
builder for ‘/nix/store/h4lqbqwik3l66ihln8n9mmvlchg44vlh-nix-1.10.tar.xz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/iwdn1wa4ic8gc95wck1jqdl56539c576-nix-1.10.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/iwdn1wa4ic8gc95wck1jqdl56539c576-nix-1.10.drv’ failed
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/73xw6qh5zlr805lacplmkgldcqwlgvyr.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/hwpdcdnf2d0wwfs4bbs2ag1bwhhxid8h.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/b4jpc39f67gcly3s8qhmvkva3f19lx3b.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/qawmaicxcljwd25gsq9dqbw7c3q7hjmi.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/dnw1hl8wgqfi638kvcia2w1vbigk3k9z.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/v5a69m1b823zm1yy8yvhrd2zi2w385b1.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/3pp90k06zpfv52yn1k2w1yffg93rn8m1.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/v0hr8wc2bfzax11a756lc8j54v98141g.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/4g5w4rpjid4fyz6ldsn6pd2p4bgqba05.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/81gmdmvsi9a3iyhk4hnxamm8hg8d82sx.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/dq7vvnaai5mln0zs5z9bmpz2pfv5grc6.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/ysq7l0lsrwm3phb4qai1xpx1q42l81wm.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/l0yd42h2fi59k37d7la7qjkifrc0jxfy.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/ynpj9ci5fmvvc00qn16afnwffi7z84qp.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/disi5277lygfj6m7m3ajwvvp9mqdp4la.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/lhgkssg79bxdba541h75mgdvjh35b8ic.narinfo’ (Curl error 6)
these paths will be fetched (0.83 MiB download, 3.15 MiB unpacked):
  /nix/store/xryr9g56h8yjddp89d6dw12anyb4ch7c-nix-1.10
don't know how to build these paths:
  /nix/store/3pp90k06zpfv52yn1k2w1yffg93rn8m1-openssl-1.0.1p
  /nix/store/4g5w4rpjid4fyz6ldsn6pd2p4bgqba05-perl-DBI-1.633
  /nix/store/73xw6qh5zlr805lacplmkgldcqwlgvyr-bzip2-1.0.6
  /nix/store/81gmdmvsi9a3iyhk4hnxamm8hg8d82sx-gcc-4.9.3
  /nix/store/b4jpc39f67gcly3s8qhmvkva3f19lx3b-libsodium-1.0.3
  /nix/store/disi5277lygfj6m7m3ajwvvp9mqdp4la-bash-4.3-p42
  /nix/store/dnw1hl8wgqfi638kvcia2w1vbigk3k9z-xz-5.2.1
  /nix/store/dq7vvnaai5mln0zs5z9bmpz2pfv5grc6-perl-WWW-Curl-4.17
  /nix/store/hwpdcdnf2d0wwfs4bbs2ag1bwhhxid8h-perl-DBD-SQLite-1.48
  /nix/store/l0yd42h2fi59k37d7la7qjkifrc0jxfy-sqlite-3.8.11.1
  /nix/store/lhgkssg79bxdba541h75mgdvjh35b8ic-perl-5.20.2
  /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21
  /nix/store/qawmaicxcljwd25gsq9dqbw7c3q7hjmi-coreutils-8.24
  /nix/store/v0hr8wc2bfzax11a756lc8j54v98141g-gnutar-1.28
  /nix/store/v5a69m1b823zm1yy8yvhrd2zi2w385b1-curl-7.44.0
  /nix/store/ynpj9ci5fmvvc00qn16afnwffi7z84qp-gzip-1.6
  /nix/store/ysq7l0lsrwm3phb4qai1xpx1q42l81wm-boehm-gc-7.2f
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/disi5277lygfj6m7m3ajwvvp9mqdp4la.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/ysq7l0lsrwm3phb4qai1xpx1q42l81wm.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/73xw6qh5zlr805lacplmkgldcqwlgvyr.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/qawmaicxcljwd25gsq9dqbw7c3q7hjmi.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/v5a69m1b823zm1yy8yvhrd2zi2w385b1.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/81gmdmvsi9a3iyhk4hnxamm8hg8d82sx.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/v0hr8wc2bfzax11a756lc8j54v98141g.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/ynpj9ci5fmvvc00qn16afnwffi7z84qp.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/b4jpc39f67gcly3s8qhmvkva3f19lx3b.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/3pp90k06zpfv52yn1k2w1yffg93rn8m1.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/lhgkssg79bxdba541h75mgdvjh35b8ic.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/hwpdcdnf2d0wwfs4bbs2ag1bwhhxid8h.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/4g5w4rpjid4fyz6ldsn6pd2p4bgqba05.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/dq7vvnaai5mln0zs5z9bmpz2pfv5grc6.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/l0yd42h2fi59k37d7la7qjkifrc0jxfy.narinfo’ (Curl error 6)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/dnw1hl8wgqfi638kvcia2w1vbigk3k9z.narinfo’ (Curl error 6)
error: path ‘/nix/store/xryr9g56h8yjddp89d6dw12anyb4ch7c-nix-1.10’ does not exist and cannot be created
warning: don't know how to get latest Nix
building the system configuration...
trace: warning: The option definition `services.openvpn.enable' in `/etc/nixos/local.nix' no longer has any effect; please remove it.
these derivations will be built:
  /nix/store/vshqq10c5fzi3xpbsxc3vhdac9g09ij8-patchutils-0.3.3.tar.xz.drv
  /nix/store/xw9flxcgpx63564h2paap6v3mgrl03c3-patchutils-0.3.3.drv
  /nix/store/008qqb5m4didfi214479c6hq2h0vj0pp-use-system-uthash.patch.drv
  /nix/store/00rzgd49zqclfhsgzbir3xzr9yxs4vx5-liboil-0.3.17.tar.gz.drv
  /nix/store/017m1ygm335nmasypymsamn2cwgchhrs-lzip-1.16.tar.gz.drv
  /nix/store/03cnifblh5cyfa45d04sz7z583j8hi3h-docbook-xml-4.3.zip.drv
  /nix/store/b312wcnn22wlzh5an8j48gd57dp7pl5j-libogg-1.3.2.tar.xz.drv
  /nix/store/03db2z0nvz83qmaan4wikfn6ghjzddaz-libogg-1.3.2.drv
  /nix/store/040drbrkdb3zw48hpvfxblih59k5rpx1-tzcode2015g.tar.gz.drv
  /nix/store/bq0v7qarqnij238hk053zfvdl0s9rwxn-resourceproto-1.2.0.tar.bz2.drv
  /nix/store/04dlpi9xfq4zxaafa6fy5wwafhx2b2kl-resourceproto-1.2.0.drv
  /nix/store/0gvby6g26mqgfbyhlsasvrmhz8gg1l4g-libXmu-1.1.2.tar.bz2.drv
  /nix/store/9dnpmkc1islfdlljh36jcvy19vvj10yb-xextproto-7.3.0.tar.bz2.drv
  /nix/store/59jygn5xlpvb7jmflj6idrpdmmhb512q-xextproto-7.3.0.drv
  /nix/store/zjlbs020flk5kfb8xlgb0kj51lxqjn08-xtrans-1.3.5.tar.bz2.drv
  /nix/store/a6fiankqxm768pjinjfkpykjlwi58fac-xtrans-1.3.5.drv
  /nix/store/v0nf5rckbhiiylqp7yzyqa45x5bjhrf4-xproto-7.0.28.tar.bz2.drv
  /nix/store/x3jg4r0ygc4wk2s7l6fgqijai19k39ib-xproto-7.0.28.drv
  /nix/store/yk9w9cdfwnsqdk4vabr41nv3myy1r0sv-libICE-1.0.9.tar.bz2.drv
  /nix/store/3m04v5nw8sjnclm01rz3kgwmws8lj9la-libICE-1.0.9.drv
  /nix/store/h9claa60h4h1dib8l9i0si5wx0sbyqs5-libXt-1.1.5.tar.bz2.drv
  /nix/store/d4x5r3j5dc9dvalk494cdn1d7rk6zdv9-kbproto-1.0.7.tar.bz2.drv
  /nix/store/nq5z97qhh4k05hl6mn3ki6gfzwd91zpj-kbproto-1.0.7.drv
  /nix/store/zqa3dz30z90gkp6hawgz0r7524gxigpi-inputproto-2.3.1.tar.bz2.drv
  /nix/store/1854jm6cbcxci4zcjvjq2pzjynbj131r-inputproto-2.3.1.drv
  /nix/store/f7l337nb63146n2z5lh8v8h2bs2dksh7-libXau-1.0.8.tar.bz2.drv
  /nix/store/0v9ac4m7zg25fg5p42ibr2vli1ja0jfs-libXau-1.0.8.drv
  /nix/store/3jpmjrql7nnraj85712v62qs3zrkirya-libxml2-2.9.3.tar.gz.drv
  /nix/store/z1f7h19z1yp7l4y7ijkix0vqd08hb3f0-Python-2.7.11.tar.xz.drv
  /nix/store/cqlfp8yyvq5la7bzqdn8mgmi34qk95sa-python-2.7.11.drv
  /nix/store/vak9s9288w5chkb8203zc8yxyqsnisjr-hook.drv
  /nix/store/2bzqr9pwnwpj3cd3vgk1jvcm8jkmskaq-libxml2-2.9.3.drv
  /nix/store/q42ck42qdcwwx78j2hm1v5p1r08adn0y-libxslt-1.1.28.tar.gz.drv
  /nix/store/6xm3i5gcnjznxy292qjrrkflmyyz46ak-libxslt-1.1.28.drv
  /nix/store/b5kv0m4kr4griprx93zj8sn5ccyazqsz-xcb-proto-1.11.tar.bz2.drv
  /nix/store/c3glmm359mv8pqxi7zslpbwqn5pj8zs9-xcb-proto-1.11.drv
  /nix/store/fqbwvjq01yj61gby5l1kbgbcf2jb9mxm-libxcb-1.11.1.tar.bz2.drv
  /nix/store/3v7al104skmhvqjkmdzx6lf01w36gnnn-libXdmcp-1.1.2.tar.bz2.drv
  /nix/store/hqhsrmxcriki2iw9z0yb8c4b0a85n7mr-libXdmcp-1.1.2.drv
  /nix/store/h396x3wdy764x47vj5n9cmkq0wxh8yah-libpthread-stubs-0.3.tar.bz2.drv
  /nix/store/jg1nf4grs09bwcki644rf3h40p07gs2s-libpthread-stubs-0.3.drv
  /nix/store/4hdfdbanbagxsgn25x0rbp8b6sjmvrj6-libxcb-1.11.1.drv
  /nix/store/dhn5lg0shy02jgg27zpi2qwr0pcd6ach-libX11-1.6.3.tar.bz2.drv
  /nix/store/sygzcs3n1vb0c5v1jpggapbg9d31nifq-xf86bigfontproto-1.2.0.tar.bz2.drv
  /nix/store/i8slrv32wy72pch1m48y19pwmrna66w3-xf86bigfontproto-1.2.0.drv
  /nix/store/p09fsjs0qqf9x638gf2k8f5jb20zcpi5-libX11-1.6.3.drv
  /nix/store/gk9mnc3w26gbsp8d0nx51j5ysbmcvz4p-libSM-1.2.2.tar.bz2.drv
  /nix/store/5bbx1klck0qpz7pbbvly75nk2jk2mwxh-util-linux-2.27.1.tar.xz.drv
  /nix/store/bl0cvh3lxgdkdaiaxvzv0v4f0a5vs2sz-flex-2.6.0.tar.bz2.drv
  /nix/store/y8y17cqdn20hfrzy83fgcjhd2d8jfhk5-gnum4-1.4.17.drv
  /nix/store/l8yhw6q2qca6x116x8wm6pvb8nwxc2v6-bison-3.0.4.drv
  /nix/store/0cj3332p70r88rgfi58d16lnhrr6f2w5-flex-2.6.0.drv
  /nix/store/ikdy81v5p0pivjbyx7clm2dnhv8y6g0a-gettext-0.19.6.drv
  /nix/store/mh91hkjq4wh7i5qkdhvqwfdqznpb5f29-cracklib-2.9.6.tar.gz.drv
  /nix/store/msbx3880sk0dqr2z787ak8ip8sn4b95y-cracklib-2.9.6.drv
  /nix/store/qgdxj1qb56i7s9x9521np6jvr23ma5dv-Linux-PAM-1.2.1.tar.bz2.drv
  /nix/store/brgm4dala3l3s85bsx6qpaf7fmwk43iv-linux-pam-1.2.1.drv
  /nix/store/rmj4lfb5xyxw8mwx0sax6bc6xdsqrj06-util-linux-2.27.1.drv
  /nix/store/sgl5h294yf98a1mi932vi0v5snwxjf5v-libSM-1.2.2.drv
  /nix/store/9s8s46507zn63g2y4kcapaj6ghwqd02i-libXt-1.1.5.drv
  /nix/store/1ayrvd97qrqlqpgfnj1mnlynjv53i1y9-libXext-1.3.3.tar.bz2.drv
  /nix/store/m2p4xrbsij1cccnq7w2i9qvkkf51q0wa-libXext-1.3.3.drv
  /nix/store/0r77qnhsymlzkrl586nbmv12rnswqblx-libXmu-1.1.2.drv
  /nix/store/ddlrbmlaaf5lzzc4pvxi6k6i83yn1dsj-xsetroot-1.1.0.tar.bz2.drv
  /nix/store/nis5a3hbvwj172kc67m5fxgbcwh532s6-libXcursor-1.1.14.tar.bz2.drv
  /nix/store/b1kqjmgzyhhx74402a34p4rrfci9nihr-libXfixes-5.0.1.tar.bz2.drv
  /nix/store/kwnm6n8ygynh6dndwbxw7pf0ivcv67vp-fixesproto-5.0.tar.bz2.drv
  /nix/store/vnmx419y0989710zjkfx3anhlnbrchwz-fixesproto-5.0.drv
  /nix/store/r5z543m1rxsh3nladkw6xqrmflpjbsvx-libXfixes-5.0.1.drv
  /nix/store/85y7j297dcbnwj7jjw362y535anqjzff-renderproto-0.11.1.tar.bz2.drv
  /nix/store/s2clsqz9nhdfz1635fd125fk6zpqjb4k-renderproto-0.11.1.drv
  /nix/store/w6jb61ashxcnm084i5c483rr7c0r3vj3-libXrender-0.9.9.tar.bz2.drv
  /nix/store/yfkbvvi91smwp92s7zk7avrdjjs0gw8h-libXrender-0.9.9.drv
  /nix/store/s4qrq8sswhcjdii23gz28a9ad39pl3pk-libXcursor-1.1.14.drv
  /nix/store/b0ynnc01n0j99g05rfp9z9gxp2wrmmsn-xbitmaps-1.1.1.tar.bz2.drv
  /nix/store/ss04kxps39dbkcxwkds4gmlbnyzvgvba-xbitmaps-1.1.1.drv
  /nix/store/04y0vfwygn2q7l65sblly8sg65qm9scp-xsetroot-1.1.0.drv
  /nix/store/04yp3xni3wfldqg4906sarfkq75gkrv0-linux-headers-3.18.14.drv
  /nix/store/064kjj5f37diafgmwjqxq6k022z2qahz-libmnl-1.0.3.tar.bz2.drv
  /nix/store/06yzvgg8ijy3fm6li51rgylzxi6nbis1-glproto-1.4.17.tar.bz2.drv
  /nix/store/07hb1zq2pldiw27g7avv3vlw7s86kfw9-rfkill-0.5.tar.bz2.drv
  /nix/store/08766a5rak1xkp0v502jbgdpy0hwh10c-scripttest-1.3.tar.gz.drv
  /nix/store/i6qrkp97m0mig605lw4wmq05vmwpxvwh-uuid-1.6.2.tar.gz.drv
  /nix/store/08izr2cmz353n5wxw3vibmfin13cclqd-libossp-uuid-1.6.2.drv
  /nix/store/8dql5k13bijim70hd996zgfw2ymcwlz3-libelf-0.8.13.drv
  /nix/store/dkq1chysb539s15l0ysdjmm5bgn1nbr0-glib-2.46.2.tar.xz.drv
  /nix/store/sfk22jd70iaah1vs5sxl74zi80s3wflc-libffi-3.2.1.tar.gz.drv
  /nix/store/x9zrm9p2agqlz0sl0cyj68cf5j4wx4jf-libffi-3.2.1.drv
  /nix/store/3hw5kjxwf04qhhcw9pc0hvh9r2xbdx78-glib-2.46.2.drv
  /nix/store/majq7v8syfqgz9ryb47919j6r4mdlakd-unzip60.tar.gz.drv
  /nix/store/9ba88w4spv2k2cg8m4c323xs5b5567yw-unzip-6.0.drv
  /nix/store/5i47d53i5mjh3i758g4p21zzah62lqyz-systemd-b737c07cc0234acfa87282786025d556bca91c3f-src.drv
  /nix/store/3mywiszpfngs6amxgik4x36k0s8fjps1-libgpg-error-1.20.tar.bz2.drv
  /nix/store/1vps98q6dm6c3iyibrkcyhcaqdn2rcl5-libgpg-error-1.20.drv
  /nix/store/9kz90in5xl149niarq2qfqlvxcw4j1ss-libgcrypt-1.6.4.tar.bz2.drv
  /nix/store/6bdhk8m5nw5dckp2522y7qx5d29xjs35-libgcrypt-1.6.4.drv
  /nix/store/9rvrzgrd9cv35f9161xk98xhqfg03sca-gperf-3.0.4.tar.gz.drv
  /nix/store/6blnpasqyhs8xrrr8v2lh1c5rsi8667w-gperf-3.0.4.drv
  /nix/store/c0ip4in15cxif3dy5mqnd6vbxfkgv9jb-kmod-22.tar.xz.drv
  /nix/store/cyi1j5d2849nn7myi0i897qhl2b9xind-kmod-22.drv
  /nix/store/n96vrwhylrz9pv5dh6hqb75ir4gnr71v-docbook-xsl-1.78.1.tar.bz2.drv
  /nix/store/f1zl8n1wbsdj1jsjhykx8jcr0rvcp0wz-docbook-xsl-1.78.1.drv
  /nix/store/19qzp659hrcz78z2k599ky5qdp9q8hpx-docbook-xml-4.2.zip.drv
  /nix/store/gl5j80iqyziby4p5p71xxk2jnrw1dicb-docbook-xml-4.2.drv
  /nix/store/zk6lxa7kszqfcclsyxmhz4xadnmh13m4-libmicrohttpd-0.9.44.tar.gz.drv
  /nix/store/hm8hj7w09lmsylb2g3pd575ndqa2070c-libmicrohttpd-0.9.44.drv
  /nix/store/rbmfxam5dm26bwf1nm5x09ds04yf6y0d-kexec-tools-2.0.11.tar.xz.drv
  /nix/store/i8hw36w3b0wgcy2ma1ps7rkd0ksn4r64-kexec-tools-2.0.11.drv
  /nix/store/a8np884ph8m8ls6l6rxgdc1i7hxqd7b7-libseccomp-2.2.3.tar.gz.drv
  /nix/store/p8n7nla5285h924ldrgxq46fmz4lcvqq-getopt-1.1.4.tar.gz.drv
  /nix/store/h013ad18c1b27r5llzjw2rlrxlansk5s-getopt-1.1.4.drv
  /nix/store/lrgmq5zczljz5iz58n17hdbprlr5x86q-libseccomp-2.2.3.drv
  /nix/store/8m2brja5v44gawlwp8p7iz6pwvpsbs5z-intltool-0.51.0.tar.gz.drv
  /nix/store/wg14zddkrbk36hj8siipq82vyiq6kn4h-XML-Parser-2.41.tar.gz.drv
  /nix/store/a4dm5i69nps5qwdp1zb54f7xq9z6y67n-expat-2.1.0.tar.gz.drv
  /nix/store/ykbz8x0bryb1s2iclw4jx5a3fjkv2wag-expat-2.1.0.drv
  /nix/store/hpl0hpvcjwqdyh2qb62xgxbq21aazrlz-perl-XML-Parser-2.41.drv
  /nix/store/mal2i1cfvrchql8gqmv9zlw0d7zyawy2-intltool-0.51.0.drv
  /nix/store/j61a4x6p0qpnln9iqcb6iv9dgvym3ja6-dvp-1_2_1.map.gz.drv
  /nix/store/jx48w8w7iqhj92xzf5c90yg17zwxy10l-kbd-2.0.3.tar.xz.drv
  /nix/store/k06k8r94csbxscmxv6sn9rg9c9zqc9hs-neo.map.drv
  /nix/store/381hf1jv1jjkmn9vi9zh7swbq5rm779v-check-0.10.0.tar.gz.drv
  /nix/store/spwhp2x6n0dx70xaprc6f6bacaiicrv7-check-0.10.0.drv
  /nix/store/kwi8x7hkdzp6c69lilwyfv3864di1j7c-autoconf-2.69.tar.xz.drv
  /nix/store/7r06n5kxb9kqkyqicmpk34hxq7bb96cy-autoconf-2.69.drv
  /nix/store/6m97s9gg60ndkzsxp1khnd60vm9dskbi-help2man-1.47.3.tar.xz.drv
  /nix/store/ml10sw07afxcrm08a3428ym88fxhgv17-gettext-1.05.tar.gz.drv
  /nix/store/ang10iz6n06g2pjq6v2ik4incdj9lsij-perl-LocaleGettext-1.05.drv
  /nix/store/dhw2jk5g2p8mvfznbfbsvy4xcnl0qrys-hook.drv
  /nix/store/is2glryfps2s1ivw0clbwyr47n84dklx-help2man-1.47.3.drv
  /nix/store/y2wmsayv9n4vmwpd2acjw2qqxjy7pzx9-libtool-2.4.6.tar.gz.drv
  /nix/store/jxcy2h0lvz1zcw1yik3gn7hz2xxfizmq-libtool-2.4.6.drv
  /nix/store/8k0y3380gaairv77q1x3lc7nwnjk00n6-automake-1.15.tar.xz.drv
  /nix/store/nxxyyv4ldiynma8kxj8iy0c7k3j99q20-automake-1.15.drv
  /nix/store/sq1ykdghj1qf9j2n74b2x6rkky5pamf9-hook.drv
  /nix/store/pymf3x1xq2halahfaiqlannqglzz215v-kbd-2.0.3.drv
  /nix/store/2mdvvrndfkqy226iyxil5s4m7hz6i13b-docbook-xml-4.5.zip.drv
  /nix/store/rjgmc3q7is25c6w7afv98n1szk3ixhjf-docbook-xml-4.5.drv
  /nix/store/4pvq3z93pbs8v6q2jp4jyl6dklykcxj2-libcap-2.24.tar.xz.drv
  /nix/store/vz1la1n0f2jyg22ihyna5c7j9nqcnmzn-libcap-2.24.drv
  /nix/store/64mqydslbzbjpq04jlcwvprnxzl9wkyz-systemd-228.drv
  /nix/store/mypdfhg6sms79s7ksycazb8gwkri354i-dbus-1.8.20.tar.gz.drv
  /nix/store/abm0rrc8l8d118cirkx6azls234vl2lc-dbus-1.8.20.drv
  /nix/store/4jlsc0ldxw9djy0faagpywicrckr2zaf-mtl-2.2.1-r1.cabal.drv
  /nix/store/9l8nj8vkqy5y24djxjbkkcm9r33vv29r-gmp-6.1.0.drv
  /nix/store/bqxwp6l34ph72j4am9cm0df1kdl27xzm-ghc-7.8.4-src.tar.xz.drv
  /nix/store/nd6wai5v4jah47pjjnxga4pbspmhzcb2-ncurses-5.9.tar.gz.drv
  /nix/store/qk46k4wqdcxgljx194vmrzd12wcv4lix-ncurses-5.9.drv
  /nix/store/5hfjzqljxxz65lng8fsmk92ggsagncsj-ghc-7.4.2-x86_64-unknown-linux.tar.bz2.drv
  /nix/store/i8vdxpz9xzifip0lw3aw747cy0jsr6g8-gmp-4.3.2.tar.bz2.drv
  /nix/store/fq4z8xz6la70mv7pzy72dj68nahm3shw-gmp-4.3.2.drv
  /nix/store/rsh8aihivfli1fpa7z9w5iq9gpfbdcpn-ghc-7.4.2-binary.drv
  /nix/store/589nxnw9ff54hccziraj9v3gzfbgbg9w-ghc-7.8.4.drv
  /nix/store/9k6sxxjamg177aw5ckkvldzb6k8ybljm-locales-setup-hook.sh.drv
  /nix/store/hbi0w7iaf0zi2nwnb8y870iyx4sz2lsd-glibc-locales-2.21.drv
  /nix/store/yqpskrvik1n6p44dbijbcc35v7fxbmcr-hscolour-1.23.tar.gz.drv
  /nix/store/a8arrr91lsv4h92i6plmf7hy3r99s8m7-hscolour-1.23.drv
  /nix/store/8di35d9y4rgv9w24kawdkyh0spw51982-hscolour-1.23.drv
  /nix/store/p3ahikhv3104dgbx6qxhqakfcxizx6gw-ghc-7.10.3-src.tar.xz.drv
  /nix/store/z3yqqkl31zmy49xg6qrh146w63yh2dsn-ghc-7.10.3a.patch.drv
  /nix/store/77i4amli8dpkc4xgpyngspk2li67rclq-ghc-7.10.3.drv
  /nix/store/5qmpnr0wg80dxg66i2vgm6y0rqilmia3-hscolour-1.23.drv
  /nix/store/9a5c7bw9dhm5418bivzq4y0nfsf976i4-mtl-2.2.1.tar.gz.drv
  /nix/store/5hyhbb1w903nfqmj4p9hq5p7vicpx4v9-mtl-2.2.1.drv
  /nix/store/ciaxkjhmrhqldvhm3pl5shr23z645pxz-regex-base-0.93.2.tar.gz.drv
  /nix/store/0gxv86rvhgh83gl95z2iyjvcnf6l5vgq-regex-base-0.93.2.drv
  /nix/store/4n9rni7yylq5x25wv8y53yk34209idsw-text-1.2.2.0.tar.gz.drv
  /nix/store/1xmwzpq3rb7z9w514jv7dfqg3bdvspn0-text-1.2.2.0.drv
  /nix/store/cisxd2fiz638v5c4dpw001hzgxsa59d8-setlocale-1.0.0.3-r1.cabal.drv
  /nix/store/n3avx73f4gwgh4ybkm3pdpx7vzw9fj3v-setlocale-1.0.0.3.tar.gz.drv
  /nix/store/39cx2azzda1wirdqfmn93qbyw86k2n5b-setlocale-1.0.0.3.drv
  /nix/store/0knpn6z1i1zxbhw73c8kh1zgk4r3njsh-old-time-1.1.0.3-r1.cabal.drv
  /nix/store/6jdd60x9ik1jhh84d5fj3jc8r2g1jsah-old-locale-1.0.0.7.tar.gz.drv
  /nix/store/fp56nna53ys97jr04ja366rx937jlrj2-old-locale-1.0.0.7-r1.cabal.drv
  /nix/store/drq3h53kjnqivk33b5n3x4q78vgrfdw1-old-locale-1.0.0.7.drv
  /nix/store/v79lhikj49wica04vvj168gz3vsh3xsk-old-time-1.1.0.3.tar.gz.drv
  /nix/store/4rwyg9839cimiqpqi38s4fz7hhwbn0ab-old-time-1.1.0.3.drv
  /nix/store/i38kxz5c88dmgyvsg51ckmjh1x4df00r-libXrandr-1.5.0.tar.bz2.drv
  /nix/store/qsvn8sx9yarm3l8mdzhkxgapn081cx8g-randrproto-1.5.0.tar.bz2.drv
  /nix/store/n0gmw1ljri5gll5d56xrazpqikgbcflb-randrproto-1.5.0.drv
  /nix/store/55zwxg7mpjsxpxsg3n5j3d8am80579jj-libXrandr-1.5.0.drv
  /nix/store/l6dpn0rhvb23y0fcqg09mk3xlkhs8mbn-X11-1.6.1.2.tar.gz.drv
  /nix/store/s7jcfgmf2b86gv1gy217nn0lbmiwixx4-data-default-class-0.0.1.tar.gz.drv
  /nix/store/d2c34p58m3f3rvvy79illn6rr87a7z95-data-default-class-0.0.1.drv
  /nix/store/rmgqcvbs7hfxmzr0p3mhqk350w86a87b-data-default-instances-base-0.0.1.tar.gz.drv
  /nix/store/8ipw38j7yard9sj0z0xzxz4d9h5lhsip-data-default-instances-base-0.0.1.drv
  /nix/store/p6mccc1dqj4x9isgl705w0wc7338ik1z-data-default-instances-dlist-0.0.1.tar.gz.drv
  /nix/store/55k3vyli557na677yljfj01zg8hfria2-QuickCheck-2.8.1-r1.cabal.drv
  /nix/store/dyk85vs5vrczbi7p0rw565pcgzw3z17w-random-1.1.tar.gz.drv
  /nix/store/6m5lrbmyspy7czhdjhx11c0yz15h99py-random-1.1.drv
  /nix/store/7q3mz3kf6bbw5bw2nd7p41mlnfgfjp8b-QuickCheck-2.8.1.tar.gz.drv
  /nix/store/fq4aqh1hbapa7axyy335zkwlawj79cb1-primitive-0.6.1.0.tar.gz.drv
  /nix/store/pwzg14jn644nprfjlv1rr0jq8iicgai2-primitive-0.6.1.0-r1.cabal.drv
  /nix/store/15mjaz7gx7r637v794iasrdhnygkh424-primitive-0.6.1.0.drv
  /nix/store/hnrq3y06x53x2x8b9is4n25f74f4sxv8-tf-random-0.5.tar.gz.drv
  /nix/store/bwzjwbxp3zbb35x3acc836i9590wnh28-tf-random-0.5.drv
  /nix/store/si0pjzqmfp1qyvm3mxppaif2n0kimhmj-ansi-wl-pprint-0.6.7.3.tar.gz.drv
  /nix/store/7m425364c3yljvn6ba8jgdrdzk7k1xza-ansi-terminal-0.6.2.3.tar.gz.drv
  /nix/store/zqsrwx9pw6hm1c6yins481l852x5620g-ansi-terminal-0.6.2.3.drv
  /nix/store/21p5kazdhb37p9n2mgxha66w5aq5iv63-ansi-wl-pprint-0.6.7.3.drv
  /nix/store/cazx7q87x4zdim4jiwk512hv45qjky8k-test-framework-0.8.1.1.tar.gz.drv
  /nix/store/s1cl8sm50yhyssdfrfq2f2ncxn60nvg2-xml-1.3.14.tar.gz.drv
  /nix/store/gi8alyili4kw9yvw2i3l1nn4kzvrrr5n-xml-1.3.14.drv
  /nix/store/hllynl8fb4v97m8cq4m450n5khqs4qsx-test-framework-0.8.1.1-r1.cabal.drv
  /nix/store/rzcagynrxpx7slcnjzvhxg9z9i05xgl3-hostname-1.0.tar.gz.drv
  /nix/store/klid8j1y7vrzzd5408n5jqjjqvbh4nbp-hostname-1.0.drv
  /nix/store/49lm9x4lrf0h0nsr30mhwbvh67y0ddic-regex-posix-0.95.2.tar.gz.drv
  /nix/store/r53vd5pbdfqzarjriyrg4iyb6wwihyxi-regex-posix-0.95.2.drv
  /nix/store/k9r3bc2wrpamk4dd0fxqisgsw4xbykky-test-framework-0.8.1.1.drv
  /nix/store/dhcs8nql6lxj1drn77dmlyj7l8nmmhww-QuickCheck-2.8.1.drv
  /nix/store/q41acck53lnnh0nrqnqn5l7j2vdl391v-dlist-0.7.1.2.tar.gz.drv
  /nix/store/zqgvcnfqfn4w012zx49rrqnbgm3g14hy-dlist-0.7.1.2.drv
  /nix/store/m72va2r0rm9wv1ws5xqk7qhqiwzaycaq-data-default-instances-dlist-0.0.1.drv
  /nix/store/myca8bk8jbdy1697a4fms5hbznqs40gf-data-default-0.5.3.tar.gz.drv
  /nix/store/jzfrzl34hr81dgdihg9lsg7pk065c4ds-data-default-instances-containers-0.0.1.tar.gz.drv
  /nix/store/njdcnv7jk16lm5abwhjhim4lyp8955ng-data-default-instances-containers-0.0.1.drv
  /nix/store/v1pspgas0ba1924d9n0zmwx5k3piyks4-data-default-instances-old-locale-0.0.1.tar.gz.drv
  /nix/store/q4lfwam877bfvq6y7yf31j602f6ny87w-data-default-instances-old-locale-0.0.1.drv
  /nix/store/lx5b2yd8g1mkkjw991bg17y6b16j87xf-data-default-0.5.3.drv
  /nix/store/bi1gvqb1csch5vjgja4ys3ds45lx09h6-xineramaproto-1.2.1.tar.bz2.drv
  /nix/store/1141m29y5pr8m4xmrld4cb0q9vkxwkpz-xineramaproto-1.2.1.drv
  /nix/store/am92kf6ppxs0c168qa02g199858hc99a-libXinerama-1.1.3.tar.bz2.drv
  /nix/store/wy2kl67njbkf9y940d67lk3sx6jq29jz-libXinerama-1.1.3.drv
  /nix/store/51mbs22ym4wkvmfkgsf490xa20c9if91-X11-1.6.1.2.drv
  /nix/store/2xsj8fx4yrq99n99nnxw5b70sj3hh82j-split-0.2.3.tar.gz.drv
  /nix/store/554vgy4r7v6bfffc7fjjw1y084f0bn20-split-0.2.3.drv
  /nix/store/72qha0l93ha2gdpljgjx0ksmamijfz09-exceptions-0.8.1.tar.gz.drv
  /nix/store/an0x4ivwls9b4fniiqxazs7kw0c7yz77-stm-2.4.4.1.tar.gz.drv
  /nix/store/h6b3grd0d81xsh6s2yd8vilf6y53bjpc-stm-2.4.4.1.drv
  /nix/store/f7a6nl8nk0lyb3fn3ljmxsch08r4g671-transformers-compat-0.4.0.4.tar.gz.drv
  /nix/store/j9m35vrkhlf4x2k2zjf65rmrfrj8d70b-transformers-compat-0.4.0.4.drv
  /nix/store/jyzjmlg2bvx868c2b2rm42jd5jdqlydw-jailbreak-cabal-1.3-r2.cabal.drv
  /nix/store/vd8iycv1paiiay39hxa32pz02ha64zcy-cabal-fe7b8784ac0a5848974066bdab76ce376ba67277-src.drv
  /nix/store/x671g1rx7rq4946chdv1mp2xkqd69f9y-Cabal-1.23.0.0.drv
  /nix/store/y0hbil56qlqx4468g1dz2mwb3bp864qg-jailbreak-cabal-1.3.tar.gz.drv
  /nix/store/n48ckdlvlly787a7gsv0fy12ixvcxq1i-jailbreak-cabal-1.3.drv
  /nix/store/7kng6gp2npd90qj15j0ma6yh7h9s3qdm-exceptions-0.8.1.drv
  /nix/store/7swk2mzqm6rcxv9424dklqcib07x370v-ghc-mtl-1.2.1.0.tar.gz.drv
  /nix/store/5szj0gp7vn66gglsqvyqnl38d1n90zg6-extensible-exceptions-0.1.1.4.tar.gz.drv
  /nix/store/gjhcmgs4gf42xwr487r6qgf83vpakm8l-extensible-exceptions-0.1.1.4.drv
  /nix/store/6y0mb6g1n0y82gc68lqy9qhrvslnwnfx-ghc-mtl-1.2.1.0.drv
  /nix/store/j3i6dm4z4qwg04fbd57wkc9ql2yq6vws-ghc-paths-0.1.0.9.tar.gz.drv
  /nix/store/d6x4f6isb5glc4ipcl7p462lxhjxi95k-ghc-paths-0.1.0.9.drv
  /nix/store/fd1dw84w5ggllagy91cfb227fxwyr34v-hint-0.4.2.3.tar.gz.drv
  /nix/store/gnr8r1n920xqbv18q9sqfwnfaavjxxmx-hint-0.4.2.3.drv
  /nix/store/0prcw376ds9bkllggc90imp47133r3iz-xmonad-contrib-0.12.tar.gz.drv
  /nix/store/krnbay2rqwp1w6n567p2y28piyzd2dlk-xmonad-contrib-0.12-r2.cabal.drv
  /nix/store/jpq8wr98f7zg1pdc3ij1avjbgkb40cg7-xmonad-0.12.tar.gz.drv
  /nix/store/2i0bfyjpib39dl6nxf8svk6nzjhf1yra-utf8-string-1.0.1.1-r1.cabal.drv
  /nix/store/rs9kgqyf2s6m0g1qc58zy69ihpklnp3l-utf8-string-1.0.1.1.tar.gz.drv
  /nix/store/v1ydg09lw6lflm7bq706kkqwf6b6f8dz-utf8-string-1.0.1.1.drv
  /nix/store/la834z2hkp1c8djyc5w3g8b73ig15lwz-xmonad-0.12.drv
  /nix/store/fqinj5j18jvc8bnby5l2qvw7ivmvv59p-libXft-2.3.2.tar.bz2.drv
  /nix/store/870r4l5q89dgahf640arrhbrb203jbna-02-ftsmooth-2.5.4.patch.drv
  /nix/store/liy789zrrg5i2zmdcjgdq3pb1azamb7x-freetype-2.5.4.tar.bz2.drv
  /nix/store/p956dg22ab7wfh1p7aqhxj5xnr8l9k5h-which-2.21.drv
  /nix/store/s1byg27s54ha97xi36bazahrpqzjaqa4-04-infinality-2.5.4-2014.12.07.patch.drv
  /nix/store/z13inw2hsdi3aifrq5zq2z97pkv64xcj-03-upstream-2014.12.07.patch.drv
  /nix/store/3cx9s4d129y0jmqrs628lc1qiqgbciwr-libpng-1.6.20.tar.xz.drv
  /nix/store/nvrfp6dq6zfqwmqjd42162fr7dyvvxa7-libpng-1.6.20-apng.patch.gz.drv
  /nix/store/zqlcm64qaawdnv4wxdrwccr3xw60v2p4-libpng-apng-1.6.20.drv
  /nix/store/kmbzxs99kwx8hqwns5q7sa17r252jjn7-freetype-2.5.4.drv
  /nix/store/7kdqyz16di05cii9s28gmn9zjnjv7bgx-config-compat.patch.drv
  /nix/store/7wlr4p9xdx8jj8byhxh12rrdfj67vw3z-fc-cache-bug-77252.patch.drv
  /nix/store/dpvbhhndz7yc6jjn032g96hdcsl03z8d-mkfontscale-1.1.2.tar.bz2.drv
  /nix/store/gaanr8sxj9g7chmwzyv6643m9vmf6x82-libfontenc-1.1.3.tar.bz2.drv
  /nix/store/sip91g0k4b1b5hh36j6ia352lyb4w4vq-libfontenc-1.1.3.drv
  /nix/store/y5rmr93qb5grrlnqryh099sdbwcw1l0s-mkfontscale-fix-sig11.patch.drv
  /nix/store/966na90g71xpgv806fsn863k7y4hdzb5-mkfontscale-1.1.2.drv
  /nix/store/flw7ywjdljp7x1fz6qlsq69wl8dczg5h-font-bh-ttf-1.0.3.tar.bz2.drv
  /nix/store/s309i36vvg3vd5a87j2cjlilm3ssa6as-mkfontdir-1.0.7.tar.bz2.drv
  /nix/store/ly0xr6pxyz071lap1h3assbfkqphib0j-mkfontdir-1.0.7.drv
  /nix/store/m4vl98jv2bfkcz3gm88xsvnpijkb07gs-font-bh-ttf-1.0.3.drv
  /nix/store/w4bpsrmiyabr2p0ygqh7hzadyzka05kz-fontconfig-2.11.1.tar.bz2.drv
  /nix/store/pgw3kd335ngw21ng8ij7b7yql59jdzjl-fontconfig-2.11.1.drv
  /nix/store/0ycrc7a6j2q8460w6qgf67r7n3cqrjv8-libXft-2.3.2.drv
  /nix/store/xx8vrlik3509dawn3hylbr5jn63bhq1l-X11-xft-0.3.1.tar.gz.drv
  /nix/store/vw27avh6hq8zw1nxy7cmpna7v9lc9pal-X11-xft-0.3.1.drv
  /nix/store/hrc6il5b52mn4zgxlzdh917wi57vpmlm-xmonad-contrib-0.12.drv
  /nix/store/1ka7f3fyzppxx6003p1z6xhkxmk1jy1k-parsec-3.1.9.tar.gz.drv
  /nix/store/jcbvf5qxl5ffvaip3ylvk5zzpaangn88-parsec-3.1.9.drv
  /nix/store/fm49phxaird3r1i599yqqji1ja0zxa8g-network-2.6.2.1.tar.gz.drv
  /nix/store/nz6li58v0z6wkqnsd80xvr0wip32pdyp-network-2.6.2.1.drv
  /nix/store/zj41f9hlxjbni3qhlpdc7aj14sh8g5zd-xmonad-extras-0.12.1.tar.gz.drv
  /nix/store/qwkppcrbp7zvm8xm5zf9pqxm3mz8qp44-xmonad-extras-0.12.1.drv
  /nix/store/fbabfyk0mmw9fbkjp0i9rmll9dliwlb2-ghc-7.10.3.drv
  /nix/store/snka8wwargj5b6ybmd05z3xmmilg87pc-libXaw-1.0.13.tar.bz2.drv
  /nix/store/p4fqh0klslsi8mdi7jw81myyyjax4g2h-libXpm-3.5.11.tar.bz2.drv
  /nix/store/yszdvfgs3vzmsa76f8asal9p821gnrss-libXpm-3.5.11.drv
  /nix/store/66fj0jsa42sqif3pih582kabr6bp78a2-libXaw-1.0.13.drv
  /nix/store/ry9p7x026bxzr1if748zf6ss09gmfx83-xmessage-1.0.4.tar.bz2.drv
  /nix/store/xinnyacq3jv7vfd2kpwfp0s3kpyh0ldn-xmessage-1.0.4.drv
  /nix/store/anyam5wjmyxyj5fhbr372m7q9xs20804-xmonad-with-packages.drv
  /nix/store/qa8q7gk1n1imnrnpign2gvn4awz1399g-libasyncns-0.8.tar.gz.drv
  /nix/store/1swhzk300pa9cg9vs5afa669ss13vg05-libasyncns-0.8.drv
  /nix/store/w9qgcidwxc3nzb1cwrk455gy25m4lq3n-speexdsp-1.2rc3.tar.gz.drv
  /nix/store/b5s5k690h5whyx6ny7mfblqx70a5bdna-fftw-3.3.4.tar.gz.drv
  /nix/store/xpl0kg5sz456zr103jzl6qriz28vqcs7-fftw-single-3.3.4.drv
  /nix/store/2wb5ci9hw40vhs7i6ia27gv9psz1cxfv-speexdsp-1.2rc3.drv
  /nix/store/2bjg4bqc1ccddvl1aadr52cqxlbqjzgj-webrtc-audio-processing-0.1.tar.xz.drv
  /nix/store/6jn9amgf3h8wsqf2j26dd8sqwgqyifdb-webrtc-audio-processing-0.1.drv
  /nix/store/9bnd22558pbm4l45lzgbwapijh25f1gz-pulseaudio-7.1.tar.xz.drv
  /nix/store/yy9q6wbdxpjaw7f1y6x6faphjb09m8ky-json-c-0.12-nodoc.tar.gz.drv
  /nix/store/9x209gjgv6x7pnnqm02hba0d16r8qls7-json-c-0.12.drv
  /nix/store/db3hsd0al62gxgrqzyx7sf9hxk49s1si-libudev-228.drv
  /nix/store/5m5y8f4ra578v3q6fzdgsaq44jr4jyxs-libvorbis-1.3.5.tar.xz.drv
  /nix/store/32lhpdxlg331clq5i6sab8wa56w586lj-libvorbis-1.3.5.drv
  /nix/store/wpha3naf2k6h1vpq9jyaw96h07gd5hk8-flac-1.3.1.tar.xz.drv
  /nix/store/mf90k4kzpp3kikx2c38qqi7fbwibj2ac-flac-1.3.1.drv
  /nix/store/ziw92wbyk3sp131wsl5iyjh9kjzqriws-libsndfile-1.0.25.tar.gz.drv
  /nix/store/qf5a30ixna9w0a8pqysp260k1379nby0-libsndfile-1.0.25.drv
  /nix/store/kfgd1ykr7fvykpmppj18j62binpx0mk0-alsa-lib-1.0.29.tar.bz2.drv
  /nix/store/qpn9wlss6zwja67clqfrpdqwhiihjm3w-alsa-lib-1.0.29.drv
  /nix/store/bh9qxdp1fzdcax04r614xh9ajg6ghn67-pulseaudio-7.1.drv
  /nix/store/h1syppqhv5d9d4sklg36hwglb4kyrlhb-vaapi-drivers.drv
  /nix/store/5v6cnbddv16l4amkz0dqa7bsilvhdrb1-nasm-2.11.08.tar.bz2.drv
  /nix/store/7zy65vssv4p236cpyp1yxcqq9zngakzi-nasm-2.11.08.drv
  /nix/store/kb93rhv9269z1sq8ibvm68w042l5wb0n-libjpeg-turbo-1.4.2.tar.gz.drv
  /nix/store/ab469ppdxq7j954mm8m8ik2ana5wvri4-libjpeg-turbo-1.4.2.drv
  /nix/store/hhcfm25c2a3xgq9jr4m7761r08j79irg-feh-2.14.tar.bz2.drv
  /nix/store/k3zs2s8g58vaiz9jnlb875hrw0qjmmql-libexif-0.6.21.tar.bz2.drv
  /nix/store/k762yn85bzs8dllrknpx82nydklpgri3-libexif-0.6.21.drv
  /nix/store/qqg058pvnjrx8iyxq8in2rgs50b74jfh-xlibs-wrapper.drv
  /nix/store/97mzbhr4glrwfj84ydjaa42chblrn2jp-tiff-4.0.6.tar.gz.drv
  /nix/store/bs7ir05ks28ixp089djvab7w5zkbq6qn-libtiff-4.0.6.drv
  /nix/store/1i4zjmmgaqyay215iby542yfw5fa4hcf-docbkx412.zip.drv
  /nix/store/yc48l9v4rn3x0kf9h8rdb3sflmmi8avf-catalog.xml.drv
  /nix/store/cqny52ba0hn5xpz75h8kb8qgk2fp5sf6-docbook-xml-4.1.2.drv
  /nix/store/mwpwp5d1fqci8f3bh4k57v2spz7xbb4k-giflib-5.1.0.tar.bz2.drv
  /nix/store/y025jny7jvd0m5cvc6iq7y7m731kpkjv-less-481.tar.gz.drv
  /nix/store/2pssany7b73qjj7cdvfc21gq8rzrnysn-less-481.drv
  /nix/store/4m2rcbsk94faw2f6akvds0yyjxasdndx-man-1.6g.tar.gz.drv
  /nix/store/2v4zvwssixbv6f9fhn7r1bs403pxyrls-groff-1.22.3.tar.gz.drv
  /nix/store/r1kg7zx5h9mjmhiivcjc7ry2h2kkpwgn-groff-1.22.3.drv
  /nix/store/8v3ki2fm8rqdsrgqra3mvsx6b9fb2ch8-man-1.6g.drv
  /nix/store/ghs8nbj63ila5n6qclsb8y4sn3228bzk-https.patch.drv
  /nix/store/x8h4ash5ilccn8r645dgypbphq0fwqly-gc-7.2f.tar.gz.drv
  /nix/store/x1m3llaz17d8q38488qdx7nqrarn3w9b-boehm-gc-7.2f.drv
  /nix/store/8f4q63bqiq031iz5zxsc5zddzp9jvfnv-git-2.7.0.tar.xz.drv
  /nix/store/72l3x7kkixz56j2ijh1vdh38ql000mim-CVE-2015-1197-cpio-2.12.patch.drv
  /nix/store/nqhq7908g97x7bzl458zvy2i3qd46idg-cpio-2.12.tar.bz2.drv
  /nix/store/8xp6znjw86n8p0f96znnszgd4k1nvsi8-cpio-2.12.drv
  /nix/store/26h0k2040fbi61x0wa6dp1s5cffcwlxj-git-2.7.0.drv
  /nix/store/f2f3kca9xadqkbbnmf1d5pzgbya163kr-nss-3.21.tar.gz.drv
  /nix/store/g0qhxwl28l4sn4g4ra8vziihm98jgxl0-URI-1.69.tar.gz.drv
  /nix/store/cp140brl9jp3v66xdkdhgdpfj2m5lpl5-perl-URI-1.69.drv
  /nix/store/16z260mfycc0kvn7l9zc1db1ppni03d7-HTTP-Message-6.06.tar.gz.drv
  /nix/store/wii6dmcjwxxskbpmyd7drfsxznq83xpx-IO-HTML-1.001.tar.gz.drv
  /nix/store/kvr3afz0zj1c8wh6438xv62zzmigy1q3-perl-IO-HTML-1.001.drv
  /nix/store/ri9rslfb79ghr8vk3hhpzczdxc4a9i0h-HTTP-Date-6.02.tar.gz.drv
  /nix/store/lnfnhgig84ll1797bfpc233x0a2x3zl3-perl-HTTP-Date-6.02.drv
  /nix/store/sa9l0bajvncrqlg874wrkma1affx77hx-LWP-MediaTypes-6.02.tar.gz.drv
  /nix/store/q4nvhlf0yhkgcsyx3mdbv252bbx9b2dk-perl-LWP-MediaTypes-6.02.drv
  /nix/store/mfy6bs8ik770m746x9nhrh8wrranahr7-Encode-Locale-1.05.tar.gz.drv
  /nix/store/wprfai59f949z74n1p3q4zp7l3dcwr0c-perl-Encode-Locale-1.05.drv
  /nix/store/fqlwwalavybkqw6xa1r1lz8rpbvfi34y-perl-HTTP-Message-6.06.drv
  /nix/store/ik1vdkcdrvc9bf2gm9njm77xhy601am4-Net-HTTP-6.09.tar.gz.drv
  /nix/store/h6ljc70jcyyp3i5jbwd9n4980bgmxgwv-perl-Net-HTTP-6.09.drv
  /nix/store/gdji4b40vq7rp5g404w694f8l6micf7k-HTML-Tagset-3.20.tar.gz.drv
  /nix/store/6xhn21qyyjbz103xk9p0ysxr4sx4waji-perl-HTML-Tagset-3.20.drv
  /nix/store/fdrr5vslvznln2ilwgcywh21ww53irk5-HTML-Parser-3.71.tar.gz.drv
  /nix/store/i8lg8rg7a16bk1550ahz4665lh7j1kga-perl-HTML-Parser-3.71.drv
  /nix/store/lciw1nq5675n0rj9sahrgmbnp6vhia6p-libwww-perl-6.13.tar.gz.drv
  /nix/store/18ffz683zjz7flf4s7yy8vidkxwqylfq-WWW-RobotRules-6.02.tar.gz.drv
  /nix/store/nvcj2lkg1nyfdamlgaa078j4mg7aniy7-perl-WWW-RobotRules-6.02.drv
  /nix/store/f4pm3yn5dk66lqw2s64avbhbizafpich-HTTP-Daemon-6.01.tar.gz.drv
  /nix/store/q205iqwl0sxibry61afk4a0n8m680cv1-perl-HTTP-Daemon-6.01.drv
  /nix/store/3ac7ww2j7gwxp6sz8wvb1flda3g0py4j-HTTP-Cookies-6.01.tar.gz.drv
  /nix/store/w9qa6s82j3d4wv0nzzmfw7ihmq5ibirs-perl-HTTP-Cookies-6.01.drv
  /nix/store/j2715p4q1371dx37jbwkw1ibzvlsdbl9-HTTP-Negotiate-6.01.tar.gz.drv
  /nix/store/zfqs13rvvb33xn188xk89mrylp2ivnr6-perl-HTTP-Negotiate-6.01.drv
  /nix/store/58qs383pl48znk10vhb2nmbz7gzmqslr-File-Listing-6.04.tar.gz.drv
  /nix/store/zs63naawayy1r5jrfqwf46igxqi12iy5-perl-File-Listing-6.04.drv
  /nix/store/rm79faz65083ls2mvc68yimjgn97w1sp-perl-libwww-perl-6.13.drv
  /nix/store/j4xf2nr07ha7cp44a6szp6fvgybsnrr0-nss-cacert-3.21.drv
  /nix/store/yswah7v5jc7r8wxk3n68n2jvy68syd7y-w3m-e0b6e02.drv
  /nix/store/msm7zli9hp50w15yjz3bm2l4k0r519gc-w3m-0.5.3-2015-12-20.drv
  /nix/store/zslnbnaprqgzyfbxrrg0wdzdgvl7rcav-xmlto-0.0.26.tar.bz2.drv
  /nix/store/zh29aqg5qfbdlxhhaqpr4zw2f6mzr20d-xmlto-0.0.26.drv
  /nix/store/vzfjwx830gcccibwnxvbngchxbjyhma9-giflib-5.1.0.drv
  /nix/store/x978c3zxc213anx9mis12y12gx3qyyap-imlib2-1.4.6.tar.bz2.drv
  /nix/store/rlb911835m4qsm2hnd0hpjbbqap2z486-imlib2-1.4.6.drv
  /nix/store/idgn42i5acbqg9ldi3ajf659xcg2ylh7-feh-2.14.drv
  /nix/store/1mszqiidladnvkx8vwsjqzq2viqyb1v1-2.0.tar.gz.drv
  /nix/store/l3gxzhhhjcsk54lf43vi7n23j7fv0l09-slim-theme.drv
  /nix/store/n2h3axcwivdv6xfr57w9p50lbrl2dfc1-Xresources-Xft.drv
  /nix/store/wa74xakb0r3bfdnrw3bmm4njy107rwny-luit-1.1.1.tar.bz2.drv
  /nix/store/1v8sabma5c3m9shk604bfrqqw259gcn1-luit-1.1.1.drv
  /nix/store/n4lc8nwmqdx94nzbrx2f3wqgvcm261h4-xterm-320.tgz.drv
  /nix/store/whkk3sv5dyi56x7r005wpclqyh88rany-xterm-320.drv
  /nix/store/32ng7pzj9jmlpsvqk2flgrwr07wlg5g0-mcpp-2.7.2.tar.gz.drv
  /nix/store/ihkmc75wwrf3g0f117gd37yahs7lx0p4-mcpp-2.7.2.drv
  /nix/store/mwqmjv22iwqspz1i8rk60h8991hgszsi-xrdb-1.1.0.tar.bz2.drv
  /nix/store/xdcw0qy608f7pjl17vcigvzzzqaz1qpb-xrdb-1.1.0.drv
  /nix/store/08xsip3w32nrdrj25fq64vc5rlgp2xmv-xsession.drv
  /nix/store/m2ip2qikkn3af56m5v11mq786rfkcg3k-xprop-1.2.2.tar.bz2.drv
  /nix/store/09p4dzb3m43nblqlsp9079pysw1vh3hl-xprop-1.2.2.drv
  /nix/store/0d7062lbmppmvfi9nrrm1l2nkg48mjil-libglade-2.6.4.tar.bz2.drv
  /nix/store/p1kxg3rg3wis25xkcyw395gfrd2ayhn6-fontsproto-2.1.3.tar.bz2.drv
  /nix/store/6x2aybac2jv37aprv265l19k4mbhx1l6-fontsproto-2.1.3.drv
  /nix/store/88fbnf53pr1q45kf1asa87q4yzcjclsi-libXfont-1.5.1.tar.bz2.drv
  /nix/store/5qbw0jkjjjpi5jfjvrqfb9f8lhgggavs-libXfont-1.5.1.drv
  /nix/store/i0wh9878m9x893qz83g94jjbkh4851nr-bdftopcf-1.0.5.tar.bz2.drv
  /nix/store/1hbaaczbh2lnak9z87bhyyl6x4vabbl7-bdftopcf-1.0.5.drv
  /nix/store/wnswl09bg6gz96q4bmr5a7qaqd3jscah-font-util-1.3.1.tar.bz2.drv
  /nix/store/anckbiifmdggrz5a2bpan8f7p2jlcff3-font-util-1.3.1.drv
  /nix/store/bpqjh5pz7l3nvmxcj7b57wmw4ggbaz92-font-bh-lucidatypewriter-75dpi-1.0.3.tar.bz2.drv
  /nix/store/74xwmycnh3hi7w51iq47iprqs5d4s0xq-font-bh-lucidatypewriter-75dpi-1.0.3.drv
  /nix/store/qswj59s6crzidi4wmg4i1yx16lc1djy6-font-alias-1.0.3.tar.bz2.drv
  /nix/store/26rh28fga87vjx72jdjm7hs9s6949lyh-font-alias-1.0.3.drv
  /nix/store/gcwd7k5c0irczvw517xdhg3fpj1y7bnc-font-misc-misc-1.1.2.tar.bz2.drv
  /nix/store/bwydbx6l2i4085ci0hh7dzwb8rns53yx-font-misc-misc-1.1.2.drv
  /nix/store/4nw3ca4ndsyh9441hrlwjq5ap9jy0gq6-font-bh-lucidatypewriter-100dpi-1.0.3.tar.bz2.drv
  /nix/store/dvgbvbf0n326c24g1s9d2fh2zqg13110-font-bh-lucidatypewriter-100dpi-1.0.3.drv
  /nix/store/mr8gvncc07bm443brmy7fi7pqdyfrjls-hartke-aurulent-sans.drv
  /nix/store/hdkb8han5d7lawfhg9n0c7k17ihjak6y-aurulent-sans-0.1.drv
  /nix/store/3n8a92mfcsga3qib8jwh3b06yw5cwdyd-libpaper_1.1.24.tar.gz.drv
  /nix/store/44s26v68mw89kq6j8a22zfaz07xqcprb-libpaper-1.1.24.drv
  /nix/store/pka98y091r4qd52d2gar1lwc25aqwrry-libusb-1.0.19.tar.bz2.drv
  /nix/store/pxmimd0nikdq0n9642c56jb02kax8kdc-libusb-1.0.19.drv
  /nix/store/rb97jwsbvjiq3w731vfhpwdrk2canhya-cups-2.0.4-source.tar.bz2.drv
  /nix/store/5f340m0x8m9qy3ax4dkakcqq18rdaznk-libdaemon-0.14.tar.gz.drv
  /nix/store/0m8zn3l1qhbdcy2nlcpz3h48fxfjjhd7-libdaemon-0.14.drv
  /nix/store/5cm446gh9nfdhkfpd8vf7xx44cak24bw-avahi-0.6.31.tar.gz.drv
  /nix/store/vzpqz661v931hzm28sps8ypvcidy6y09-avahi-0.6.31.drv
  /nix/store/pqgd1wqqnpx1imfkxg0y263amjxhky3d-libtasn1-4.7.tar.gz.drv
  /nix/store/x1q22kwhnjpd3kvsq7aj9qhavbnndhf7-texinfo-6.0.drv
  /nix/store/1l649rwm3k229gyna6jn2wiq7xi414nx-libtasn1-4.7.drv
  /nix/store/dy7j7i6njaxc45fvzdfn0lvfww8s4l4x-gnutls-3.4.6.tar.xz.drv
  /nix/store/8p3nqzj6ph3vvajsv2zcp80xhc5ibfyf-nettle-3.1.1.tar.gz.drv
  /nix/store/fwrj73vpx0f8kcf6545mmfc4gar6mm8j-nettle-3.1.1.drv
  /nix/store/6xavbvx2lhxgm1216hzzkzj2h9vdq63x-libidn-1.32.tar.gz.drv
  /nix/store/h9l2bismnyc3pm8ncj093qzmg0m26kc4-libidn-1.32.drv
  /nix/store/254fyp4mc9p82fqzadw4jq0vn6mxqs6x-guile-2.0.11.tar.xz.drv
  /nix/store/38c2gbhq6xz0dsffb7lb9bhdbivqmil6-readline63-001.drv
  /nix/store/446mg0mfgc01s8xwsn8jbnbyahfmlln8-readline63-002.drv
  /nix/store/b96z8naii0xsy589avzx4vbvv28js8d6-readline63-003.drv
  /nix/store/c3rw4yflnsbs7z141nr30ws07njna8py-readline63-008.drv
  /nix/store/camhw3173g1kncjgvnv2m3873aqgmd5b-readline-6.3.tar.gz.drv
  /nix/store/dwf2zzrxbh28w1ms3argc6r23idi0c52-readline63-006.drv
  /nix/store/irpms839zjln5ajamh0jbr1y0s265r3h-readline63-005.drv
  /nix/store/mhgnyixvw91a12rzbnh0i67cbl58216y-readline63-004.drv
  /nix/store/z4d7jn28rdbyxjkav713qb0iv3fyybpz-readline63-007.drv
  /nix/store/62xfviqp1qvl91wi2mg1ry10lgrry5ms-readline-6.3p08.drv
  /nix/store/f3z3my6ci1nwn41wsxngkkbh2vc1f52n-libunistring-0.9.6.tar.gz.drv
  /nix/store/wpaza7h13690x7bb1aa234pqlcqm19vr-libunistring-0.9.6.drv
  /nix/store/939bh3ijqv7zff1n0p7x5yi3r5b2mcz6-guile-2.0.11.drv
  /nix/store/bm6bpd17gf64p4k6ncpzqghb2l4fm80r-autogen-5.18.6.tar.xz.drv
  /nix/store/hcc2yfiww6dvrl3nk01y34ggy4vh8cyd-autogen-5.18.6.drv
  /nix/store/h2mxwigiqkgnky409zmzx4kp2dd7z0nz-p11-kit-0.23.1.tar.gz.drv
  /nix/store/kji1vn9abwaxx0s9r4nqj0f749r57c07-p11-kit-0.23.1.drv
  /nix/store/np2p4143rf2piykbxs2k793di48q7hh2-lzip-1.16.drv
  /nix/store/411i25gyv2w4ih3c97k2x265yd3w65zh-lzo-2.09.tar.gz.drv
  /nix/store/ydwlfi53mqg8p9sf8s0lnpm3hbl5d59k-lzo-2.09.drv
  /nix/store/ilsl9x3yqfr27b0g4a4788h4hxakz7qx-unbound-1.5.3.tar.gz.drv
  /nix/store/mw2hx95ymw55h4rh6v6nv5f6jrxnh1rw-libevent-2.0.22-stable.tar.gz.drv
  /nix/store/nax08cvxcx3q85naflx6l6r06jbplp2v-libevent-2.0.22.drv
  /nix/store/yl06rxxpqspk18dq4c8k7vl1ilfdj5qx-unbound-1.5.3.drv
  /nix/store/xadbij05ax6lk1nj5na8mjygjzmf3pkc-gnutls-3.4.6.drv
  /nix/store/bf2vv2h101rf09pl69fklbix7px7j8wh-cups-2.0.4.drv
  /nix/store/w7b08341qz8y35q7pdmdmj1g537ajr51-lcms2-2.7.tar.gz.drv
  /nix/store/f4hxgi18blxapn27jyp06a1h6s3gidzm-lcms2-2.7.drv
  /nix/store/ms4bq3785qyjn8qvnfjbjxj7yxwknspx-jbig2dec-0.11.tar.xz.drv
  /nix/store/w9pr9i4js4321c0c4pfkx7w5gl0z1qld-jbig2dec-0.11.drv
  /nix/store/y3zw5fyrfnqy2ir75p16ivm1aa6ln4xv-ghostscript-9.15.tar.bz2.drv
  /nix/store/nq92x4zbj6a0iw9rhml62zzs0gvvmq6h-ghostscript-fonts-std-8.11.tar.gz.drv
  /nix/store/rfjnp61da30nhvjhf8qmwgy4wiifbcz1-gnu-gs-fonts-other-6.0.tar.gz.drv
  /nix/store/yq9kmz88pza4x1lcjipqclic94qmk1sa-ghostscript-fonts.drv
  /nix/store/kxb1vg3nw3y53j3ppzix5lfj8f9d6zcp-ghostscript-9.15.drv
  /nix/store/hrc7q0p2pah23kfip4gg3q6ab11i7fzv-20150824.tar.gz.drv
  /nix/store/70drzzh51b2lp915df7x3c0yl7ddhl0v-asciidoc-8.6.9.tar.gz.drv
  /nix/store/2sjf2fqd3byl20b15cr5qddizi9803id-asciidoc-8.6.9.drv
  /nix/store/5rmm1b8hgd73jnpjxjlvhql4jfc4l7jn-docbook-xml-4.3.drv
  /nix/store/94nih5fas7rmc7msync5zf687gk4wsdw-docbook2X-0.8.8.tar.gz.drv
  /nix/store/s370997w1sx2bmg01dvcn8kkb6xn7cvh-XML-SAX-0.96.tar.gz.drv
  /nix/store/p75kq6qis360ahkk6y4mi4vc1ndzb1w8-XML-NamespaceSupport-1.11.tar.gz.drv
  /nix/store/w8gh8yrwzb8r3nc1pafdm1i2m1wad65q-perl-XML-NamespaceSupport-1.11.drv
  /nix/store/kbws8yzan89bfaiwqlq8bvaf502vf35j-perl-XML-SAX-0.96.drv
  /nix/store/8r0x5ys7sgksx6kdk38bmc2misrpd11d-OpenSP-1.5.2.tar.gz.drv
  /nix/store/nmg6asya99nsd2x87n2nzzibanyi9f7v-opensp-1.5.2.drv
  /nix/store/42pg55xfkp4qvciqzaghjxmm6imja81i-docbook2X-0.8.8.drv
  /nix/store/cgff4v029lywdy9vv494bzk7zz31q6gz-procps-ng-3.3.11.tar.xz.drv
  /nix/store/8n314kjcv9f9fipq81j3sj9a6n4czlq0-procps-3.3.11.drv
  /nix/store/dkci6in4ahmzvak8p1rbngjm5kl1r7yk-texinfo-5.2.tar.xz.drv
  /nix/store/c3h67b661sq8cyhzhdc36xmqr5dxd3r8-texinfo-5.2.drv
  /nix/store/i50aj5kzgs14s6rsl0190164l0k0vlnh-git-2.7.0.drv
  /nix/store/28hdlq4jfk8cvww8qs29c9q3q8i1fc3v-gnulib-92b60e6.drv
  /nix/store/ib77mk3f1ppbps47vcxar8zk1ki05bfa-gnulib-0.1-357-gffe6467.drv
  /nix/store/19j3cracaqw8lprjagpmmir4x6h823w8-pango-1.38.1.tar.xz.drv
  /nix/store/jc8fp1qqc9f9vsi34xrqjlxs2c826pig-harfbuzz-1.1.2.tar.bz2.drv
  /nix/store/jlykb8jr6sfjnq7zjcsm9qn03x2xlmjd-cmake-3.4.0.tar.gz.drv
  /nix/store/7vqwr3mnxrwdc8cyr7irhyfys9byv84x-libarchive-3.1.2.tar.gz.drv
  /nix/store/a6my05q04yjhnpscqahj3wn40inashix-e2fsprogs-1.42.13.tar.gz.drv
  /nix/store/rbw33pr7hy3x04zrhvhp9x0d1x2pci7w-e2fsprogs-1.42.13.drv
  /nix/store/1dcv8h5na8jhrnbjpk9whwjmc856j7zx-sharutils-4.11.1.tar.bz2.drv
  /nix/store/vl8m5q1fka9nrvxgr83x0awk4d5p6y3p-sharutils-4.11.1.drv
  /nix/store/w3kd98p0ylwr9d74gvyplk48g93qsbkn-libarchive-3.1.2.drv
  /nix/store/0iy5q8pkzfvkdk6a03y1lglw7xvihxrv-cmake-3.4.0.drv
  /nix/store/rxjcpd9r6s1jar7627c4l1fm5h1jmxbl-graphite2-1.2.4.tgz.drv
  /nix/store/ss6944k5vvw5wjj8vyxzpzdqcpdcj2gk-graphite2-1.2.4.drv
  /nix/store/sdvfnmv73gi2cwj3zhaxgn6qfbwpiv78-pixman-0.32.8.tar.bz2.drv
  /nix/store/6s4fq5db91bc0m91rzwqv7a82mz51y0z-pixman-0.32.8.drv
  /nix/store/hdyqpqfqpdxq0k8ylyiwdnpkndz4d38s-cairo-1.14.4.tar.xz.drv
  /nix/store/2y8ia140bilr7cb4s6gswxnmq3vaanpr-dlopen-absolute-paths.diff.drv
  /nix/store/9bzn0izkwpfhl92pmldipdrpqz5jhnga-presentproto-1.0.tar.bz2.drv
  /nix/store/4rj1f6wlri2crvkbp63x23j5bzh88p46-presentproto-1.0.drv
  /nix/store/2qq73g2w1ylg0faap55jrzff2cjh8g3q-dri2proto-2.8.tar.bz2.drv
  /nix/store/4xlj0srfj5npmcdyndhx4kcfk9l6yq60-dri2proto-2.8.drv
  /nix/store/afzwa98an0kbv6j1djx004xdbajf00iz-glproto-1.4.17.drv
  /nix/store/60492mvzzfm0nraa2afy5xxpldvpiylm-libvdpau-1.1.1.tar.bz2.drv
  /nix/store/bxggw26ycwnmg5lmiyhy83ip51a1rmhb-libvdpau-1.1.1.drv
  /nix/store/awlxrwyigghcznnad03p6b7lbxr6nrzp-dri3proto-1.0.tar.bz2.drv
  /nix/store/chrqzdb6nxs85nzmyln3h17pls7kc1sh-dri3proto-1.0.drv
  /nix/store/3r1mnc2yidq73i22y3n40grk2r9v8rza-libXxf86vm-1.1.4.tar.bz2.drv
  /nix/store/g4maca0dvf9p7i1i9hlpii9gi275fz40-xf86vidmodeproto-2.3.1.tar.bz2.drv
  /nix/store/c7isdv0pbsys0pbgzxv13x75xpjlg83z-xf86vidmodeproto-2.3.1.drv
  /nix/store/f4aw9yal6vm6dz86svddrhfi51xh4bwb-libXxf86vm-1.1.4.drv
  /nix/store/gc7116wn07m586kdb0bqwx83smf8zva0-mesa-11.0.8.tar.xz.drv
  /nix/store/kn4qdv9w5y4wqyn21w2pn1r98xw9zy8x-llvm-3.7.1.src.tar.xz.drv
  /nix/store/ms3al3i6aq7iwsk9gf9626qf5f70mljq-compiler-rt-3.7.1.src.tar.xz.drv
  /nix/store/plc8c0xz56pq1v0by2np5l62gilkssxa-llvm-3.7.1.drv
  /nix/store/5y6ar81gzl8qb7xsc9swd2c2swhhpvij-libXvMC-1.0.9.tar.bz2.drv
  /nix/store/l7k3hyy9lqynpkahnp5f0wf1i0yq36zs-videoproto-2.3.2.tar.bz2.drv
  /nix/store/gl7k0zm87w3rshlqdp64z9hgw1bi3fp2-videoproto-2.3.2.drv
  /nix/store/wh90gwfjhfmmvsbwkx8v2wpz7la203q3-libXv-1.0.10.tar.bz2.drv
  /nix/store/pmmlhap7c3fprx1frx9p8wyy7q6910rb-libXv-1.0.10.drv
  /nix/store/q25027ffqirwvdqhxd3qjlh2pg9df51f-libXvMC-1.0.9.drv
  /nix/store/cc1jrgnjgx4wvvpb4813m975nd6giqdk-file-5.25.tar.gz.drv
  /nix/store/qkdygc4ix9q306c9a8iiknqyy9vlzs72-file-5.25.drv
  /nix/store/r5sr3sj76s97jjh2rpbsaygmi5azp64c-wayland-1.9.0.tar.xz.drv
  /nix/store/rwicxvy4fb64k3yr458csqw1hp5majsg-wayland-1.9.0.drv
  /nix/store/98lwwj54zn6ga62p8hs54n5vy4vapgi5-libdrm-2.4.66.tar.bz2.drv
  /nix/store/c7fi69c7qvxdkjfl7vaxn547ap92ndpm-libpciaccess-0.13.4.tar.bz2.drv
  /nix/store/m3kkylwq707bylgiyvbqc1hvisd6pqa5-libpciaccess-0.13.4.drv
  /nix/store/wnm12ya2fg1ymjz8aq8wj3fvgcd584lb-libdrm-2.4.66.drv
  /nix/store/gn3bx3mzi5h3dr32lc2vaz9bcjvjwsij-libxshmfence-1.2.tar.bz2.drv
  /nix/store/yi8p77qg204wpnhslzgxbfhm350hwi1w-libxshmfence-1.2.drv
  /nix/store/q4iqlmy5ryvww7s1smlbg300fv756vyl-damageproto-1.2.1.tar.bz2.drv
  /nix/store/lfsp9jz9b592969476h8ax70i7v9xvg8-damageproto-1.2.1.drv
  /nix/store/zmh0h8is294fid2ibr1xwmbq31bhjdky-libXdamage-1.1.4.tar.bz2.drv
  /nix/store/ykpdiwdz1bbmb68sjwkfvqyrkhy7y8y7-libXdamage-1.1.4.drv
  /nix/store/n2l5bhq755n3w6bi1z58d0810gnhsyqx-mesa-noglu-11.0.8.drv
  /nix/store/8sp0hjhndcyhswm2affldcqgrn6hil2g-xcb-util-0.4.0.tar.bz2.drv
  /nix/store/n8a012g6xyh79pz6rnzq1cb2wdj5kkr5-xcb-util-0.4.0.drv
  /nix/store/z9s9s74z1b1571y4l94n82vadjq4mcbb-cairo-1.14.4.drv
  /nix/store/9agjyvz2mp1f0pc2qbb4ccqabmb9570j-harfbuzz-1.1.2.drv
  /nix/store/qk7j0lcqi3krni673nfpl0yl5dqjhxwk-gobject-introspection-1.46.0.tar.xz.drv
  /nix/store/kaba09qsr9drvzj2hx1cwsc01alc2zw0-gobject-introspection-1.46.0.drv
  /nix/store/n361cgwy73hrnd5dkiaas8lybxv2ik7r-pango-1.38.1.drv
  /nix/store/r36wvysjkp0zznz46d0avnkjl92j3kya-v1.9.9.tar.gz.drv
  /nix/store/pk8hrz1q2mrjzbzq2kczyimacii28i1b-uthash-1.9.9.drv
  /nix/store/s1bbjjn7x1zc0w4qx7gw8i7iqahhgh9b-libungif-4.1.4.tar.gz.drv
  /nix/store/v4v9j7hcqcmkyd2h7x8hkp5fgwwn4r1a-libungif-4.1.4.drv
  /nix/store/0m4cqjpwyv6qh02hymq7jkbfhnfzmxmc-fontforge-20150824.drv
  /nix/store/jpycz3viin6l3w2lz11ivqh3rkxl40q6-IO-String-1.08.tar.gz.drv
  /nix/store/cn7zi0zl77xqxycdfqccywqzixcsi6cs-perl-IO-String-1.08.drv
  /nix/store/d745b9m92c68r8wnfp44f1zscblsdzki-Font-TTF-1.05.tar.gz.drv
  /nix/store/2x2ybqmy9n8fjrz795ijpqbazznkyisr-perl-Font-TTF-1.05.drv
  /nix/store/352y1rk20rfmc88adif4iz07k97xnl7f-UnicodeData.txt.drv
  /nix/store/5i0iam8a90lhwhmlr5rfkrvr776dyh2i-dejavu-fonts-2.35.tar.bz2.drv
  /nix/store/x228vdrm5x4y4ki0141j35rlp3h3i5hv-Blocks.txt.drv
  /nix/store/lm846v82d7pdyzyzg335xmf42chv0cqk-dejavu-fonts-2.35.drv
  /nix/store/2ardvbj2fh1yyx27cm9yas7v4zhlxbri-freefont-ttf-20120503.zip.drv
  /nix/store/m6hiany6c054dywsd9xqckaym0xl82c6-freefont-ttf-20120503.drv
  /nix/store/njxxm230jgl8d7590sfc8mxbz4mr7z7j-liberation-fonts-ttf-2.00.1.tar.gz.drv
  /nix/store/q2wvk3hr4613zyfgpcw5286saqxvgq0v-liberation-fonts-2.00.1.drv
  /nix/store/c4i5lvjnq2vjs0l2lv3ff2n7zfbxwn0c-font-bh-100dpi-1.0.3.tar.bz2.drv
  /nix/store/rg00kkphv6wfxrsbkd68d85pz7qczicq-font-bh-100dpi-1.0.3.drv
  /nix/store/3rfy3rij6avgzb8w1cnlj485n51rzr3h-unifont-8.0.01.pcf.gz.drv
  /nix/store/4l3ir56zhgi824fv2dpwk2qwhm6qpkp6-unifont-8.0.01.ttf.drv
  /nix/store/s8xhqwxhgpij5qvd60q5cvb800a8pvk9-unifont-8.0.01.drv
  /nix/store/yw07z6d0wmpd3w79hcmakqhca871fnmz-font-cursor-misc-1.0.3.tar.bz2.drv
  /nix/store/sglks2yx5wz2i10pr8ghfklc7w7yrjjz-font-cursor-misc-1.0.3.drv
  /nix/store/dxqswfhx0pqc0p37h88af4j9y7icfx48-terminus-font-4.40.tar.gz.drv
  /nix/store/vm6i7gf8kdwphrq9rhlhsmkalj751l9p-terminus-font-4.40.drv
  /nix/store/0fp39rl53jrdrnhlsk53skxbn3szw0wh-etc-00-nixos.conf.drv
  /nix/store/l5bh09799sc1c8zlv92bpq1gg8blk2nh-hdparm-9.48.tar.gz.drv
  /nix/store/75bkviarhapmbpgiq0vqnwa25gxnjys5-hdparm-9.48.drv
  /nix/store/0g7jgcy3rz43w4fwa1lr78p2aq6a46m9-local-cmds.drv
  /nix/store/0hfzn8zczqpxbqjln0a0lgzzy9mry0i3-fuse-2.9.3.tar.gz.drv
  /nix/store/92120mfpqvciks2y1pvn9h8gfsggxw0i-iana-etc-2.30.tar.bz2.drv
  /nix/store/0iw37iciwm83f0393w2v98bvhfax6hsm-iana-etc-2.30.drv
  /nix/store/xlqcxf1qnp2myvxq1k1i7zkcc518ybnp-tzdata2015g.tar.gz.drv
  /nix/store/s79kb7zxkl1bafjkirc7dyfybn2n61b7-tzdata-2015g.drv
  /nix/store/0k2lcikr26ffhviaf6xrb53hgs4gflzx-unit-systemd-user-sessions.service.drv
  /nix/store/0liif1a9wfpgsd2rbd5l6a3vf83pcjxc-pytest-2.7.3.tar.gz.drv
  /nix/store/0pqwla1hy26igvqkqkgr2zws3yacqcck-xf86-video-modesetting-0.9.0.tar.bz2.drv
  /nix/store/9kv6vmz2z5xqrxm7j63ry1m8cx6166lr-linux-4.1.15.tar.xz.drv
  /nix/store/57sp73k12rz481wjdp893p5834snyb52-linux-config-4.1.15.drv
  /nix/store/xkzd7v71qvmi7ymm5gm57yb2jxxsgmr0-net-tools-1.60_p20120127084908.tar.xz.drv
  /nix/store/5cdfdg18a56a0ibsm4ihdwb5sarbz578-net-tools-1.60_p20120127084908.drv
  /nix/store/86s98lz5mxcvhjb9flavyg1lk6da8gxc-bc-1.06.tar.gz.drv
  /nix/store/cisk7c53xdd7gnd505malji9a0zlg760-bc-1.06.drv
  /nix/store/zbfwa6m775yfqyirhvhzcn3ani2dp2kd-installkernel.drv
  /nix/store/hin5dsysicmh22m01nq3pbrs4vyxacxp-linux-4.1.15.drv
  /nix/store/7ip7f5g2nr0zzqd20md5arif5488i6jv-linux-firmware-f7694d34655a7f688033d0582f306b3f287b785d-src.drv
  /nix/store/qb22alabs47iw1naaycn7cbrwricrxib-firmware-linux-nonfree-2015-10-18.drv
  /nix/store/1dsi2gsfrq23sxfgr15fvkjgqf6w2rb0-firmware.drv
  /nix/store/0r3fapvrzm3jl49mz7jr0sbwq5vmrkd7-etc-nixos.conf.drv
  /nix/store/wb4g49phc2jmbqi4d91rx2zbk7kp2b1z-LVM2.2.02.132.tgz.drv
  /nix/store/46hjvzxx2kkmka7n6qrr1nvyg4a9rx7b-lvm2-2.02.132.drv
  /nix/store/imh6px0dyrkxrmrija3yqvk7i3f9q48y-cryptsetup-1.7.0.tar.xz.drv
  /nix/store/bqyzbxkpf9fqcxmyjs0yxsyrgaw2dynz-popt-1.16.tar.gz.drv
  /nix/store/m8rig3qpqdg1bij6rz86kihkqpxyhs1i-popt-1.16.drv
  /nix/store/0v7k9arf9q8bl9yqrhkxjm46ppylb1wm-cryptsetup-1.7.0.drv
  /nix/store/i1s1sj7hgbqmp7izzarzfvah5scblmg8-libxkbcommon-0.5.0.tar.xz.drv
  /nix/store/15im4hr3jivpkain38p41jib99fkj96r-xkeyboard-config-2.16.tar.bz2.drv
  /nix/store/y6xvbn6a91ddrpq07bvj2vxlad3abbla-xkeyboard-config-2.16.drv
  /nix/store/0wg9mghpn3l8mzzgi15nnmas84faz3ay-libxkbcommon-0.5.0.drv
  /nix/store/w3izay6zfz08fphi9pv196bljhbrmf94-setuptools-18.2.tar.gz.drv
  /nix/store/yc6vbzirdv8bmwznswm0zd7hpmhqvb4m-hook.drv
  /nix/store/dvzjqyk22ilwik11ddqp0nv56ds1pibv-python2.7-setuptools-18.2.drv
  /nix/store/rj5j6lgyp6ksaiba43gd77b8b2y8yxy7-coverage-4.0.1.tar.gz.drv
  /nix/store/dqh904w9akyj31h8dfxnxai5x2aidq6i-setuptools-18.2-py2.py3-none-any.whl.drv
  /nix/store/i2hgxv96aiip6zl0yl40545d2ibz4a89-wheel-0.26.0-py2.py3-none-any.whl.drv
  /nix/store/kkigzdx3z5zfiqvcy4dxiappyypfgfzv-pip-7.1.2-py2.py3-none-any.whl.drv
  /nix/store/v0km2i9fqljvfzs6y73651vzq7acnjqw-python-2.7.11-bootstrapped-pip-7.1.2.drv
  /nix/store/8kahslr4p5dgzw1hpwa6xd74w8mzn4fn-six-1.10.0.tar.gz.drv
  /nix/store/6nrivshxry7d625p777wjydxkwgsygzz-python2.7-six-1.10.0.drv
  /nix/store/hchylbx7d42x49mg70ry2h8kfmhmy8wb-traceback2-1.4.0.tar.gz.drv
  /nix/store/65lgjp3wps3ps94263nszynp4j01qid4-pbr-1.8.1.tar.gz.drv
  /nix/store/kckq0i7wxd1b872vjcyg0v5rgg5mdyy1-python2.7-pbr-1.8.1.drv
  /nix/store/s05ik5rwp4d8jmnm4wb4k0nkng4pbg4j-linecache2-1.0.0.tar.gz.drv
  /nix/store/xcnx7b0hd4bzh10n9aadnsl9fyzac15q-python2.7-linecache2-1.0.0.drv
  /nix/store/5f0kazif805bin99vm4090n1ps7wdzzw-python2.7-traceback2-1.4.0.drv
  /nix/store/8zr3wcxyaki05c2dzf7w8gpnw1w34nkh-unittest2-1.1.0.tar.gz.drv
  /nix/store/iqnwdk11hvg13ipsbcysw7c9q949qfb7-argparse-1.4.0.tar.gz.drv
  /nix/store/mvpdfkq60rc0cyfwvkinrframz3izmwj-python2.7-argparse-1.4.0.drv
  /nix/store/9z9h8ny5y6n9q85xkjpmmr4qb4d0cnf4-python2.7-unittest2-1.1.0.drv
  /nix/store/hcdwmbpp5myl3cawwrwqgkp08b65fb0a-funcsigs-0.4.tar.gz.drv
  /nix/store/yds3wq1c5y2fp8gdrr37nv3k8jcfi3gk-python2.7-funcsigs-0.4.drv
  /nix/store/zmn7snj3ckvfavfb1rs2aab2l285f43h-mock-1.3.0.tar.gz.drv
  /nix/store/z0jk5l2hv57913h5nhw7ddnrb9ab1nh7-python2.7-mock-1.3.0.drv
  /nix/store/46wng7kyl5npjyav7459aprpchwzspk3-python2.7-coverage-4.0.1.drv
  /nix/store/x9m4z1fkhwqs69f6mfb7prh430m46h8z-nose-1.3.4.tar.gz.drv
  /nix/store/14cdk2hwkb7c9wq81hpxfs0xrvgbz4xy-python2.7-nose-1.3.4.drv
  /nix/store/z7cqkdjvh8x9rnjl37g4knc5m64bz2nn-pkgconfig-1.1.0.tar.gz.drv
  /nix/store/f8nc3aj7xg24ksjd2h42y1944601mmzr-python2.7-pkgconfig-1.1.0.drv
  /nix/store/h7dz4ymm8a102c9g1x1b6p8863697h2q-dbus-glib-0.104.tar.gz.drv
  /nix/store/ma8xci5jfk6q4lf39xalz8sydhybp57l-dbus-glib-0.104.drv
  /nix/store/xanv17wppx98cyz90z872lr2yz338p8s-dbus-python-1.2.0.tar.gz.drv
  /nix/store/2lfx79npv0v7j60zd3hw5gr66a9i3vgf-dbus-python-1.2.0.drv
  /nix/store/2x73vzny5x8la67dvycn2qpvjsbhlz8i-python-recursive-pth-loader-1.0.drv
  /nix/store/lmc5g69qzf01q2agjdisd59c7baxsxiv-bluez-5.36.tar.xz.drv
  /nix/store/7wd57kmxdimyhxj5d8ffqjzksh0mrjas-pycairo-1.10.0-waf_unpack-1.patch.drv
  /nix/store/abspr3hbf3qd07z6f4141cwk0lbfsda9-pycairo-1.10.0-waf_python_3_4-1.patch.drv
  /nix/store/mhpwkcs6aw67slxl4bnkyzc1wjg5n8c2-py2cairo-1.10.0.tar.bz2.drv
  /nix/store/bcyf6iarr04jkhmw9ykndg78782kd5q8-python2.7-pycairo-1.10.0.drv
  /nix/store/z2ggdnkc4a5qny9kr1qnqq0z3d0bi4i2-pygobject-3.18.2.tar.xz.drv
  /nix/store/r9nlw0j3wz9j2jfqjkifa19aj54qdzff-pygobject-3.18.2.drv
  /nix/store/qizphqb93fk64qhbz6zhgk0d6d09rffb-pygobject-2.28.6.tar.xz.drv
  /nix/store/rn5dvhqi4r6brmsir6pckd53w79jxzk4-pygobject-2.28.6.drv
  /nix/store/i1hcrhalp56srizj88ya9a3wj8p227yj-libical-v1.0.1-src.drv
  /nix/store/y97g8parpxkvmjz9ahxq92x6ix28dz07-libical-1.0.1.drv
  /nix/store/0xz3z53x3s3zwng44sv8my8f3p2skiz9-bluez-5.36.drv
  /nix/store/0ybzfr4nndk6s3nnyzfaj9q3ja2r2hir-subversion-1.9.3.tar.bz2.drv
  /nix/store/2mmzhysmawm39bjaxjxfddisaia3fbjk-kmod_9-3ubuntu1.debian.tar.gz.drv
  /nix/store/0yc7zgyvq0i1w9xwl0kyhrn94x0b0skp-kmod-blacklist-3ubuntu1.drv
  /nix/store/4kyvy91n7f2x1111igv940k1mml5bjkf-numactl-2.0.10.tar.gz.drv
  /nix/store/1051ymibcyvxkzpz76zma6k3bdqb0fvm-numactl-2.0.10.drv
  /nix/store/11hfdlycjldgl59wcfmwcvqjsqykd7w9-etc-logind.conf.drv
  /nix/store/v6l9i3srgnyivgadqmzpazzdlj9hkknn-slang-2.3.0.tar.gz.drv
  /nix/store/120n9n5xpc3i8k5v44w19cshvy0ix7zp-slang-2.3.0.drv
  /nix/store/12pvrfayj26hfa89l4pq915y7iahbwn0-xf86-video-vmware-13.1.0.tar.bz2.drv
  /nix/store/d6h3h2ar9xrcvh1ifvi4mh29wkrxaa9b-newt-0.52.15.tar.gz.drv
  /nix/store/14blqgmdpmwvqsmvhi5rypp007srkza4-newt-0.52.15.drv
  /nix/store/14vy96r4qvnzmnkdshk982xgmi4qqd1n-unit-systemd-backlight-.service.drv
  /nix/store/1513z4cq8jkzfbi6g2r8vf946g9s5a1c-xcb-util-keysyms-0.4.0.tar.bz2.drv
  /nix/store/160yqsqss3370h1pw3m3rpqi2h0vzvbf-wireless_tools.29.tar.gz.drv
  /nix/store/17l40927q2rai4kyvk7kx2lq2v0jbcmh-pth-2.0.7.tar.gz.drv
  /nix/store/js89fncpf19jy14fv9hz5j7z0dk9lnqm-xkbcomp-1.3.1.tar.bz2.drv
  /nix/store/2ymspx42w7sqpk51g075idycblm644mc-libxkbfile-1.0.9.tar.bz2.drv
  /nix/store/ydrqxfp5v3zjmjbd0fad61lzf1b6r4wm-libxkbfile-1.0.9.drv
  /nix/store/1axr7vc93xbjzivvcj2banfy98q3am5a-xkbcomp-1.3.1.drv
  /nix/store/1bm2ww588glv8qdgm909rqjh4m8s8fi6-etc-sleep.conf.drv
  /nix/store/m1qa8n42n0ldzdxl6nqabclp5skxczcf-openssh-6.9p1.tar.gz.drv
  /nix/store/yrr9s9jnvk164h0vqm008pkrbh4b0ikk-libedit-20150325-3.1.tar.gz.drv
  /nix/store/pvivl2c7yhs26dbz0nzsdhlsbc895bh8-libedit-20150325-3.1.drv
  /nix/store/pjsmbk9jf59hps2r36l4rnrs1jdgfk57-openssh-6.9p1.drv
  /nix/store/316zm82g201qbxav2559dzw78d9v1j8f-imake-1.0.7.tar.bz2.drv
  /nix/store/c5bh7m7ynn8qhbqnyb32g3mac17qccdc-xorg-cf-files-1.0.6.tar.bz2.drv
  /nix/store/s2kiw0pggbafn8ic5y6nsn4i5ms844vy-xorg-cf-files-1.0.6.drv
...
Ctrl+C pressed and build bails.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12504
