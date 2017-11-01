From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libmcs: 0.7.2 -> deprecated
Date: Wed, 01 Nov 2017 21:59:41 +0000
Message-ID: <31111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31111
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Part of #30636

The `libmcs` is deprecated upstream : homepage is dead and src URL is not available anymore.
That [GitHub legacy repo](https://github.com/atheme-legacy/libmcs) is just as dead.

From [an issue](https://github.com/atheme/libmowgli-2/issues/1) on a GitHub repo from the same organisation (Atheme) :

> libmcs is deprecated and is no longer used in any atheme releases or third-party releases that we know of (e.g. audacious quit using it a long time ago).

And indeed : both GTK and Qt versions of `audacious` don't need that build input anymore (tested).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31111
base-commit: 1c42c2f4181beb0f980e506ed20d23d81f92479d
