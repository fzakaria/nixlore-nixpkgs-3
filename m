From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests for Haskell package fail with linker errors
Date: Fri, 23 Aug 2019 09:17:13 +0000
Message-ID: <67032.c524240718@nixpkgs.nixlore.dev>
In-Reply-To: <67032@nixpkgs.nixlore.dev>
References: <67032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67032#issuecomment-524240718
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@idontgetoutmuch

It looks like `libquadmath` is distributed along with `gcc`:
```console
$ find /nix/store -name "libquadmath*"
/nix/store/hlnxw4k6931bachvg5sv0cyaissimswb-gcc-7.4.0-lib/lib/libquadmath.so.0
/nix/store/hlnxw4k6931bachvg5sv0cyaissimswb-gcc-7.4.0-lib/lib/libquadmath.la
/nix/store/hlnxw4k6931bachvg5sv0cyaissimswb-gcc-7.4.0-lib/lib/libquadmath.so
/nix/store/hlnxw4k6931bachvg5sv0cyaissimswb-gcc-7.4.0-lib/lib/libquadmath.so.0.0.0
/nix/store/d4n93jn9fdq8fkmkm1q8f32lfagvibjk-gcc-7.4.0/lib/libquadmath.a
...
```
You can get access to this `libquadmath.a` file by using an expression like `gcc.cc`:
```console
$ nix repl
> nixpkgs = import <nixpkgs> {}
> :b nixpkgs.gcc.cc
this derivation produced the following outputs:
  info -> /nix/store/rm8ln66zgp9zana6g1ckj7vwlmmj023k-gcc-7.4.0-info
  lib -> /nix/store/hlnxw4k6931bachvg5sv0cyaissimswb-gcc-7.4.0-lib
  man -> /nix/store/7s666ag87vpcjjlc85pqbj7iybc2q31r-gcc-7.4.0-man
  out -> /nix/store/d4n93jn9fdq8fkmkm1q8f32lfagvibjk-gcc-7.4.0
```
So you might be able to override the `lapack` derivation you pasted above and set `quadmath = gcc.cc` (or maybe `gcc.cc.lib`):
```nix
...
  lapack = hself.callPackage ./lapack.nix {
    quadmath = gcc.cc;
  };
...
```
However, there are not many other places in nixpkgs that are referring to `gcc.cc`, so I don't know if the above is correct.  I had thought that these types of libraries would be available as long as you are using `ld` provided by `gcc` (which I think you should be), and you set something like `-lquadmath` on the command line.
