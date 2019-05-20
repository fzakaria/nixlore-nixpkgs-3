From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lua: merge lua5.X interpreters
Date: Mon, 20 May 2019 22:10:56 +0000
Message-ID: <59919.c494168955@nixpkgs.nixlore.dev>
In-Reply-To: <59919@nixpkgs.nixlore.dev>
References: <59919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59919#issuecomment-494168955
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken the ultrastardx build, at least according to a git bisect:

```
Linking ../game/ultrastardx
Warning: "crti.o" not found, this will probably cause a linking failure
Warning: "crtn.o" not found, this will probably cause a linking failure
/nix/store/2dfjlvp38xzkyylwpavnh61azi0d168b-binutils-2.31.1/bin/ld: warning: ../game/link.res contains output sections; did you forget -T?
/nix/store/2dfjlvp38xzkyylwpavnh61azi0d168b-binutils-2.31.1/bin/ld: cannot find -llua5.2
Error: Error while linking
Fatal: There were 1 errors compiling module, stopping
Fatal: Compilation aborted
Error: /nix/store/6y49zi0s1s7fwirv4yd3835khnmh0wl0-fpc-3.0.0/bin/ppcx64 returned an error exitcode
make[1]: *** [Makefile:233: ../game/ultrastardx] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:136: all] Error 2
builder for '/nix/store/kp3i70044s81b746c733201wsjl4x8s8-ultrastardx-2017.8.0.drv' failed with exit code 2
```
(nix log /nix/store/kp3i70044s81b746c733201wsjl4x8s8-ultrastardx-2017.8.0.drv)
https://hydra.nixos.org/build/93748657/nixlog/1


bad commit: 672c3c1d2a8ed40c1ef6bd29823af6a8c915584c
