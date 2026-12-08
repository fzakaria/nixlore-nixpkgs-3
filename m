From: "9bingyin" <9bingyin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bun: build from source
Date: Tue, 08 Dec 2026 09:20:14 +0000
Message-ID: <555390.c7512198774@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#issuecomment-7512198774
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208092014.afM1sO5Fxsb-v0Fohu_ETr5EJYSof60nJqj-_iHW1lA@z>

> Thanks for working on this.
> 
> I tried cross compiling from x86_64-linux to aarch64-linux and that failed locally. I left a few comments suggesting changes that made it work. I left out the trivial adjustments that follow from these suggestions.
> 
> I'd also like for `pkgsStatic.bun` to work end to end, as that gives you the option to build fully static binaries with `bun build --compile`, which is very useful.

Applied the cross-compilation and toolchain changes in 45bf67751. Native `x86_64-linux` `bun` builds and passes `installCheckPhase`. `pkgsCross.aarch64-multiplatform.bun` builds with the `aarch64` interpreter and `RPATH`.

`pkgsStatic.bun` failed during `bun-webkit` CMake configuration with `cannot find -lgcc_eh`. This hits https://github.com/NixOS/nixpkgs/issues/177129 because `pkgsStatic.llvmPackages_23.stdenv` passes `-lgcc_eh` while static GCC folds it into `libgcc.a`. Static musl builds also need changes to Linux `-rpath`, `icu` propagation, upstream musl C++ runtime flags, and `dlopen`-dependent tests such as `bun:ffi`.
