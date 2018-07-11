From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ghc: support musl-native!
Date: Wed, 11 Jul 2018 16:37:26 +0000
Message-ID: <43369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43369
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

\o/

Examples: `pkgsMusl.bench` (=`pkgsMusl.haskellPackages.bench`),
`pkgsMusl.shellcheck`, ...

This makes it possible to:

* use haskell when using musl as (system) libc
* easily build haskell packages against musl,
  and avoids the need for cross-compilation and
  potential issues that entails.

Many packages now build and seem to work,
although a few do not and have not been investigated.
The failures I did look at appear to be the sort that
are rather plausibly caused by using musl vs glibc.

(details in date/timezone, string formatting, locale usage, etc.)

-----

For anyone interested in testing this, consider using the 'allvm' cachix to save time,
it has a number of GHC variants and ghc843 packages available.

Oh and any needed dependencies not available on cachix.nixos.org,
not sure how signiicant this is (but I believe includes LLVM at least).

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43369
base-commit: b4d9f481f526382e4808e1a83255cc7bbebc52a1
