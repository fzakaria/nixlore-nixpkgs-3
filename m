From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pass platform specific find flags for executables (needed by darwin)
Date: Tue, 15 Sep 2015 16:42:05 +0000
Message-ID: <9667.c140458046@nixpkgs.nixlore.dev>
In-Reply-To: <9667@nixpkgs.nixlore.dev>
References: <9667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9667#issuecomment-140458046
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the problem that I'm having is that I can't start a `nix-shell` on certain versions of darwin. The build fails while attempting to build perl (or zlib), due to an invalid argument to `find`. Version 10.10.5 is broken, while for some reason version 10.10.2 seems to work -- although I don't know if it's the version that's the issue, or if there's some kind of state otherwise that's screwing things up on certain machines. [**EDIT**: it's definitely state. I've also gotten it to break on 10.10.2]. In any case, what's clear is that these packages are calling into BSD find and not GNU find....

Once again, apologies if I'm just putting forth completely redundant complaints. It just seems like all that should be necessary is to give these packages a `buildInput` of findutils (in such a way that there is no circular dependency).

```
vagrant-osx:~ vagrant$ nix-shell my_project 
these derivations will be built:
  /nix/store/c7as6qpcysyl0s6820nzcjc0y9n9h3m9-zlib-1.2.8.drv
  /nix/store/v16mzzb4dajbj3d13f5fl9sdy1b3ds4i-perl-5.20.2.drv
  /nix/store/qrajznbph77yw7ishi9nvkwd7p95qjqf-openssl-1.0.1p.drv
  /nix/store/p8910w78lvkjjb2ywqb50fxyzd4v6705-libssh2-1.6.0.drv
  /nix/store/6bj1h78vlx4zrjdaadj9wvyg5c6jmd0m-curl-7.43.0.drv
  /nix/store/2rxp8yj0mjf0wwpvp3hdi5bs0n94amhh-xz-5.2.1.tar.bz2.drv
  /nix/store/6gjvcw8f6sf6kal1zf06jh1z5ygg78dh-xz-5.2.1.drv
  /nix/store/k207hrhnrks9ivfa8nsmhv3anlw8w6a0-sed-4.2.2.tar.bz2.drv
  /nix/store/gfbnb9s14xq6f77m8gimknml5kdybllj-gnused-4.2.2.drv
  /nix/store/3fvwri55235nqj14xszi756rlbqp7vpx-stdenv-darwin-boot-2.drv
  /nix/store/g0qadznq797vq6w8dzlvb7s50gx7c52b-perl-5.20.2.drv
  /nix/store/36x2v0y6d7w57mnvmcnjkcbglwwzrxr7-openssl-1.0.1p.drv
  /nix/store/rvpd3ca1jpldry8ij3kaqdcq9gyph556-libssh2-1.6.0.drv
  /nix/store/iill2d47rlgj2xa13wny2n3sd7a9w0ym-curl-7.43.0.drv
  /nix/store/jn9d80k1ndxdn1miljzgzcsh5z44ym41-mirrors-list.drv
  /nix/store/14dvksvn2v62ac5xfdj5kb4zza1f4y98-bash43-020.drv
  /nix/store/sapb0p14rlmh96x2mvip278isvf0b3vl-m4-1.4.17.tar.bz2.drv
  /nix/store/22n5b34nribrj0j7vggp90ilkijj1x8a-gnum4-1.4.17.drv
  /nix/store/2ky0sx0242zigdipb1kwjqrz1nf54kz6-bash43-024.drv
  /nix/store/48wmbhbl25i2rh71zdlxvlyxi2akn3ma-bash43-034.drv
  /nix/store/4w1fhcmhc6bisx7pfbh1716y5568rx59-bash43-009.drv
  /nix/store/l6qn2fb4a7yjb9hn7hvbakcjww5925xb-bison-3.0.4.tar.gz.drv
  /nix/store/aqh21n63nshdm8y88w0lnl77779shqq8-bison-3.0.4.drv
  /nix/store/cgvi0w3vq1qglz2yn9sp8bh9mnwbsp8q-binutils-2.23.1.tar.bz2.drv
  /nix/store/58sqcs3vjcsx7xl32yn311wbwl819kyh-binutils-2.23.1.drv
  /nix/store/6xhc0s39155fbvcqimb9ny81s0cy55kz-bash43-002.drv
  /nix/store/77c4gdmdfqrfq07sddzf9840wqs2ylsk-bash43-012.drv
  /nix/store/7jdfys1kkyrcynf79yzidh5z1sryv5if-bash43-039.drv
  /nix/store/8c0wxflwpwwlmkrf761l4q439gd1b78i-bash43-031.drv
  /nix/store/8dvxkpm22b6nghlc3q9q41h1wyh1ic6s-bash43-003.drv
  /nix/store/8xzi7gi8a11hn5fspddqn954079367h0-bash43-029.drv
  /nix/store/99cdxfbk32km6d9yqsdzzd4bj9ixbm2k-bash43-010.drv
  /nix/store/abifywjbj0bjgdq0lmjr3g3brpxls23b-bash43-016.drv
  /nix/store/bimnqgq60il8yh027mvp45xisgn5pmfi-cctools-binutils-darwin.drv
  /nix/store/czdzf1sj0zccgazdsasbrh2rzhid288b-bash43-004.drv
  /nix/store/d1is5jq3w0akycjlia4fyibnh3lf2qhn-bash43-006.drv
  /nix/store/dlbpbcmv9m2q5pln6phcjgq2pmm75wcy-bash43-023.drv
  /nix/store/fvsdq4a22lk6vy0pzwgzp1j62379ayxd-bash43-038.drv
  /nix/store/fyf8k1697ma5xskz0zwfdnqph7rjzv0s-bash43-032.drv
  /nix/store/h0d9sdw5s5gxqz856pwsin811z8n8m6s-bash43-030.drv
  /nix/store/h9fklzhk44zsxf70gmlq344i5yi62a42-bash43-025.drv
  /nix/store/h9lx5rai3vwzhnpcasraajg1agvyp17p-bash43-014.drv
  /nix/store/ihfsl6nz7mygcq5rskicn1q7lam2vr4f-bash43-013.drv
  /nix/store/imn4jjm34vjmqkmbibbbg3i3r8hr90x9-bash43-026.drv
  /nix/store/j4d4zjv7m8d3zxf8rr3rk5q7vs39ivv2-bash43-017.drv
  /nix/store/j7qizq05gdw9lqd08k6p1rvysx465g4a-bash43-036.drv
  /nix/store/k46dqaz2ls6lhikqgglszf1bj6sb8pc4-bash43-035.drv
  /nix/store/l1brysskd79595x13h30kjbb09r1m8ma-bash43-019.drv
  /nix/store/m3c10sxk2jbmbxlri17z52q0slk12ii6-bash43-027.drv
  /nix/store/m5clr7npj2gwsxjdkmvvs23gjj031n6j-bash43-005.drv
  /nix/store/njd89yvnnlwfjmddzq3ckpdndmvhgv9x-bash43-037.drv
  /nix/store/nl90kf59h09cxv27hvycy0j4kzd90fwb-bash43-021.drv
  /nix/store/rss3d2dn69x22yd08v6idg9dvipbqw01-bash-4.3.tar.gz.drv
  /nix/store/v558lcb6rhba07c9ps0vy04p7n1ax6ga-bash43-008.drv
  /nix/store/vw3j3fmz6pf47g1v6x8hhhh3y6y7inlb-bash43-018.drv
  /nix/store/vyyw5pakvsv14l50q0qxwn6hmw064fri-bash43-007.drv
  /nix/store/x6zq2l1ac89w6snpw3dxwdg6j3q9i105-bash43-015.drv
  /nix/store/x70rhphrvp1q8xzxg6clxqbxfvp1d1fn-bash43-022.drv
  /nix/store/xh7193qyzbpdd0w2l7zy9gp6ffwa0g0p-bash43-033.drv
  /nix/store/xxxxycbiqr6accafvry68nh7blrdk0ds-bash43-011.drv
  /nix/store/xyn37g86agkmcgvcpb6agxvvg352jzcl-bash43-028.drv
  /nix/store/zfnyny82fppqhxvl5j8ara7r1n9vw45v-bash43-001.drv
  /nix/store/77sz7kg2x2aq67d9yskyy7mliifjsqif-bash-4.3-p39.drv
building path(s) ‘/nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8’
unpacking sources
unpacking source archive /nix/store/a048k7r603jq7sphp907zja27gpyzbx1-zlib-1.2.8.tar.gz
source root is zlib-1.2.8
patching sources
configuring
configure flags: --prefix=/nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8 --shared 
Checking for shared library support...
Building shared library libz.1.2.8.dylib with gcc.
Checking for off64_t... No.
Checking for fseeko... Yes.
Checking for strerror... Yes.
Checking for unistd.h... Yes.
Checking for stdarg.h... Yes.
Checking whether to use vs[n]printf() or s[n]printf()... using vs[n]printf().
Checking for vsnprintf() in stdio.h... Yes.
Checking for return value of vsnprintf()... Yes.
Checking for attribute(visibility) support... Yes.
building
make flags: SHELL=/bin/bash    
gcc -O3  -DHAVE_HIDDEN -I. -c -o example.o test/example.c
gcc -O3  -DHAVE_HIDDEN   -c -o adler32.o adler32.c
gcc -O3  -DHAVE_HIDDEN   -c -o crc32.o crc32.c
gcc -O3  -DHAVE_HIDDEN   -c -o deflate.o deflate.c
gcc -O3  -DHAVE_HIDDEN   -c -o infback.o infback.c
gcc -O3  -DHAVE_HIDDEN   -c -o inffast.o inffast.c
gcc -O3  -DHAVE_HIDDEN   -c -o inflate.o inflate.c
gcc -O3  -DHAVE_HIDDEN   -c -o inftrees.o inftrees.c
gcc -O3  -DHAVE_HIDDEN   -c -o trees.o trees.c
gcc -O3  -DHAVE_HIDDEN   -c -o zutil.o zutil.c
gcc -O3  -DHAVE_HIDDEN   -c -o compress.o compress.c
gcc -O3  -DHAVE_HIDDEN   -c -o uncompr.o uncompr.c
gcc -O3  -DHAVE_HIDDEN   -c -o gzclose.o gzclose.c
gcc -O3  -DHAVE_HIDDEN   -c -o gzlib.o gzlib.c
gcc -O3  -DHAVE_HIDDEN   -c -o gzread.o gzread.c
gcc -O3  -DHAVE_HIDDEN   -c -o gzwrite.o gzwrite.c
ar -r libz.a adler32.o crc32.o deflate.o infback.o inffast.o inflate.o inftrees.o trees.o zutil.o compress.o uncompr.o gzclose.o gzlib.o gzread.o gzwrite.o 
ar: creating archive libz.a
gcc -O3  -DHAVE_HIDDEN -o example example.o -L. libz.a
gcc -O3  -DHAVE_HIDDEN -I. -c -o minigzip.o test/minigzip.c
gcc -O3  -DHAVE_HIDDEN -o minigzip minigzip.o -L. libz.a
gcc -O3  -fPIC -DHAVE_HIDDEN -DPIC -c -o objs/adler32.o adler32.c
gcc -O3  -fPIC -DHAVE_HIDDEN -DPIC -c -o objs/crc32.o crc32.c
gcc -O3  -fPIC -DHAVE_HIDDEN -DPIC -c -o objs/deflate.o deflate.c
gcc -O3  -fPIC -DHAVE_HIDDEN -DPIC -c -o objs/infback.o infback.c
gcc -O3  -fPIC -DHAVE_HIDDEN -DPIC -c -o objs/inffast.o inffast.c
gcc -O3  -fPIC -DHAVE_HIDDEN -DPIC -c -o objs/inflate.o inflate.c
gcc -O3  -fPIC -DHAVE_HIDDEN -DPIC -c -o objs/inftrees.o inftrees.c
gcc -O3  -fPIC -DHAVE_HIDDEN -DPIC -c -o objs/trees.o trees.c
gcc -O3  -fPIC -DHAVE_HIDDEN -DPIC -c -o objs/zutil.o zutil.c
gcc -O3  -fPIC -DHAVE_HIDDEN -DPIC -c -o objs/compress.o compress.c
gcc -O3  -fPIC -DHAVE_HIDDEN -DPIC -c -o objs/uncompr.o uncompr.c
gcc -O3  -fPIC -DHAVE_HIDDEN -DPIC -c -o objs/gzclose.o gzclose.c
gcc -O3  -fPIC -DHAVE_HIDDEN -DPIC -c -o objs/gzlib.o gzlib.c
gcc -O3  -fPIC -DHAVE_HIDDEN -DPIC -c -o objs/gzread.o gzread.c
gcc -O3  -fPIC -DHAVE_HIDDEN -DPIC -c -o objs/gzwrite.o gzwrite.c
gcc -dynamiclib -install_name /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8/lib/libz.1.dylib -compatibility_version 1 -current_version 1.2.8 -O3  -fPIC -DHAVE_HIDDEN -o libz.1.2.8.dylib adler32.lo crc32.lo deflate.lo infback.lo inffast.lo inflate.lo inftrees.lo trees.lo zutil.lo compress.lo uncompr.lo gzclose.lo gzlib.lo gzread.lo gzwrite.lo  -lc 
rm -f libz.dylib libz.1.dylib
ln -s libz.1.2.8.dylib libz.dylib
ln -s libz.1.2.8.dylib libz.1.dylib
gcc -O3  -DHAVE_HIDDEN -o examplesh example.o -L. libz.1.2.8.dylib
gcc -O3  -DHAVE_HIDDEN -o minigzipsh minigzip.o -L. libz.1.2.8.dylib
installing
install flags: install SHELL=/bin/bash    
cp libz.a /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8/lib
chmod 644 /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8/lib/libz.a
cp libz.1.2.8.dylib /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8/lib
chmod 755 /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8/lib/libz.1.2.8.dylib
cp zlib.3 /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8/share/man/man3
chmod 644 /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8/share/man/man3/zlib.3
cp zlib.pc /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8/lib/pkgconfig
chmod 644 /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8/lib/pkgconfig/zlib.pc
cp zlib.h zconf.h /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8/include
chmod 644 /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8/include/zlib.h /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8/include/zconf.h
post-installation fixup
gzipping man pages in /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8
stripping (with flags -S) in /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8/lib 
strip: can't process non-object and non-archive file: /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8/lib/pkgconfig/zlib.pc
patching script interpreter paths in /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8
find: -perm: /0100: illegal mode string
builder for ‘/nix/store/c7as6qpcysyl0s6820nzcjc0y9n9h3m9-zlib-1.2.8.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/6bj1h78vlx4zrjdaadj9wvyg5c6jmd0m-curl-7.43.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/k207hrhnrks9ivfa8nsmhv3anlw8w6a0-sed-4.2.2.tar.bz2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2rxp8yj0mjf0wwpvp3hdi5bs0n94amhh-xz-5.2.1.tar.bz2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/gfbnb9s14xq6f77m8gimknml5kdybllj-gnused-4.2.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6gjvcw8f6sf6kal1zf06jh1z5ygg78dh-xz-5.2.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/3fvwri55235nqj14xszi756rlbqp7vpx-stdenv-darwin-boot-2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/77sz7kg2x2aq67d9yskyy7mliifjsqif-bash-4.3-p39.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/77sz7kg2x2aq67d9yskyy7mliifjsqif-bash-4.3-p39.drv’ failed
/Users/vagrant/.nix-profile/bin/nix-shell: failed to build all dependencies
vagrant-osx:~ vagrant$ 
```
