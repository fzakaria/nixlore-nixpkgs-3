From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update aliceml to use git version of Alice ML
Date: Mon, 17 Nov 2014 21:01:33 +0000
Message-ID: <5013.c63374992@nixpkgs.nixlore.dev>
In-Reply-To: <5013@nixpkgs.nixlore.dev>
References: <5013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5013#issuecomment-63374992
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem (x86-64, Linux, chroot builds enable):

```
building setup-alice-bootstrap
(cp /tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/alice/build/Makefile.bootstrap /tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/alice/sources/vm-seam) && \
PATH="/nix/store/nq0wf5am567rv83nwkrcwq3kcqsl429j-aliceml-1.4-493cd356/bin:/tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/WinGtk2/bin:/tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/WinGtk2/li
b:/tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/WinGtk2/bin:/tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/WinGtk2/lib:/nix/store/q547sj1apn6m7cqg6qlhlfw6v5viwwzi-gcc-wrapper-4.8.3/bin:/nix/
store/gpaawfk6qvb1wdj4vrwvdgp4yqfcqqgf-glibc-2.19/bin:/nix/store/mm7b8h7z30jn5cn4z3038ir74j0p121x-libtool-2.4.2/bin:/nix/store/sxnnp0w04wnikb72khqi9hqy123d1ag8-gnumake-3.82/bin:/nix/store/jrpi2a3jcpkyl4x
mx0mfps77vq67kr06-autoconf-2.69/bin:/nix/store/9jlfzb1l8m7a6afjwka06nrq5gfbh5mv-automake-1.12.6/bin:/nix/store/a4zrf1ynv76yfjml9f783zza5pvaa5w6-file-5.17/bin:/nix/store/vqzljm4wyxkrsgaxwkns0cnj4p6i80l0-w
hich-2.20/bin:/nix/store/b76d0jjah77sjd49s2qb565f5w8d151n-zsh-5.0.7/bin:/nix/store/kxvysqz9ky9d2raksycgvql5zil57awf-gnum4-1.4.17/bin:/nix/store/16kslhx4y9apfmlnzmzr1b9nl019aa4b-gtk+-2.24.25/bin:/nix/store/2vfjv98il57s88qaqasjkh1jygbzi4xm-glib-2.42.1/bin:/nix/store/b0i32dmssdbsd8375k8ik32mcr41c1az-pcre-8.36/bin:/nix/store/l8dsfk7kfzvjinh99g1p02mzcsdnskhp-cairo-1.14.0/bin:/nix/store/9qnsk7kvb1vp940h1fvmnwz3l26glpf4-freetype-2.5.3/bin:/nix/store/97k122z30s7l07fgdf7wsacps0v8x56m-bzip2-1.0.6/bin:/nix/store/h1bflr92rl0lqvzjmc8a2gjbxgpkb6yc-libpng-1.6.14/bin:/nix/store/9ggvq9w9cbh5h5xkwlqdvnspk24svsmk-fontconfig-2.11.1/bin:/nix/store/szlc81y010jh2m1a3jq3bwqqxfdxgs1x-expat-2.1.0/bin:/nix/store/lmn7ymi7ibhsjmgnxqwf64dn7raz04mq-pango-1.36.8/bin:/nix/store/v7xq6qf72h7p0zhi3vnz7diygf2klbj0-harfbuzz-0.9.35/bin:/nix/store/q9xgp9pdrqlv65rxvcrdmz7z8gqpr09z-graphite2-1.2.4/bin:/nix/store/nsrlnl73ybbf86ynrpsra22csxza6h07-gdk-pixbuf-2.30.8/bin:/nix/store/96g4hq6r9x6hc9c6wsrh67s40nb4hr0y-libtiff-4.0.3/bin:/nix/store/dz1jwxv9wn4lqb1xqzr4h7lp2ifqzn2n-libjpeg-turbo-1.3.1/bin:/nix/store/vigzqg4a1zb2pygw690s23ixs4s2y68n-xz-5.0.7/bin:/nix/store/kqjr5ivjixdba0b0salyiqbmchjd89dx-jasper-1.900.1/bin:/nix/store/6b90782kpabxn9a3fm07a5b3kvh2scwb-gobject-introspection-1.40.0/bin:/nix/store/1j9iz7k8v8y3wcz74x235g1qa44fhvgi-cups-1.5.4/bin:/nix/store/qny2f69k01z7fjr5mkcg6w99i9xqbwk8-openssl-1.0.1j/bin:/nix/store/wpn47c3cpicd2xnsp3q0lss90adzn44c-libart_lgpl-2.3.21/bin:/nix/store/ydj7dinwms1zx1mmfkacdnvqmy3wl3xz-sqlite-3.8.7/bin:/nix/store/pqwm2nray0qghsmf603aljwpazhm333y-libxml2-2.9.2/bin:/nix/store/5kjxj474bj02hg3w6vq6ps9yg7y5g8rk-pkg-config-0.28/bin:/nix/store/pxmj3a5lm13v9zqdclr18874r28iq606-perl-5.16.3/bin:/nix/store/0064p5ra2z9ijzd6xy9rdfx42y6ablcw-smlnj-110.76/bin:/nix/store/mizsp5r76x7wz0fsdhz2ypaylq2dxn5l-patchelf-0.8/bin:/nix/store/rwpgpxmcis1k3jg81h8a801sh8jwl7gr-paxctl-0.9/bin:/nix/store/581vm17nkn6g1hcq8gdvnmhkvn4msbsy-coreutils-8.23/bin:/nix/store/d8aqzdhq5kr2n8bm8v07kf5y0m4pl9sj-findutils-4.4.2/bin:/nix/store/a2miwmclfjpzypi04j6rysia6cw8c8l0-diffutils-3.3/bin:/nix/store/kd8ab7h91rb7gwmmk4fml8778l8izd04-gnused-4.2.2/bin:/nix/store/a6jx7dzh299ap2rh3di57gh48jiy18zg-gnugrep-2.20/bin:/nix/store/kr5gz0ml65gi5nsa9ryygfylmcvchkwz-gawk-4.1.0/bin:/nix/store/x89x32jhkz9adp72w9cv61j8ic4xvbwx-gnutar-1.27.1/bin:/nix/store/3hcf62i865hjrwgy6yz6ff7mci8kxr5d-gzip-1.6/bin:/nix/store/97k122z30s7l07fgdf7wsacps0v8x56m-bzip2-1.0.6/bin:/nix/store/sxnnp0w04wnikb72khqi9hqy123d1ag8-gnumake-3.82/bin:/nix/store/kly624h55gf91frdhn8fjzi6xricgkzk-bash-4.2-p53/bin:/nix/store/y9xvl8d0i0clcvrbyg0fdc9pnmm23hr3-patch-2.7.1/bin:/nix/store/vigzqg4a1zb2pygw690s23ixs4s2y68n-xz-5.0.7/bin:/nix/store/crllq9d1maxyac2qiyvknyisnimhisa0-gcc-4.8.3/bin:/nix/store/vi0wcqxwxqrrnmpm0mxbq84rgw7s16xw-binutils-2.23.1/bin:/nix/store/gpaawfk6qvb1wdj4vrwvdgp4yqfcqqgf-glibc-2.19/bin:/nix/store/581vm17nkn6g1hcq8gdvnmhkvn4msbsy-coreutils-8.23/bin:/tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/seam-support/install/bin" && \
(cd /tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/alice/sources && \
 make PREFIX="/nix/store/nq0wf5am567rv83nwkrcwq3kcqsl429j-aliceml-1.4-493cd356" \
      TARGET=seam \
      bootstrap-smlnj)
make[2]: bootstrap/platform.sh: Command not found
make[2]: Entering directory `/tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/alice/sources'
make[2]: bootstrap/platform.sh: Command not found
which: no time in (/nix/store/nq0wf5am567rv83nwkrcwq3kcqsl429j-aliceml-1.4-493cd356/bin:/tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/WinGtk2/bin:/tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/WinGtk2/lib:/tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/WinGtk2/bin:/tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/WinGtk2/lib:/nix/store/q547sj1apn6m7cqg6qlhlfw6v5viwwzi-gcc-wrapper-4.8.3/bin:/nix/store/gpaawfk6qvb1wdj4vrwvdgp4yqfcqqgf-glibc-2.19/bin:/nix/store/mm7b8h7z30jn5cn4z3038ir74j0p121x-libtool-2.4.2/bin:/nix/store/sxnnp0w04wnikb72khqi9hqy123d1ag8-gnumake-3.82/bin:/nix/store/jrpi2a3jcpkyl4xmx0mfps77vq67kr06-autoconf-2.69/bin:/nix/store/9jlfzb1l8m7a6afjwka06nrq5gfbh5mv-automake-1.12.6/bin:/nix/store/a4zrf1ynv76yfjml9f783zza5pvaa5w6-file-5.17/bin:/nix/store/vqzljm4wyxkrsgaxwkns0cnj4p6i80l0-which-2.20/bin:/nix/store/b76d0jjah77sjd49s2qb565f5w8d151n-zsh-5.0.7/bin:/nix/store/kxvysqz9ky9d2raksycgvql5zil57awf-gnum4-1.4.17/bin:/nix/store/16kslhx4y9apfmlnzmzr1b9nl019aa4b-gtk+-2.24.25/bin:/nix/store/2vfjv98il57s88qaqasjkh1jygbzi4xm-glib-2.42.1/bin:/nix/store/b0i32dmssdbsd8375k8ik32mcr41c1az-pcre-8.36/bin:/nix/store/l8dsfk7kfzvjinh99g1p02mzcsdnskhp-cairo-1.14.0/bin:/nix/store/9qnsk7kvb1vp940h1fvmnwz3l26glpf4-freetype-2.5.3/bin:/nix/store/97k122z30s7l07fgdf7wsacps0v8x56m-bzip2-1.0.6/bin:/nix/store/h1bflr92rl0lqvzjmc8a2gjbxgpkb6yc-libpng-1.6.14/bin:/nix/store/9ggvq9w9cbh5h5xkwlqdvnspk24svsmk-fontconfig-2.11.1/bin:/nix/store/szlc81y010jh2m1a3jq3bwqqxfdxgs1x-expat-2.1.0/bin:/nix/store/lmn7ymi7ibhsjmgnxqwf64dn7raz04mq-pango-1.36.8/bin:/nix/store/v7xq6qf72h7p0zhi3vnz7diygf2klbj0-harfbuzz-0.9.35/bin:/nix/store/q9xgp9pdrqlv65rxvcrdmz7z8gqpr09z-graphite2-1.2.4/bin:/nix/store/nsrlnl73ybbf86ynrpsra22csxza6h07-gdk-pixbuf-2.30.8/bin:/nix/store/96g4hq6r9x6hc9c6wsrh67s40nb4hr0y-libtiff-4.0.3/bin:/nix/store/dz1jwxv9wn4lqb1xqzr4h7lp2ifqzn2n-libjpeg-turbo-1.3.1/bin:/nix/store/vigzqg4a1zb2pygw690s23ixs4s2y68n-xz-5.0.7/bin:/nix/store/kqjr5ivjixdba0b0salyiqbmchjd89dx-jasper-1.900.1/bin:/nix/store/6b90782kpabxn9a3fm07a5b3kvh2scwb-gobject-introspection-1.40.0/bin:/nix/store/1j9iz7k8v8y3wcz74x235g1qa44fhvgi-cups-1.5.4/bin:/nix/store/qny2f69k01z7fjr5mkcg6w99i9xqbwk8-openssl-1.0.1j/bin:/nix/store/wpn47c3cpicd2xnsp3q0lss90adzn44c-libart_lgpl-2.3.21/bin:/nix/store/ydj7dinwms1zx1mmfkacdnvqmy3wl3xz-sqlite-3.8.7/bin:/nix/store/pqwm2nray0qghsmf603aljwpazhm333y-libxml2-2.9.2/bin:/nix/store/5kjxj474bj02hg3w6vq6ps9yg7y5g8rk-pkg-config-0.28/bin:/nix/store/pxmj3a5lm13v9zqdclr18874r28iq606-perl-5.16.3/bin:/nix/store/0064p5ra2z9ijzd6xy9rdfx42y6ablcw-smlnj-110.76/bin:/nix/store/mizsp5r76x7wz0fsdhz2ypaylq2dxn5l-patchelf-0.8/bin:/nix/store/rwpgpxmcis1k3jg81h8a801sh8jwl7gr-paxctl-0.9/bin:/nix/store/581vm17nkn6g1hcq8gdvnmhkvn4msbsy-coreutils-8.23/bin:/nix/store/d8aqzdhq5kr2n8bm8v07kf5y0m4pl9sj-findutils-4.4.2/bin:/nix/store/a2miwmclfjpzypi04j6rysia6cw8c8l0-diffutils-3.3/bin:/nix/store/kd8ab7h91rb7gwmmk4fml8778l8izd04-gnused-4.2.2/bin:/nix/store/a6jx7dzh299ap2rh3di57gh48jiy18zg-gnugrep-2.20/bin:/nix/store/kr5gz0ml65gi5nsa9ryygfylmcvchkwz-gawk-4.1.0/bin:/nix/store/x89x32jhkz9adp72w9cv61j8ic4xvbwx-gnutar-1.27.1/bin:/nix/store/3hcf62i865hjrwgy6yz6ff7mci8kxr5d-gzip-1.6/bin:/nix/store/97k122z30s7l07fgdf7wsacps0v8x56m-bzip2-1.0.6/bin:/nix/store/sxnnp0w04wnikb72khqi9hqy123d1ag8-gnumake-3.82/bin:/nix/store/kly624h55gf91frdhn8fjzi6xricgkzk-bash-4.2-p53/bin:/nix/store/y9xvl8d0i0clcvrbyg0fdc9pnmm23hr3-patch-2.7.1/bin:/nix/store/vigzqg4a1zb2pygw690s23ixs4s2y68n-xz-5.0.7/bin:/nix/store/crllq9d1maxyac2qiyvknyisnimhisa0-gcc-4.8.3/bin:/nix/store/vi0wcqxwxqrrnmpm0mxbq84rgw7s16xw-binutils-2.23.1/bin:/nix/store/gpaawfk6qvb1wdj4vrwvdgp4yqfcqqgf-glibc-2.19/bin:/nix/store/581vm17nkn6g1hcq8gdvnmhkvn4msbsy-coreutils-8.23/bin:/tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/seam-support/install/bin)
/bin/sh: -o: command not found
building bootstrap-smlnj
make[2]: bootstrap/platform.sh: Command not found
make[2]: bootstrap/platform.sh: Command not found
rm -f bootstrap/alicec-*. #bootstrap/alicedep.
(cd bootstrap && make seam) || exit 1
make[3]: ./platform.sh: Command not found
make[3]: Entering directory `/tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/alice/sources/bootstrap'
Makefile:20: *** Unknown platform.  Stop.
make[3]: Leaving directory `/tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/alice/sources/bootstrap'
make[2]: *** [bootstrap-smlnj] Error 1
make[2]: Leaving directory `/tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/alice/sources'
make[1]: *** [setup-alice-bootstrap] Error 2
make[1]: Leaving directory `/tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/make'
make: *** [all] Error 2
make: Leaving directory `/tmp/nix-build-aliceml-1.4-493cd356.drv-0/git-export/make'
builder for `/nix/store/gg5lah62mx2mwplb8q5rxnxzx0hxg569-aliceml-1.4-493cd356.drv' failed with exit code 2
error: build of `/nix/store/gg5lah62mx2mwplb8q5rxnxzx0hxg569-aliceml-1.4-493cd356.drv' failed
```
