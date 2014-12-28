From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build GHC without GMP integer library
Date: Sun, 28 Dec 2014 21:15:09 +0000
Message-ID: <5493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5493
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't find a way to build/install [GHC without GMP](https://ghc.haskell.org/trac/ghc/wiki/Commentary/Libraries/Integer) with current `nixpkgs`. It boils down to adding `INTEGER_LIBRARY = integer-simple` in the `build.mk` file.

I'm willing to contribute, if this is indeed missing, but given that the haskell-related derivations are organized in a specific and well-thought manner, I figured I should ask for pointers before naively stepping in the wrong direction.

At first glance, I would do the following:
- patch `development/compilers/ghc/X.Y.Z.nix` derivations to accept a new `useIntegerSimple` flag as input;
- use the `extraArgs` of `packagesFun` (from `haskell-defaults.nix`) to forward this flag if needed.

What do you think ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5493
