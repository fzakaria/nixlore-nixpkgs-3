From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] light: support brightness control keys
Date: Thu, 02 May 2019 21:07:24 +0000
Message-ID: <60804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60804
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`light` is a great program for managing display brightness. This pull request maps the brightness control keys in keyboards to commands for `light`. There are a few reasons:

- Minimalistic desktop environments (e.g., i3) don't have built-in configuration for the keys. This configuration works for those without any need for configuration on the desktop/window manager side.

- As far as I understand, KDE/GNOME/etc do handle the brightness keys, but then the brightness keys don't work in non-X ttys. This configuration makes the buttons work also in non-X ttys.

- At least KDE has a "bug" that the brightness can be put to zero which causes the display to go totally black. In my opinion, the screen brightness shouldn't be allowed to go that low, because there are separate buttons/actions to turn on/off the display. So, this configuration uses a minimum brightness of 0.1 to avoid this issue.

This configuration is similar to `sound.mediaKeys`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60804
base-commit: cb57a83355ee93eb23c0c83981108434aff67421
