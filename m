From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sd-image-aarch64: use default (LTS) kernel
Date: Wed, 26 Dec 2018 00:42:52 +0000
Message-ID: <52886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52886
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A follow-up to #52863 and https://github.com/NixOS/nixpkgs/pull/52721#issuecomment-449833856.

With this merged, please only paired with #52863 (so no sd-image with a regressed kernel gets built), this will fix the current issue holding back channel updates.

This uses the same kernel as it does for `iso-image`, the default kernel, usually the most recent LTS. This also adds a new attribute on `release.nix` `sd_image_new_kernel` which is like `iso_minimal_new_kernel`.

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - ⬜ macOS
   - ⬜ other Linux distributions
- ✔️ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ✔️ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ⬜ Tested execution of all binary files (usually in `./result/bin/`)
- ⬜ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Assured whether relevant documentation is up to date
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Do note that `sd_image_new_kernel` currently doesn't build, for the same reason `sd_image` currently doesn't. When the `zfs` issues for Linux 4.20 will be fixed, it should be fixed as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52886
base-commit: 483b87ba090b8db10b92fb908c48eb530c15245f
