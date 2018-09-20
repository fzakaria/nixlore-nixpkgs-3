From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musl dynamic linked binary use glibc dynamic linker (not musl)
Date: Thu, 20 Sep 2018 00:49:37 +0000
Message-ID: <25178.c423003570@nixpkgs.nixlore.dev>
In-Reply-To: <25178@nixpkgs.nixlore.dev>
References: <25178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25178#issuecomment-423003570
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I've never used the `musl-gcc` wrapper much-- it's really a quickfix at best and should never be used in the place of a proper musl-based toolchain.  I actually disabled it originally, partially to avoid problems when people used it expecting it to act like what you get with setting `crossSystem` or `localSystem` appropriately.  I've heard folks say it's useful in a pinch but I'm not sure it's worth debugging if you're running into problems.

The interface for generating a shell from a given 'stdenv' is not as simple as it should be,
but something like the following should get you a 'cc' that builds against musl:

```
$ nix run nixpkgs.pkgsMusl.stdenv.cc
$ cc test.c -o test-c
$ file /test-c
./test-c: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/35mb6imifzx9316y7nknhh6apx1k7a24-musl-1.1.19/lib/ld-musl-x86_64.so.1, with debug_info, not stripped
```
(`-static` should work at least for C programs, forget if things provide static versions of the c++ libraries or not)

Same caveats apply as normal re:using Nix-generated compiler wrappers and library dependencies, but this should get you started! Hope this helps!
