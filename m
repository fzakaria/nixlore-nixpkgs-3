From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s.so is missing from glibc when cross compiling
Date: Wed, 17 Aug 2022 17:45:50 +0000
Message-ID: <40797.c1218319456@nixpkgs.nixlore.dev>
In-Reply-To: <40797@nixpkgs.nixlore.dev>
References: <40797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40797#issuecomment-1218319456
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it's even trickier: `${stdenv.cc.cc}/lib/libgcc_s.so.1` is a valid path only for `bootstrapTools`'s `gcc` (as `nixpkgs`'s `gcc` install those files to `${stdenv.cc.cc.lib}/lib/libgcc_s.so.1` output). `gcc` never gets built by `nixpkgs` `gcc`:
```
$ nix build -L --impure --expr 'with import <nixpkgs> {}; runCommandCC "hm?" {} "gcc --version | head -n 1; strings ${stdenv.cc.libc}/lib/libc.so.6 | fgrep GCC"'
hm?> gcc (GCC) 11.3.0
hm?> GCC: (GNU) 8.3.0
```
Here we see that on a system with `gcc-11` as a default `glibc` is built by `gcc-8.3.0` from `bootstrapTools` (and reuses it's `libgcc_s.so.1`). It's not even a `gcc-static` (used by `cross` builds to get an equivalent).
