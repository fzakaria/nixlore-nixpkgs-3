From: "fxfactorial" <fxfactorial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: explicitly give runtime dependency because clang isn't coming up as dependency
Date: Fri, 19 Feb 2016 20:43:23 +0000
Message-ID: <13135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13135
X-GitHub-Login: fxfactorial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am almost done with a new package and I need clang. My current opening function looks like:

``` nix
{ stdenv, git, fetchFromGitHub, requireFile,
  openssl, xz, gnutar, automake, autoconf, libtool,
  clangStdenv, patchelf, which, clang_37 } :
```

and my builder gets clang and uses it with 

``` nix
  buildInputs = 
  [ git xz gnutar openssl automake clang_37
    autoconf libtool ];
```

Unfortunately this isn't apparently enough to establish a dependency on clang, I think its because my program doesn't have an rpath of using clang, etc and so to actually use my code I need to also have clang installed with `nix-env -i clang`

I have thought of ways to use patchelf for this, 

like so:

``` shell
local libs=$(patchelf --print-rpath $(readlink -f $(which clang)))
patchelf --set-rpath ....
```

But this doesn't work because clang is apparently some kind of wrapper to here for which I 'll just post this insane shell history, utterly insane.

``` shell
(Fri Feb-2 12:49:01pm)-(CPU 11.7%:1:Net 222)-(gar:/nix/store/i47yln3r5a89wp0gza9nv7zla5xim714-clang-wrapper-3.7.1/bin)-(60K:9)
> ls
./  ../  as@  c++@  cc@  clang*  clang++*  cpp*  ld*  ld.bfd*  ld.gold*
(Fri Feb-2 12:49:01pm)-(CPU 11.7%:1:Net 222)-(gar:/nix/store/i47yln3r5a89wp0gza9nv7zla5xim714-clang-wrapper-3.7.1/bin)-(60K:9)
> ./clang
clang-3.7: error: no input files
(ERROR)-(Exit Code 1)-(General error)
(Fri Feb-2 12:49:02pm)-(CPU 11.7%:1:Net 222)-(gar:/nix/store/i47yln3r5a89wp0gza9nv7zla5xim714-clang-wrapper-3.7.1/bin)-(60K:9)
> patchelf --print-rpath ./clang
not an ELF executable
(ERROR)-(Exit Code 1)-(General error)
```

So clang is clearly a binary but patchelf says its not? what.

I then tried also clang unwrapped, but then that crapped out because it was trying to link against the C runtime and that was considered unpure and hence the build crapped out. 

So I am once again spending a lot of time to get nix to play nicely and getting super frustrated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13135
