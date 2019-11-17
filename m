From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] numix-icon-theme-circle: Fix dangling symlinks
Date: Sun, 17 Nov 2019 11:37:25 +0000
Message-ID: <73549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73549
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The panel folders in icon themes, e.g. `share/icons/Numix-Circle-Light/16/panel` are symlinks to the base theme. E.g. to `../../Numix-Light/16/panel`.
The path it should resolve to is `/run/current-system/sw/share/icons/Numix-Light/16/panel`. However, as the real path is `/nix/store/41sz1f24wbfi0xjx5wpzdhb2b6yp3rlb-numix-icon-theme-circle-19.09.20/share/icons/Numix-Circle-Light/16/panel`, it resolves to `/nix/store/41sz1f24wbfi0xjx5wpzdhb2b6yp3rlb-numix-icon-theme-circle-19.09.20/share/icons/Numix-Light/16/panel` instead.
The right path would be `/nix/store/4fjgbp26h1xsqjf54jfhlyi9vir80571-numix-icon-theme-19.09.20/share/icons/Numix-Light/16/panel` from the `numix-icon-theme` package, not `numix-icon-theme-circle`.

###### Things done
Patch symlink paths to point to the absolute path of the `numix-icon-theme` package.
The link will be set to `realpath ${numix-icon-theme}/share/icons/Numix/16/../../Numix-Light/16/panel`.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @romildo

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73549
base-commit: a21cb752426a57888d8bc0ef957b45e7033177e7
