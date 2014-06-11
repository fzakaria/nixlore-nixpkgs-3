From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix compilation of gccApple
Date: Wed, 11 Jun 2014 10:07:39 +0000
Message-ID: <2896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2896
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to add cross-building support for `gccApple` (via the `-arch` flags handling in [`driverdriver.c`](http://opensource.apple.com/source/gcc/gcc-5666.3/driverdriver.c)), I discovered that the `gccApple` fails to install under the latest clang/llvm-based native compiler (`/usr/bin/gcc`).

I've added some patches to fix various compilation failures, but I couldn't figure out how to resolve few when compiling libstdcxx ([a bunch of problems regarding `unwind.h`](https://gist.github.com/cstrahan/697e575ec9124f9a4db4)).

As a (potentially stopgap) solution, I've added a `gccAppleBootstrap` package that fetches the same prebuilt binaries as used by the [Homebrew](https://github.com/Homebrew/homebrew) project, which I then use to compile `gccApple`.

If someone can lend a hand with the remaining compilation errors under `/usr/bin/gcc`, we might be able to skip the bootstrap binaries - let me know if you'd like to work on this with me :smile:.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2896
base-commit: 9b899d860065763454a3fcef79dbe15d06f3842b
