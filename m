From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Wed, 06 Aug 2025 07:42:33 +0000
Message-ID: <61575.c3157823474@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-3157823474
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to pick up on [this](https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-748667266) proposal:

> I am quite tempted to say for the first one that we should always produce .so and .a, putting .a in a separate output and making stdenv smart enough to make it not suck.

**I think we should just get rid of `pkgsStatic` alltogether\*** and allow building both statically and dynamically linked in regular `pkgs`.

`pkgsStatic` has two basic problems:
1. We treat it as cross-compiling, but many compilers don't. They can't make a distinction between a host and a target that have the same arch, os and libc, and only differ in whether they compile static or not.
2. Some build systems are just not ready to work in an "all static" environment. They try to build dynamic executables at `configure` time to check for available libraries, which just fails badly in `pkgsStatic` on some platforms (for example on FreeBSD right now). The fact that it works on Linux is mostly an accident (see recent discussion upthread).

In some more concrete terms, getting rid of `pkgsStatic` would solve the following / make them easier to solve:
- #275304, which is broken for 1,5 years now. This was also what started this issue, but apparently we were just lucky to have it working for a bit of time. A clean fix is not in sight, see discussion in #383165.
- #408710, where some odd workarounds have to be used for the Rust compiler to work properly in `pkgsStatic`.
- #400351 - to move `pkgsStatic` to a variant, we need to get rid of in-tree usage of it. Its use is widespread, though - which indicates that this should not be a separate package set / variant, but a core feature.
- #341780 which is one of these cases of using `pkgsStatic` inside `pkgs`.
- #103290 shows one problem with `pkgsStatic`: It's not explicitly maintained and regressions are constantly happening. That's also because we don't build it in hydra. But: building static libraries along the shared ones by default and just flipping a switch to link the final executable statically (or maybe even provide it in a separate output all the time) will use *vastly* fewer resources than building all of `pkgsStatic` separately.
- #380342 and its failed predecessors, which were mainly targeted at solving the problem of using `pkgsStatic` for cross-compilation and such.

There's likely a lot more of these, that I just don't know about, yet.

The [main concern](https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-492891308) about doing this seems to be:

> My main concern with building both dynamic and static is that build systems will get messed up when they see both. They might try to use the wrong one and do the wrong thing.

I'd argue that build systems in general work much better with both dynamic and static options available, compared to the "all static environment" that we have. That's what experience with `pkgsStatic` has shown us, I would say.

---

\* We could still keep `pkgsStatic` as a variant or re-implement it as such on top of the core package set, though.
