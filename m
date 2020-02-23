From: "haskelious" <haskelious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rainloop: 1.13.0 -> 1.14.0
Date: Sun, 23 Feb 2020 20:44:15 +0000
Message-ID: <80910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80910
X-GitHub-Login: haskelious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update version
- change mechanism to set the data folder outside the nix store

###### Motivation for this change
Update rainloop to latest available version, and also fix a problem on NixOS where the application would not work by simply creating a symlink for the `<derivation>/data` folder, as rainloop will complain the data directory is not writable.

The better way to set a data folder outside the rainloop folder is by creating a short `include.php` that is used as an override to data location (reference: https://github.com/RainLoop/rainloop-webmail/blob/master/_include.php).

The new location for the `data` folder will have to be created separately (e.g. through a module in NixOS or otherwise) with write access to the user under which the PHP scripts are executed.

Note that on NixOS, setting the rainloop data path under `/etc` will also cause errors, hence the change of the default to `/var/lib/rainloop`

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80910
base-commit: b07eb540480ece33e44ddc97d1c072138bac082f
