From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add terminus_font to installation isos' console.packages
Date: Mon, 06 Apr 2020 14:36:37 +0000
Message-ID: <84476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84476
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
On some modern HiDPI laptop displays (in particular, Apple's Retina displays), the default font is absolutely tiny due to the high DPI. This adds `pkgs.terminus_font` to `console.packages` in `installation-cd-base.nix` to make more font sizes of the default Terminus font available.

###### Things done

Built using `nix build -f nixos/release.nix iso_image_new_kernel.x86_64-linux`.

**Note**: I have tested the changes on nixpkgs-channels:nixos-20.03 (specifically, 0bb35152be89) instead of master not to have to compile the entire Linux kernel.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] ~~Tested execution of all binary files (usually in `./result/bin/`)~~ (N/A)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
   - Closure size increased by ~2.1 MiB
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84476
base-commit: 924e5cdc556fe94103920a7d8fb8c7d1597e9391
