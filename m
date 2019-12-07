From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: fix amdgpu memory mapping with kernel >= 5.3
Date: Sat, 07 Dec 2019 21:58:59 +0000
Message-ID: <75176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75176
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These configuration options are needed for the ROCm GPU compute stack
on kernels >= 5.3.

I first [discovered](https://github.com/RadeonOpenCompute/ROCm/issues/906#issuecomment-543397014) the need for these kernel options some time ago (probably when moving my main dev machine to kernel 5.3), and they were recently [rediscovered](https://github.com/nixos-rocm/nixos-rocm/issues/23#issuecomment-562771154) by another nixos-rocm user. Without them, ROCm software quickly crashes when attempting to communicate with the GPU.

FWIW, these options are all enabled in the default [Arch kernel configuration](https://git.archlinux.org/svntogit/packages.git/tree/trunk/config?h=packages/linux), afaict.

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75176
base-commit: 7b3cf4c4e3bf78800e4e7c8e52a865db56d0310e
