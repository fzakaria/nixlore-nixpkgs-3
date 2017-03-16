From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-install: missing libgmp.so
Date: Thu, 16 Mar 2017 17:10:50 +0000
Message-ID: <23953.c287126658@nixpkgs.nixlore.dev>
In-Reply-To: <23953@nixpkgs.nixlore.dev>
References: <23953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23953#issuecomment-287126658
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked out your version (`$ git checkout 2839b10`) in nixpkgs and installed cabal-install (`$ nix-shell -p cabal-install`): Libraries seems to work fine:

```
$ which cabal
/nix/store/y0czf1y7s6zb7ld3hla4av8qcz8rsb0g-cabal-install-1.24.0.2/bin/cabal
$ ldd /nix/store/y0czf1y7s6zb7ld3hla4av8qcz8rsb0g-cabal-install-1.24.0.2/bin/cabal
        linux-vdso.so.1 (0x00007ffda27d7000)
        libz.so.1 => /nix/store/ls21xyff5y0a1x8inrc5f9xyyyhjf2kp-zlib-1.2.11/lib/libz.so.1 (0x00007f3ad81a5000)
        librt.so.1 => /nix/store/68sa3m89shpfaqq1b9xp5p1360vqhwx6-glibc-2.25/lib/librt.so.1 (0x00007f3ad7f9d000)
        libutil.so.1 => /nix/store/68sa3m89shpfaqq1b9xp5p1360vqhwx6-glibc-2.25/lib/libutil.so.1 (0x00007f3ad7d9a000)
        libdl.so.2 => /nix/store/68sa3m89shpfaqq1b9xp5p1360vqhwx6-glibc-2.25/lib/libdl.so.2 (0x00007f3ad7b96000)
        libgmp.so.10 => /nix/store/886fjp4lpi05x5iilqdc9g01ji85qmp7-gmp-6.1.1/lib/libgmp.so.10 (0x00007f3ad7903000)
        libm.so.6 => /nix/store/68sa3m89shpfaqq1b9xp5p1360vqhwx6-glibc-2.25/lib/libm.so.6 (0x00007f3ad75f0000)
        libpthread.so.0 => /nix/store/68sa3m89shpfaqq1b9xp5p1360vqhwx6-glibc-2.25/lib/libpthread.so.0 (0x00007f3ad73d2000)
        libc.so.6 => /nix/store/68sa3m89shpfaqq1b9xp5p1360vqhwx6-glibc-2.25/lib/libc.so.6 (0x00007f3ad7033000)
        /nix/store/68sa3m89shpfaqq1b9xp5p1360vqhwx6-glibc-2.25/lib/ld-linux-x86-64.so.2 (0x00007f3ad83bc000)
$ cabal --version                                                                                                                
cabal-install version 1.24.0.2
compiled using version 1.24.2.0 of the Cabal library
```

Can you check, if you have the same derivation path in use?
