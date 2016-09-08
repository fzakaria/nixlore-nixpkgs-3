From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Thu, 08 Sep 2016 08:00:14 +0000
Message-ID: <18386.c245522662@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-245522662
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to some info from @shlevy, I have looked at `pkgs/top-level/release-cross.nix`, and I have learned that it can generally be used to successfully cross-compile some things, and Hydra does that regularly with the [cross-trunk job set](https://hydra.nixos.org/jobset/nixpkgs/cross-trunk).

**But here is a concrete example of some cross-compiling issues on nixpkgs master.**  Suppose I check out a recent commit on master, d4eac0278ca188aa236b6a7f0fbb15f8ee4273d0, and add this file in the `pkgs/top-level/` directory:

```
(import ./. {
  system = builtins.currentSystem;
  crossSystem = {
    config = "foobar";
    arch = "arm";
    libc = "uclibc";
    platform = (import ../.. {}).platforms.raspberrypi;
  };
}).git
```

This file is not supposed to be valid, but it sort of emulates what I was trying to do when I first looked into cross-compiling with Nix.  I was trying to compile for a [new system](http://midipix.org) that does not use glibc, and I needed to fetch some sources from git to support building the compiler for this system.  If I run nix-build on this new file, the abridged result is:

```
these derivations will be built:
  /nix/store/1bnm7156fx4vz60fs5kf2yz1wv5127jp-linux-pam-1.2.1.drv
  /nix/store/1xrc64k02gb6qgqaf84684209w1ybmg6-w3m-0.5.3-2015-12-20.drv
  /nix/store/wfgdz7qnjxaqbdair7n93rv4wm537s5m-libxml2-2.9.4.drv
  /nix/store/308l502f4w12ag7rvwqr6zgnkb7m338j-libxslt-1.1.28.drv
  /nix/store/qrc61rxalpir6wdifd01gqn7207ck2vh-xmlto-0.0.28.drv
  /nix/store/97f1q4d408adiirr87cpp3hqvhc6prrk-opensp-1.5.2.drv
  /nix/store/adsgyqf7wsvyhflfkpwf31kr5vh29wd5-libiconv-1.14.drv
  /nix/store/5ynq4i4fm56hyicq86683djjxvi1jjkb-docbook2X-0.8.8.drv
  /nix/store/v0wd59xn219zyhvqr5ysgjmvvgv9is4g-pcre-8.38.drv
  /nix/store/76rcb8zdn89wl7d5n3skmzspqxvyvm36-gnugrep-2.25.drv
  /nix/store/h6jmab5xlgdz4g6cdnqflllnymg74r8l-texinfo-5.2.drv
  /nix/store/v88l8qvzcpxgchrplqqkqdbyszskpji3-openssh-7.3p1.drv
  /nix/store/kly3x044yckwi19d3v68c3r20mkrawa9-git-2.10.0.drv
building path(s) ‘/nix/store/191sag71p88pgv4widn2zrzv838lblsr-libiconv-1.14’
unpacking sources
unpacking source archive /nix/store/mgvhamvs92cvhzkq3qwg2slz9sj2vcd7-libiconv-1.14.tar.gz
........
make[3]: Leaving directory '/tmp/nix-build-libiconv-1.14.drv-0/libiconv-1.14'
gcc -DHAVE_CONFIG_H -DEXEEXT=\"\" -I. -I.. -I../lib  -I../intl -DDEPENDS_ON_LIBICONV=1 -DDEPENDS_ON_LIBINTL=1   -g -O2 -c allocator.c
gcc -DHAVE_CONFIG_H -DEXEEXT=\"\" -I. -I.. -I../lib  -I../intl -DDEPENDS_ON_LIBICONV=1 -DDEPENDS_ON_LIBINTL=1   -g -O2 -c areadlink.c
gcc -DHAVE_CONFIG_H -DEXEEXT=\"\" -I. -I.. -I../lib  -I../intl -DDEPENDS_ON_LIBICONV=1 -DDEPENDS_ON_LIBINTL=1   -g -O2 -c careadlinkat.c
gcc -DHAVE_CONFIG_H -DEXEEXT=\"\" -I. -I.. -I../lib  -I../intl -DDEPENDS_ON_LIBICONV=1 -DDEPENDS_ON_LIBINTL=1   -g -O2 -c malloca.c
gcc -DHAVE_CONFIG_H -DEXEEXT=\"\" -I. -I.. -I../lib  -I../intl -DDEPENDS_ON_LIBICONV=1 -DDEPENDS_ON_LIBINTL=1   -g -O2 -c progname.c
In file included from progname.c:26:0:
./stdio.h:1010:1: error: 'gets' undeclared here (not in a function)
 _GL_WARN_ON_USE (gets, "gets is a security hole - use fgets instead");
 ^
make[2]: *** [Makefile:914: progname.o] Error 1
make[2]: Leaving directory '/tmp/nix-build-libiconv-1.14.drv-0/libiconv-1.14/srclib'
make[1]: *** [Makefile:865: all] Error 2
make[1]: Leaving directory '/tmp/nix-build-libiconv-1.14.drv-0/libiconv-1.14/srclib'
make: *** [Makefile:35: all] Error 2
builder for ‘/nix/store/adsgyqf7wsvyhflfkpwf31kr5vh29wd5-libiconv-1.14.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/kly3x044yckwi19d3v68c3r20mkrawa9-git-2.10.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/kly3x044yckwi19d3v68c3r20mkrawa9-git-2.10.0.drv’ failed
```

So we can see that because of some values I chose for the crossSystem, nixpkgs thinks it needs to build a native libiconv for its native git package (when in fact it should use the libiconv features of the glibc), and it fails to build the native libiconv.  When that happened, I decided that even though my crossSystem values were not completely valid, nixpkgs was behaving badly and I needed to debug nixpkgs itself to make progress.

I hope you can now understand my motivation for this pull request.
