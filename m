From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keepassxc: 2.4.1 -> 2.4.3
Date: Tue, 13 Aug 2019 17:03:27 +0000
Message-ID: <66572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66572
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Patch update](https://github.com/keepassxreboot/keepassxc/blob/2.4.3/CHANGELOG). Probably needs backport to stable, I see data loss and security fixes in [the changelog](https://github.com/keepassxreboot/keepassxc/blob/2.4.3/CHANGELOG).
edit: stable is still on 2.3 though

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @jonafato

The darwin patch didn't apply anymore due to minor changes and offsets, so I manually applied and regenerated it. It may need testing on darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66572
base-commit: cb8f4b05523f70d6fb9ae2f4d5c8f66e3894babd
