From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 07 Apr 2022 17:52:00 +0000
Message-ID: <43795.c1092029035@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-1092029035
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a good opportunity to note some recent movement in upstream nixpkgs:

* https://github.com/NixOS/nixpkgs/pull/162374
  * Solves common problems with a lack of -a cross compiled haddock in cross-compiled Haskell derivations
  * Enables `-fexternal-dynamic-refs` and relocatable static libraries for `pkgsStatic`
  * Defaults `haskellPackages` to `native-bignum`
* https://github.com/NixOS/nixpkgs/pull/166781(fixes cross with pkg-config)
* https://github.com/NixOS/nixpkgs/pull/166548 (fixes musl based `ghcWithPackages`)

This is quite a step in nixpkgs, as it is now possible to compile non-trivial applications like `niv` fully statically using `pkgsStatic` (after disabling separate bin outputs which cause trouble with `Paths_` outputs). Template Haskell appears to work, although it will fail as soon as loading system libraries via TH becomes necessary — this includes GMP which is why the `integer-gmp` backend is not very useful.

The implementation and investigation was done by @rnhmjoj, thank you!
