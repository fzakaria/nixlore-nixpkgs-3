From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Thu, 18 Jul 2019 22:36:46 +0000
Message-ID: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Closes #63073
Closes #65041
Closes #67468

This depends on @tbenst 's https://github.com/NixOS/nixpkgs/pull/61347 (thank you!). See #63073 and this PR thread for more details.

Work can be previewed at [stites/pytorch-world](https://github.com/stites/pytorch-world). Building from source takes a long time, please check out the [hosted cachix binaries](https://pytorch-world.cachix.org/)

Changelog:
- updates to pytorch-1.2.0
- runs all tests except for `utils`
- adds a `cudaArchList` argument that allows users to test on the latest nvidia hardware without waiting for this package.
- adds mkl support to magma-2.5.0
- adds cuda support to openMPI
- adds openMPI support
- allows users to build NamedTensors
- allows users to get access to generated binaries from build process
- adds `.dev` output which gives top-level access to generated C/C++ code (libtorch).
- adds darwin support if `cudaSupport` is disabled.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65041
base-commit: 463eb7daffcb09d659643609edeee7f88f3887d8
