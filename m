From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualbox: fix pci_get_bus_and_slot removed in kernel 4.17
Date: Fri, 04 May 2018 21:56:07 +0000
Message-ID: <39989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39989
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`pci_get_bus_and_slot` function has been [removed](https://github.com/torvalds/linux/commit/db7a726ea8a26ae1e418f9e08845d64cbc079480) in kernel 4.17 and `virtualbox` doesn't build with that kernel.
Patched virtualbox to use `pci_get_domain_bus_and_slot` if kernel >=4.17.0.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39989
base-commit: 34a71a80b8fb74cb07b7239845a667172e0d374f
