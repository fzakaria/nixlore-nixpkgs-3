From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] New darwin stdenv
Date: Wed, 04 Feb 2015 10:33:21 +0000
Message-ID: <6131.c72832950@nixpkgs.nixlore.dev>
In-Reply-To: <6131@nixpkgs.nixlore.dev>
References: <6131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6131#issuecomment-72832950
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this build error during stdenv bootstrap (in `zlib`):

```
gcc -O3  -DNO_FSEEKO -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN   -c -o gzwrite.o gzwrite.c
libtool -o libz.a adler32.o crc32.o deflate.o infback.o inffast.o inflate.o inftrees.o trees.o zutil.o compress.o uncompr.o gzclose.o gzlib.o gzread.o gzwrite.o 
gcc -O3  -DNO_FSEEKO -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN -o example example.o -L. libz.a
ld: library not found for -lcrt1.10.6.o
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [example] Error 1
builder for ‘/nix/store/3p8rsys9jjfyf6sib55x0wpjlnc73xjn-zlib-1.2.8.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/7whz5mwip2qnrhhzlbwpsnvqqkqzjzbs-curl-7.39.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6ia682d5j45wz7657rrqafv1nwq6p5br-xz-5.2.0.tar.bz2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/pfrh7kcrfxxa7dh56v193gb3pvqp4591-xz-5.2.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/yq5kgby999zfhbdj5drg3jx4piayrzzi-stdenv-darwin-boot-2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/5v1bksxvs9637viyphn49s6brc30jx5h-bash-4.3-p33.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/3a57dg2p7k7xvlgm6hmrid5ldfml349m-bzip2-1.0.6.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ii6pi5f93s6mbpqj32d4r2k6ywx9lj57-clang-wrapper-3.5.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0crp3pqwkjwykz39cki50cni6pplr97y-coreutils-8.23.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/54k21379mlxivrbhygpfd387z62dsjz5-diffutils-3.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/cw90zf10qv1jfx7ixv17634qdrzz2f80-findutils-4.4.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/y00i6khmdaqmi72h2ll6zqzkhwncbzzs-gawk-4.1.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/gz54qsfv3nqpq84x34vgyqgwzb2d9gj9-gnugrep-2.20.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/h9py8lxm4ymgn9dx9h9gzsg9ica81cjm-gnumake-3.82.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/1s3rld916mky4p755bslvsh52zhws9ga-gnused-4.2.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6rf14dgrhf17kj19vmlvxfk60bwrbsdq-gnutar-1.27.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/j40bc5misx4sqrd5h0l6gnia9rjzd0aa-gzip-1.6.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/q4y408c1q40xz8x3n0wwq550n0skasx1-patch-2.7.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ck2v8naakz65ywbmkrdd1ypjnbvlgfmz-xz-5.2.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/yzvhkvcfad2p5rxgdklgdi3xp0dsvqrn-stdenv-darwin-boot-3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/yzvhkvcfad2p5rxgdklgdi3xp0dsvqrn-stdenv-darwin-boot-3.drv’ failed
```

This is on Mac OS X 10.9.5 with Xcode 6.1.
