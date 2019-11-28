From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Thu, 28 Nov 2019 23:41:12 +0000
Message-ID: <71195.c559619858@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-559619858
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got triggered into working on this, or at least a relevant part of it. I'm making `pkgsMusl.rustc` work.

I managed to build static GUI apps with GTK (https://github.com/nh2/static-haskell-nix/issues/50#issuecomment-558569895), and next want to build static Rust GUI apps.

Of course I'll publish/upstream what I currently have in my git tree, but for the impatient and my own record, I needed
```
export LD_LIBRARY_PATH="${stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
```
got get around the `libgcc_s.so` error, and commit https://github.com/NixOS/nixpkgs/commit/14ee26ccf5cf5f1d320a0a5d249a6b6ae3f2b105#diff-fb2bc02945c6ee61a9ea9fd6aeddd789 which brings upstream rustc commit https://github.com/rust-lang/rust/pull/63173/commits/5941acd80faaf9043cb48737c47d0b94023eddc3 in which fixes the `couldn't find libunwind.a in musl dir` error, using `llvmPackages_9.libraries.libunwind`.

I also had to add the bootstrap compiler download to https://github.com/NixOS/nixpkgs/blob/e0907e2ae9ae541cb7c2257a7d0e095dab67463a/pkgs/development/compilers/rust/bootstrap.nix#L7-L8.

I'm currently at
```
cargo:warning=/nix/store/68kld13k9h11lj13zk3il4x6fxncwxkh-gcc-8.3.0/include/c++/8.3.0/cmath:45:15: fatal error: math.h: No such file or directory
cargo:warning= #include_next <math.h>
```
