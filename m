From: "ericnorris" <ericnorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Disable NS in emacs-nox
Date: Thu, 02 Jan 2020 17:15:34 +0000
Message-ID: <76830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76830
X-GitHub-Login: ericnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

When installing `emacs-nox` on `darwin`, the `withNS` flag ends up installing a windowed version of `emacs`. This pull request passes through `withNS = false;` so that `emacs-nox` behaves as you'd expect it on `darwin`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @lovek323 @peti @the-kenny @jwiegley

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76830
base-commit: c016cf0fce19d4dfe6803674b19ac7e7f673ae4f
