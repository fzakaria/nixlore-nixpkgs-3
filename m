From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] WIP: Add frakti to run kubernetes pods in KVM
Date: Wed, 18 Jan 2017 10:51:33 +0000
Message-ID: <21966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21966
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`Frakti` uses `hyperd` to start the different containers that live in one pod in a KVM vm.
This offers better isolation.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

- [x] package frakti
- [x] package hyperd
- [ ] make hyperd service work
  - [ ] make `mkfs.ext4` available in path to the daemon.
  - [ ] write nixos test for hyperd
- [ ] make frakti service work
- [ ] write nixos test for frakti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21966
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
