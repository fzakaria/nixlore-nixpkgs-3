From: "jglukasik" <jglukasik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ipfs-cluster: init at v0.5.0
Date: Thu, 30 Aug 2018 21:45:40 +0000
Message-ID: <45818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45818
X-GitHub-Login: jglukasik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I've been using the [ipfs-cluster](https://cluster.ipfs.io) recently, but there was no nixpkg to build it. This adds the ipfs-cluster nixpkg (which includes the `ipfs-cluster-service` and `ipfs-cluster-ctl` binaries).

Longer term, it might be nice to add some of the ipfs-cluster-service functionality to the ipfs NixOS service itself, but I'll until I have more experience using ipfs-cluster to tackle that.

There was only one complication. The ipfs-cluster repo keeps the go imports in the "github.com/" format, but when the GX package manager (called by `fetchgx`) gets the packages, it stores them in the `src/` directory by their IPFS hash in "gx/ipfs". I added a `preBuild` step to rewrite these paths using the `gx-go` utility.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45818
base-commit: 94f71d800db2ef7afb9fc8dad9e9aa503bfa2941
