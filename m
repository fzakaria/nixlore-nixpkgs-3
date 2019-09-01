From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sd-image: don't use installer.cloneConfig option that is not imported
Date: Sun, 01 Sep 2019 19:06:20 +0000
Message-ID: <67895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67895
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

`sd-image.nix` does not import `clone-config.nix`, so the `installer.cloneConfig` option does not exist when `sd-image.nix` is imported on its own. The ability to do that is very useful for creating SD images for arbitrary NixOS configurations, rather than a generic installer image. Here is how I use this capability: https://github.com/lopsided98/nixos-config/blob/master/modules/local/machine/raspberry-pi.nix

In the future, we might want to create a `installer-sd-image.nix` that imports `installation-device.nix` and sets `cloneConfig`, but for now I just moved the `cloneConfig` setting to each SD image module.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @flokli @samueldr

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67895
base-commit: 80bda4933272f7e244dc9702f39d18433988cdd0
