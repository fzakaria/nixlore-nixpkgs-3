From: "urkud" <urkud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] inkscape: use latest poppler, use gtkspell2, drop `-fpermissive`
Date: Fri, 01 Nov 2019 22:28:05 +0000
Message-ID: <72491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72491
X-GitHub-Login: urkud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `inkscape-0.9.4` builds with the latest poppler and
without the `-fpermissive` workaround.

###### Motivation for this change

Cleanup.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @7c6f434c (added `-fpermissive` and `poppler = poppler_0_61`); no `meta.maintainer`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72491
base-commit: a977c039a190db9a7a7ee1cecda4331752cc614e
