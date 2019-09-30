From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix certain desktop managers building together
Date: Mon, 30 Sep 2019 00:18:20 +0000
Message-ID: <70041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70041
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes #69208

Thanks @Infinisil for being my rubber duck, turns out the `basePackages` internal option is void.

The only other error is
```
error: The unique option `services.gvfs.package' is defined multiple times, in:
 - /alt/nixpkgs-channels/nixos/modules/services/x11/desktop-managers/lxqt.nix
 - /alt/nixpkgs-channels/nixos/modules/services/x11/desktop-managers/xfce4-14.nix.
```
The is because we have these definitions:
```
# for xfce4-14
services.gvfs.package = pkgs.xfce.gvfs;

# for lxqt
services.gvfs.package = pkgs.gvfs;
```
In this case, I think it would make sense for `pkgs.gvfs` definition to win.
The xfce version just isn't built with samba, which TBH could be a defunct config at this point.

I'm in favor of backporting, this probably could have broken someone's multi-de setup.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70041
base-commit: a9a21e5613d46c5a8d6753b04bfa7a93d41e4580
