From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] system.requiredKernelConfig: packages contraints
Date: Thu, 14 Feb 2019 10:25:30 +0000
Message-ID: <55755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55755
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This lets packages define `meta.requiredKernelConfig` that is added to `system.requiredKernelConfig` when the package belongs to `environment.systemPackages`.
This checks if the package can work with the booted kernel.
(hopefully the check could be run against an arbitrary kernel).

The hope is to then add a knob that builds a kernel configuration satisfying the installed package constraints.

###### Motivation for this change
Long term goal is https://github.com/NixOS/nixpkgs/issues/41103. The intent with the PR is just to start with a smaller scope and concrete code. This is not the definite proposition but the main idea is visible and I hope to trigger some feedback.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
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
GitHub: https://github.com/NixOS/nixpkgs/pull/55755
base-commit: 18f6dbe6bee15102360cf1188f0eefb26ddbc37b
