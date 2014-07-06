From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC Static linking does not work
Date: Sun, 06 Jul 2014 03:57:30 +0000
Message-ID: <3193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3193
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked this as a bug, because currently there is no way (easy or that I know of) to compile Haskell programs on nixos that work on other linuxes such as Ubuntu, Debian,or Red Hat.

I was of the opinion that:

``` shell
ghc -static static-test.hs
```

Would give me a statically linked binary which works on *nix or most of them. However it seems that it uses nix specific linking even with -static specified:

``` shell
[cody@cody-nixos:~/tmp]$ ghc -static static-test.hs
[1 of 1] Compiling Main             ( static-test.hs, static-test.o )
Linking static-test ...

[cody@cody-nixos:~/tmp]$ ldd static-test
    linux-vdso.so.1 (0x00007ffff33b3000)
    libgmp.so.10 => /nix/store/wxkad81khi8gzxs8kppq5yqkki5hy0np-gmp-5.1.3/lib/libgmp.so.10 (0x00007fb28261e000)
    libm.so.6 => /nix/store/pdskwizjw8ar31hql2wjnnx6g0s6xc50-glibc-2.19/lib/libm.so.6 (0x00007fb28231d000)
    librt.so.1 => /nix/store/pdskwizjw8ar31hql2wjnnx6g0s6xc50-glibc-2.19/lib/librt.so.1 (0x00007fb282115000)
    libdl.so.2 => /nix/store/pdskwizjw8ar31hql2wjnnx6g0s6xc50-glibc-2.19/lib/libdl.so.2 (0x00007fb281f11000)
    libgcc_s.so.1 => /nix/store/9fb027n5a2lf9qwpb98v77iycqq552pf-gcc-4.8.2/lib64/libgcc_s.so.1 (0x00007fb281cfb000)
    libc.so.6 => /nix/store/pdskwizjw8ar31hql2wjnnx6g0s6xc50-glibc-2.19/lib/libc.so.6 (0x00007fb28194e000)
    libpthread.so.0 => /nix/store/pdskwizjw8ar31hql2wjnnx6g0s6xc50-glibc-2.19/lib/libpthread.so.0 (0x00007fb281730000)
    /nix/store/pdskwizjw8ar31hql2wjnnx6g0s6xc50-glibc-2.19/lib/ld-linux-x86-64.so.2 (0x00007fb2828a1000)
```

I then learned about -optl-static and tried it:

``` shell
[cody@cody-nixos:~/tmp]$ ghc -optl-static static-test.hs
Linking static-test ...
/nix/store/xjvdpqgn2kd4rg0k30z020kxylvlbpx0-binutils-2.23.1/bin/ld: cannot find -lgmp
/nix/store/1jp3vsjcl8ydiy92lzyjclwr943vh5lx-ghc-7.6.3/lib/ghc-7.6.3/libHSrts.a(Linker.o): In function `addDLL':
Linker.c:(.text+0x1a19): warning: Using 'dlopen' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
collect2: error: ld returned 1 exit status
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3193
