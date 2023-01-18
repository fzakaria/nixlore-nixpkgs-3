From: "zopsicle" <zopsicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Wed, 18 Jan 2023 18:24:41 +0000
Message-ID: <18995.c1387519223@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-1387519223
X-GitHub-Login: zopsicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's important to note that fortification isn't the only issue here. For instance, clang is also passed `-target` implicitly. Having any behavioral flags passed to the compiler implicitly is unexpected to people who use Nix to obtain a development environment for C and C++ (and even Rust, where bindgen also uses cc-wrapper).

There are two Nix use cases where cc-wrapper is relevant:

 1. Package maintainers: Writing derivations for software packages, so that these packages can be offered to users through Nixpkgs, following the Nixpkgs packaging conventions.
 2. Software developers: Obtaining development tools for software developers to use, as part of a development environment. These will be invoked _outside_ a Nix derivation's builder!

The current cc-wrapper only caters to the first use case. For the second use case, the only thing one wants from cc-wrapper is to pass directories to the compiler, so that it can find crt1, libc, compiler-rt, etc. Developers expect their tools to be more or less stock, not having arbitrary modifications made to suit a particular Linux distro.

I think the cleanest and most flexible solution would be to have a Nix function that takes a toolchain configuration and returns a set of toolchain derivations that generate appropriate wrappers. For the first use case, this function would be applied to the list of flags that are currently supplied by cc-wrapper. For the second use case, one could easily configure it to just do nothing special.
