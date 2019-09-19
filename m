From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Cross-Compiler doesn't build
Date: Thu, 19 Sep 2019 17:01:31 +0000
Message-ID: <68804.c533221245@nixpkgs.nixlore.dev>
In-Reply-To: <68804@nixpkgs.nixlore.dev>
References: <68804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68804#issuecomment-533221245
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot about needing to use `cargo.override { rustc = pkgsCross.armv7l-hf-multiplatform.buildPackages.rustc; }` and the `.buildPackages` part, thanks. Armv7 builds rust, after target-triplet patches to the Rust src, but won't compile my test project--something about incorrect link format. Mingw ones are hopelessly stuck when they hit one of the librust_ components that has `#include <link.h>` in it, so I need another Rust patch to advance on that one.

here's the error for armv7:
```
/nix/store/cl1i6bfqnx48ipakj4px7pb1babzs23j-binutils-2.31.1/bin/ld: /tmp/rs-hello/target/armv7l-unknown-linux-gnueabihf/debug/deps/rs_hello-34ab505f86b8d35f.2r3hkdvfozm
517kt.rcgu.o: relocations in generic ELF (EM: 40)
          /nix/store/cl1i6bfqnx48ipakj4px7pb1babzs23j-binutils-2.31.1/bin/ld: /tmp/rs-hello/target/armv7l-unknown-linux-gnueabihf/debug/deps/rs_hello-34ab505f86b8d35f.2r3hkdvfozm
517kt.rcgu.o: error adding symbols: file in wrong format
          collect2: error: ld returned 1 exit status
```
I can create a demo project repo to reproduce the problems. Thanks for the tips so far.
