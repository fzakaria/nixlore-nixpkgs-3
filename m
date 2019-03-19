From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: Enable AMD's amdkfd kernel driver in >= 4.20
Date: Tue, 19 Mar 2019 02:28:49 +0000
Message-ID: <57885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57885
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `amdkfd` driver was built (and loaded when support was detected)
without explicit configuration in kernels 4.17-4.19, but not in newer
kernels.

###### Motivation for this change

This enables the [https://github.com/nixos-rocm/nixos-rocm](nixos-rocm) packaging of AMD's ROCm software stack (GPGPU programming with the CUDA-like `hip` compiler and `opencl`) to run with an upstream kernel >= 4.20.

The `nixos-rocm` packaging has existed for some time, beginning with custom AMD kernels that incorporated the necessary drivers, then shifting to a focus on upstream kernels with 4.17. [Here is the Issue](https://github.com/nixos-rocm/nixos-rocm/issues/13) where the need for this patch was discovered.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57885
base-commit: e4c9a026c19933c718559b881d5292fe0e00ab1d
