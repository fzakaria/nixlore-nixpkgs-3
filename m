From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Non broken fetchcargo
Date: Sat, 08 Sep 2018 12:40:19 +0000
Message-ID: <46362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This builds on the work of @erictapen https://github.com/NixOS/nixpkgs/pull/45889
In this comment https://github.com/NixOS/nixpkgs/pull/45889#issuecomment-418708320 @Mic92 suggested the output of cargo vendor (which is not guaranteed to be stable by upstream) be filtered/normalised to ensure we get a fixed output derivation, somewhat like fetchpatch does.
This is an attempt at implementing it.

What is normalized:
- order of key/value pairs
- spacing
- which quotes are used
- the vendoring directory name

what is not normalised
- the content of the toml (for example trailing / at the end or urls or which keys appear). Given the current state of cargo vendor, the set of keys which appear is deterministic https://github.com/alexcrichton/cargo-vendor/blob/master/src/main.rs#L48-L67 so I imagine this is fine.

fixes https://github.com/NixOS/nixpkgs/issues/41518

###### Things done

Tested that nix-du can build with `useRealVendorConfig = true` and that I can build the updated habitat
from this PR https://github.com/NixOS/nixpkgs/pull/46138 without the cargo config hack they are forced to use.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` (nothing changes)
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46362
base-commit: cb8fb7e71ba7b99321156027934cc96fdf0f0ad7
