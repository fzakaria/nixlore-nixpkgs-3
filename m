From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos aws: use in-kernel ixgbevf driver
Date: Thu, 04 Apr 2019 07:57:29 +0000
Message-ID: <58956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58956
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The ```ixgbevf``` driver is supposed to give better performance on AWS.

We currently carry version 4.3.4 which is broken with kernels >= 4.19.

The latest available version 4.5.2 works with kernels <= 4.20 but is broken with >= 5.0.

However, ixgbevf is already part of the upstream kernel and we build it as a module in the default config on NixOS so there really is no reason (AFAIK) to prefer the out-of-tree driver.

We don't have any instances running that use this driver as they all use ```ena``` so I don't have a way to properly test things. What I have tested is that it is now possible to run the latest kernel on AWS.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58956
base-commit: d956f2279b8ac02bd9e48cf2a09dcb66383ab6be
