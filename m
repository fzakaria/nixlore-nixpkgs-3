From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix accelerate, updating to git versions
Date: Mon, 24 Jul 2017 17:12:27 +0000
Message-ID: <27617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27617
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request depends on https://github.com/NixOS/nixpkgs/pull/27615.

`haskellPackages.accelerate` and its related packages are broken - somehow we've
ended up with a split with `accelerate` (0.15.x) and `accelerate_1_0_0_0`. I don't really see
any reason to keep the old one around, but it's there at the moment.

These changes add functionality to pull the latest git versions of the
accelerate packages, which seems unfortunately necessary because the current
versions on hackage don't build against what we have packaged in NixOS.

Another change made is the addition of `callCabal2nixWithOpts`, which takes
a set of options --- currently, the only one is to pass the `--subpath` flag to
`cabal2nix` (the main accelerate repo contains multiple cabal packages each in
a different directory).

I also had to update `cuda`, and also reapply the same patches in
`configuration-nix` --- this is ugly, I'm sure there's a better way, but I don't
know it.

Open to suggestions, but this is what I concluded as the 'path of least effort'
to getting accelerate working again.

Packages that are broken without this pr are things like `accelerate-examples`, `accelerate-io` etc.

Please check what applies. Note that these are not hard requirements but mereley serve as information for reviewers.

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27617
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
