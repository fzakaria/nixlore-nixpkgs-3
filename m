From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add binary snapshots of GHC versions newer than 7.4.x for quicker bootstrapping
Date: Fri, 19 May 2017 19:45:17 +0000
Message-ID: <19926.c302794606@nixpkgs.nixlore.dev>
In-Reply-To: <19926@nixpkgs.nixlore.dev>
References: <19926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19926#issuecomment-302794606
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a WIP for a binary derivation for GHC 8.0.1. It uses Debian's binary distribution so that it can be used to bootstrap GHC for `armv7l` and `aarch64`.

https://github.com/dhess/nixpkgs-channels/commit/9d36babcbd89772947e5da47a8107781dc38e0e1

In this changeset, I've modified the `ghc802` derivation to use this binary distribution, for much faster bootstrapping.

It's still a bit rough and I could use some guidance on a few things. My incentive here was to get GHC built for ARM -- all else was secondary.

- Because it uses Debian's binary distributions, it cannot be used on Darwin. Darwin would need special-casing before this changeset could be committed.

- Existing `ghcXBinary` derivations do not define a Haskell package set, only a compiler, and therefore they do not include `hscolour`, which is used for more recent GHC derivations to include colorized HTML documentation. I've followed this pattern here with the GHC 8.0.1 binary distribution, which means that any GHC derivations that are bootstrapped from it will not include colorized documentation. Is there a way to get `hscolour` for a bootstrap-only derivation without needing a from-scratch build of the bootstrapping compiler?

- In the current changeset, I've only used it to bootstrap GHC 8.0.2, but I imagine it could be used to bootstrap at least some older GHC versions, as well.

- The `patchelf`ed Debian `ghc` binary suffers from this issue: https://github.com/NixOS/patchelf/issues/99. It appears to be only a cosmetic issue.

- For some reason, when compiling for `armv7l`, I had to add `llvm_37` to `propagatedBuildInputs`, otherwise GHC complained that it could not tell which version of `llvm` was installed. (This was not necessary on `x86_64`, but didn't hurt, either.)

- I have only tested this on `x86_64` and `armv7l`. If anyone with some build horsepower wants to give it a go on `i686` or `aarch64`, let me know how it goes.

Suggestions on how to address these issues are welcome.

Also note that you may need to define a 1G or larger swapfile on your `armv7l` build host to get a bootstrapped GHC to build on that platform. I had several GHC 8.0.2 builds run out of memory on my Jetson TK1 (2GB RAM) until I defined a swapfile.
