From: "burke" <burke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mscgen: add darwin to meta.platforms
Date: Fri, 28 Jun 2019 16:30:50 +0000
Message-ID: <63868.c506796507@nixpkgs.nixlore.dev>
In-Reply-To: <63868@nixpkgs.nixlore.dev>
References: <63868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63868#issuecomment-506796507
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not being clear, by "works sort of" I meant that the only problem is that it doesn't work with sandboxing enabled.

Here's the error:
```
make  check-TESTS
make[2]: Entering directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/test'
testinput0.msc
mkstemp() failed: Operation not permitted
FAIL: renderercheck.sh
====================================================
1 of 1 test failed
Please report to Michael.McTernan.2001@cs.bris.ac.uk
====================================================
make[2]: *** [Makefile:201: check-TESTS] Error 1
make[2]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/test'
make[1]: *** [Makefile:323: check-am] Error 2
make[1]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/test'
make: *** [Makefile:312: check-recursive] Error 1
builder for '/nix/store/np0mp6625gg6dky84an46cq3d3k0xqc8-mscgen-0.20.drv' failed with exit code 2
error: build of '/nix/store/np0mp6625gg6dky84an46cq3d3k0xqc8-mscgen-0.20.drv' failed
```
Full output:
> nix-env -iA nixpkgs.mscgen
installing 'mscgen-0.20'
these derivations will be built:
  /nix/store/np0mp6625gg6dky84an46cq3d3k0xqc8-mscgen-0.20.drv
these paths will be fetched (3.60 MiB download, 13.60 MiB unpacked):
  /nix/store/0bxkfwxs43ybc63czmifc1l576jx4c6q-fontconfig-2.12.6
  /nix/store/0w8dawlgwm2as32in5ad4rpkhj8070w7-libtiff-4.0.10
  /nix/store/1pi2iq45mcvmivqy2wrfa1lwmqbdqqq8-libwebp-1.0.2
  /nix/store/2hn8d64ijqxc760y6vk3575s2q6cadpk-stdenv-darwin
  /nix/store/32by1lsncxhknrd67dlrk4fyff1cd2v2-pkg-config-0.29.2
  /nix/store/3892j01xvk41j2sdri8p92vzkbm1yhm4-libjpeg-turbo-2.0.2-bin
  /nix/store/3lk8wavfw78jvbjb3dipscgg1vb2yw1r-diffutils-3.7
  /nix/store/4c8n0rv8zp2dxkln27qyarcgnx5x653q-patch-2.7.6
  /nix/store/4nq69zx8ik76601zj3vrrq83aviml4m9-libjpeg-turbo-2.0.2
  /nix/store/50mkaiijznnf3rf57mx2ixf93flyp6sj-libpng-apng-1.6.37-dev
  /nix/store/5ahi1p3vi3hkpxzjvhpk9057nygcwa8z-libjpeg-turbo-2.0.2-dev
  /nix/store/6pzdghnsr4qvjkwcv3nmi6g41d3kbcz9-gnumake-4.2.1
  /nix/store/8iqkn0kj0m5mcfnjqssv4w0xiwqaxxxp-mscgen-src-0.20.tar.gz
  /nix/store/fj4mxbivmqc9g1anywsm5qbycmh7h97m-dejavu-fonts-minimal-2.37
  /nix/store/hc999m2jkxwlgjyxm31jsshzqalz9vzk-freetype-2.10.0-dev
  /nix/store/hplkkg5zzv4x16ld5cq9yvnwlnwjcvim-freetype-2.10.0
  /nix/store/k55iqwx6fyi6v0srvdhmxr8195bcvzhx-ed-1.15
  /nix/store/k6rfan4d5pjiirpkcmbcammrm4d0gii2-gd-2.2.5-dev
  /nix/store/lifmxhrnvn5l1ckmi4wkj14h3a5fq6k0-gd-2.2.5-bin
  /nix/store/lldiwram2sav0rnqqipc71h6144dh88b-libpng-apng-1.6.37
  /nix/store/lq3fws3aqq5vm6fqr12w44a538b53p41-gnum4-1.4.18
  /nix/store/nkik1vpxf3mgxrbamwv8fp9xsmhhk3x7-giflib-5.1.4
  /nix/store/qwvg86iwhhfzwpc0g1f2c5vsjzhplcmq-fontconfig-2.12.6-lib
  /nix/store/r32xhnzff7rfna6w3hyjsp3w0m732zic-flex-2.6.4
  /nix/store/ri8q753z3idlwyzabbbjsk3nba4bbas2-adv_cmds-osx-10.5.8-locale
  /nix/store/rsmpdv9qsvbl6vjbvaya1dhxcqk0wdh3-bison-3.3.2
  /nix/store/vlb38bqajr7p050ghvvmg2a9n350kw5f-bzip2-1.0.6.0.1-dev
  /nix/store/z56lsph39idspmwdmcffb31j4h76dcvd-gd-2.2.5
copying path '/nix/store/8iqkn0kj0m5mcfnjqssv4w0xiwqaxxxp-mscgen-src-0.20.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/ri8q753z3idlwyzabbbjsk3nba4bbas2-adv_cmds-osx-10.5.8-locale' from 'https://cache.nixos.org'...
copying path '/nix/store/fj4mxbivmqc9g1anywsm5qbycmh7h97m-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/vlb38bqajr7p050ghvvmg2a9n350kw5f-bzip2-1.0.6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3lk8wavfw78jvbjb3dipscgg1vb2yw1r-diffutils-3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/nkik1vpxf3mgxrbamwv8fp9xsmhhk3x7-giflib-5.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/lq3fws3aqq5vm6fqr12w44a538b53p41-gnum4-1.4.18' from 'https://cache.nixos.org'...
copying path '/nix/store/6pzdghnsr4qvjkwcv3nmi6g41d3kbcz9-gnumake-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4nq69zx8ik76601zj3vrrq83aviml4m9-libjpeg-turbo-2.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/lldiwram2sav0rnqqipc71h6144dh88b-libpng-apng-1.6.37' from 'https://cache.nixos.org'...
copying path '/nix/store/32by1lsncxhknrd67dlrk4fyff1cd2v2-pkg-config-0.29.2' from 'https://cache.nixos.org'...
copying path '/nix/store/k55iqwx6fyi6v0srvdhmxr8195bcvzhx-ed-1.15' from 'https://cache.nixos.org'...
copying path '/nix/store/4c8n0rv8zp2dxkln27qyarcgnx5x653q-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/hplkkg5zzv4x16ld5cq9yvnwlnwjcvim-freetype-2.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/50mkaiijznnf3rf57mx2ixf93flyp6sj-libpng-apng-1.6.37-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3892j01xvk41j2sdri8p92vzkbm1yhm4-libjpeg-turbo-2.0.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/0w8dawlgwm2as32in5ad4rpkhj8070w7-libtiff-4.0.10' from 'https://cache.nixos.org'...
copying path '/nix/store/rsmpdv9qsvbl6vjbvaya1dhxcqk0wdh3-bison-3.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/r32xhnzff7rfna6w3hyjsp3w0m732zic-flex-2.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/0bxkfwxs43ybc63czmifc1l576jx4c6q-fontconfig-2.12.6' from 'https://cache.nixos.org'...
copying path '/nix/store/5ahi1p3vi3hkpxzjvhpk9057nygcwa8z-libjpeg-turbo-2.0.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1pi2iq45mcvmivqy2wrfa1lwmqbdqqq8-libwebp-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/hc999m2jkxwlgjyxm31jsshzqalz9vzk-freetype-2.10.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qwvg86iwhhfzwpc0g1f2c5vsjzhplcmq-fontconfig-2.12.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/z56lsph39idspmwdmcffb31j4h76dcvd-gd-2.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/lifmxhrnvn5l1ckmi4wkj14h3a5fq6k0-gd-2.2.5-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/k6rfan4d5pjiirpkcmbcammrm4d0gii2-gd-2.2.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2hn8d64ijqxc760y6vk3575s2q6cadpk-stdenv-darwin' from 'https://cache.nixos.org'...
building '/nix/store/np0mp6625gg6dky84an46cq3d3k0xqc8-mscgen-0.20.drv'...
unpacking sources
unpacking source archive /nix/store/8iqkn0kj0m5mcfnjqssv4w0xiwqaxxxp-mscgen-src-0.20.tar.gz
source root is mscgen-0.20
setting SOURCE_DATE_EPOCH to timestamp 1299322637 of file mscgen-0.20/src/lexer.c
patching sources
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/0y62c9hl4g5ib129khimwwx3gx8dz66k-mscgen-0.20
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking how to run the C preprocessor... clang -E
checking for grep that handles long lines and -e... /nix/store/xzi289yxzqy544swagz5r88rvcyc2jbm-gnugrep-3.3/bin/grep
checking for egrep... /nix/store/xzi289yxzqy544swagz5r88rvcyc2jbm-gnugrep-3.3/bin/grep -E
checking for ANSI C header files... no
checking for a BSD-compatible install... /nix/store/gsp4453jbh246p01brblammnf0gqqiqw-coreutils-8.31/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/gsp4453jbh246p01brblammnf0gqqiqw-coreutils-8.31/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking for style of include used by make... GNU
checking dependency style of clang... none
checking for gcc... (cached) clang
checking whether we are using the GNU C compiler... (cached) yes
checking whether clang accepts -g... (cached) yes
checking for clang option to accept ISO C89... (cached) none needed
checking whether clang and cc understand -c and -o together... yes
checking for a sed that does not truncate output... /nix/store/mz2bdiyqs0cvic5zmspyhfmicawmsx7b-gnused-4.7/bin/sed
checking for flex... flex
checking lex output file root... lex.yy
checking lex library... none needed
checking whether yytext is a pointer... no
checking for bison... bison -y
checking for pkg-config... no
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for unistd.h... (cached) yes
checking limits.h usability... yes
checking limits.h presence... yes
checking for limits.h... yes
checking for gdlib-config... /nix/store/k6rfan4d5pjiirpkcmbcammrm4d0gii2-gd-2.2.5-dev/bin/gdlib-config
gdlib-config: warning: this script is deprecated; please use the pkg-config file instead.
gdlib-config: warning: this script is deprecated; please use the pkg-config file instead.
gdlib-config: warning: this script is deprecated; please use the pkg-config file instead.
checking gd.h usability... yes
checking gd.h presence... yes
checking for gd.h... yes
checking if gdImageColorAllocate() can be linked... no
configure: creating ./config.status
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating man/Makefile
config.status: creating test/Makefile
config.status: creating examples/Makefile
config.status: creating config.h
config.status: executing depfiles commands
building
build flags: SHELL=/nix/store/ffa386lrakvknx26hvw2hy26y3rryc65-bash-4.4-p23/bin/bash
make  all-recursive
make[1]: Entering directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20'
Making all in src
make[2]: Entering directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/src'
make  all-am
make[3]: Entering directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/src'
clang -DHAVE_CONFIG_H -I. -I..   -I/nix/store/k6rfan4d5pjiirpkcmbcammrm4d0gii2-gd-2.2.5-dev/include  -g -O2 -c -o mscgen-adraw.o `test -f 'adraw.c' || echo './'`adraw.c
clang -DHAVE_CONFIG_H -I. -I..   -I/nix/store/k6rfan4d5pjiirpkcmbcammrm4d0gii2-gd-2.2.5-dev/include  -g -O2 -c -o mscgen-cmdparse.o `test -f 'cmdparse.c' || echo './'`cmdparse.c
clang -DHAVE_CONFIG_H -I. -I..   -I/nix/store/k6rfan4d5pjiirpkcmbcammrm4d0gii2-gd-2.2.5-dev/include  -g -O2 -c -o mscgen-main.o `test -f 'main.c' || echo './'`main.c
main.c:1705:29: warning: logical not is only applied to the left hand side of this comparison [-Wlogical-not-parentheses]
    if(gInputFilePresent && !strcmp(gInputFile, "-") == 0)
                            ^                        ~~
main.c:1705:29: note: add parentheses after the '!' to evaluate the comparison first
    if(gInputFilePresent && !strcmp(gInputFile, "-") == 0)
                            ^
                             (                           )
main.c:1705:29: note: add parentheses around left hand side expression to silence this warning
    if(gInputFilePresent && !strcmp(gInputFile, "-") == 0)
                            ^
                            (                       )
1 warning generated.
clang -DHAVE_CONFIG_H -I. -I..   -I/nix/store/k6rfan4d5pjiirpkcmbcammrm4d0gii2-gd-2.2.5-dev/include  -g -O2 -c -o mscgen-svg_out.o `test -f 'svg_out.c' || echo './'`svg_out.c
clang -DHAVE_CONFIG_H -I. -I..   -I/nix/store/k6rfan4d5pjiirpkcmbcammrm4d0gii2-gd-2.2.5-dev/include  -g -O2 -c -o mscgen-language.o `test -f 'language.c' || echo './'`language.c
clang -DHAVE_CONFIG_H -I. -I..   -I/nix/store/k6rfan4d5pjiirpkcmbcammrm4d0gii2-gd-2.2.5-dev/include  -g -O2 -c -o mscgen-msc.o `test -f 'msc.c' || echo './'`msc.c
clang -DHAVE_CONFIG_H -I. -I..   -I/nix/store/k6rfan4d5pjiirpkcmbcammrm4d0gii2-gd-2.2.5-dev/include  -g -O2 -c -o mscgen-ps_out.o `test -f 'ps_out.c' || echo './'`ps_out.c
clang -DHAVE_CONFIG_H -I. -I..   -I/nix/store/k6rfan4d5pjiirpkcmbcammrm4d0gii2-gd-2.2.5-dev/include  -g -O2 -c -o mscgen-utf8.o `test -f 'utf8.c' || echo './'`utf8.c
clang -DHAVE_CONFIG_H -I. -I..   -I/nix/store/k6rfan4d5pjiirpkcmbcammrm4d0gii2-gd-2.2.5-dev/include  -g -O2 -c -o mscgen-gd_out.o `test -f 'gd_out.c' || echo './'`gd_out.c
gd_out.c:258:23: warning: taking the absolute value of unsigned type 'unsigned int' has no effect [-Wabsolute-value]
        if(x1 > x2 && abs(x1 - x2) > abs(y1 - y2))
                      ^
gd_out.c:258:23: note: remove the call to 'abs' since unsigned values cannot be negative
        if(x1 > x2 && abs(x1 - x2) > abs(y1 - y2))
                      ^~~
gd_out.c:258:38: warning: taking the absolute value of unsigned type 'unsigned int' has no effect [-Wabsolute-value]
        if(x1 > x2 && abs(x1 - x2) > abs(y1 - y2))
                                     ^
gd_out.c:258:38: note: remove the call to 'abs' since unsigned values cannot be negative
        if(x1 > x2 && abs(x1 - x2) > abs(y1 - y2))
                                     ^~~
2 warnings generated.
clang -DHAVE_CONFIG_H -I. -I..   -I/nix/store/k6rfan4d5pjiirpkcmbcammrm4d0gii2-gd-2.2.5-dev/include  -g -O2 -c -o mscgen-safe.o `test -f 'safe.c' || echo './'`safe.c
clang -DHAVE_CONFIG_H -I. -I..   -I/nix/store/k6rfan4d5pjiirpkcmbcammrm4d0gii2-gd-2.2.5-dev/include  -g -O2 -c -o mscgen-lexer.o `test -f 'lexer.c' || echo './'`lexer.c
clang -DHAVE_CONFIG_H -I. -I..   -I/nix/store/k6rfan4d5pjiirpkcmbcammrm4d0gii2-gd-2.2.5-dev/include  -g -O2 -c -o mscgen-null_out.o `test -f 'null_out.c' || echo './'`null_out.c
clang -DHAVE_CONFIG_H -I. -I..   -I/nix/store/k6rfan4d5pjiirpkcmbcammrm4d0gii2-gd-2.2.5-dev/include  -g -O2 -c -o mscgen-usage.o `test -f 'usage.c' || echo './'`usage.c
usage.c:62:77: warning: unknown escape sequence '\-' [-Wunknown-escape-sequence]
"              defaults to <infile>.<type>.  This may also be specified as '\-'\n"
                                                                            ^~
1 warning generated.
clang  -g -O2   -o mscgen mscgen-adraw.o mscgen-cmdparse.o mscgen-main.o mscgen-svg_out.o mscgen-language.o mscgen-msc.o mscgen-ps_out.o mscgen-utf8.o mscgen-gd_out.o mscgen-safe.o mscgen-lexer.o mscgen-null_out.o mscgen-usage.o -lm -lgd -L/nix/store/sywyqwaq6p0mbnjrmdmspqcp4ccd0whz-zlib-1.2.11/lib -lz -L/nix/store/sywyqwaq6p0mbnjrmdmspqcp4ccd0whz-zlib-1.2.11/lib -L/nix/store/lldiwram2sav0rnqqipc71h6144dh88b-libpng-apng-1.6.37/lib -lpng16 -lz -L/nix/store/hplkkg5zzv4x16ld5cq9yvnwlnwjcvim-freetype-2.10.0/lib -lfreetype -L/nix/store/qwvg86iwhhfzwpc0g1f2c5vsjzhplcmq-fontconfig-2.12.6-lib/lib -L/nix/store/hplkkg5zzv4x16ld5cq9yvnwlnwjcvim-freetype-2.10.0/lib -lfontconfig -lfreetype -ljpeg -lwebp -lgd -lm
make[3]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/src'
make[2]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/src'
Making all in man
make[2]: Entering directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/man'
make  all-am
make[3]: Entering directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/man'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/man'
make[2]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/man'
Making all in test
make[2]: Entering directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/test'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/test'
Making all in examples
make[2]: Entering directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/examples'
echo "#!/nix/store/0y62c9hl4g5ib129khimwwx3gx8dz66k-mscgen-0.20/bin/mscgen -Tpng" | cat - msg_types.mscin > msg_types.msc
chmod a+x msg_types.msc
echo "#!/nix/store/0y62c9hl4g5ib129khimwwx3gx8dz66k-mscgen-0.20/bin/mscgen -Tpng" | cat - boxes_example.mscin > boxes_example.msc
chmod a+x boxes_example.msc
echo "#!/nix/store/0y62c9hl4g5ib129khimwwx3gx8dz66k-mscgen-0.20/bin/mscgen -Tpng" | cat - colour_sample.mscin > colour_sample.msc
chmod a+x colour_sample.msc
echo "#!/nix/store/0y62c9hl4g5ib129khimwwx3gx8dz66k-mscgen-0.20/bin/mscgen -Tpng" | cat - simple_prog_desc.mscin > simple_prog_desc.msc
chmod a+x simple_prog_desc.msc
echo "#!/nix/store/0y62c9hl4g5ib129khimwwx3gx8dz66k-mscgen-0.20/bin/mscgen -Tpng" | cat - client_server.mscin > client_server.msc
chmod a+x client_server.msc
make  all-am
make[3]: Entering directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/examples'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/examples'
make[2]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/examples'
make[2]: Entering directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20'
make[2]: Nothing to be done for 'all-am'.
make[2]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20'
make[1]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20'
running tests
check flags: SHELL=/nix/store/ffa386lrakvknx26hvw2hy26y3rryc65-bash-4.4-p23/bin/bash VERBOSE=y check
Making check in src
make[1]: Entering directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/src'
make  check-am
make[2]: Entering directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/src'
make[2]: Nothing to be done for 'check-am'.
make[2]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/src'
make[1]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/src'
Making check in man
make[1]: Entering directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/man'
make  check-am
make[2]: Entering directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/man'
make[2]: Nothing to be done for 'check-am'.
make[2]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/man'
make[1]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/man'
Making check in test
make[1]: Entering directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/test'
make  check-TESTS
make[2]: Entering directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/test'
testinput0.msc
mkstemp() failed: Operation not permitted
FAIL: renderercheck.sh
====================================================
1 of 1 test failed
Please report to Michael.McTernan.2001@cs.bris.ac.uk
====================================================
make[2]: *** [Makefile:201: check-TESTS] Error 1
make[2]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/test'
make[1]: *** [Makefile:323: check-am] Error 2
make[1]: Leaving directory '/private/var/folders/gv/jr0b7mbj6ksdm__8wy5s08j80000gn/T/nix-build-mscgen-0.20.drv-0/mscgen-0.20/test'
make: *** [Makefile:312: check-recursive] Error 1
builder for '/nix/store/np0mp6625gg6dky84an46cq3d3k0xqc8-mscgen-0.20.drv' failed with exit code 2
error: build of '/nix/store/np0mp6625gg6dky84an46cq3d3k0xqc8-mscgen-0.20.drv' failed
