From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add armv7a-linux system
Date: Fri, 14 Dec 2018 19:30:25 +0000
Message-ID: <51628.c447430258@nixpkgs.nixlore.dev>
In-Reply-To: <51628@nixpkgs.nixlore.dev>
References: <51628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51628#issuecomment-447430258
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this actually be what was fixed in [50e947f](https://github.com/NixOS/nixpkgs/commit/50e947f5296576e557b2fd197f0e3b492c33a230)?

Thanks @matthewbauer, it's probably a better fix for this `armv7a` vs. `armv7l` mismatch.

To test it, I tried to build `nix.binaryTarball` again with this, and this is producing `*-armv7l-unknown-linux-gnueabihf` packages as expected. However I somehow was not able to test the install this time because `./install` is failing when trying to run an x86-64 `mkdir` from `coreutils`.
This is because the resulting `nix.binaryTarball` is using `closureInfo` (which uses `exportReferencesGraph`) which unfortunately includes build time dependencies only runnable on the host (x86-64 in my case) like `coreutils` or those named `armv7l-unknown-linux-gnueabihf-*` which are required at build time by `nix`'s `propagatedBuildInputs`: `boehm-gc-7.6.6-armv7l-unknown-linux-gnueabihf`.

I wish there were a way to tar only the runtime dependencies as wanted in https://github.com/NixOS/nix/issues/1245
I've also tried to apply some `patchelf --shrink-rpath` as suggested in https://nixos.org/nixos/nix-pills/automatic-runtime-dependencies.html but to avail so far.

Hope I am not confusing you too much. It's slow to compile/test on my hardware, so I'm even slower than usual to wrap my head around this cross-compiling machinery.
