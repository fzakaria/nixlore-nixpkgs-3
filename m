From: "101100" <101100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] quodlibet: fix tests
Date: Thu, 16 Jan 2020 00:35:09 +0000
Message-ID: <77796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77796
X-GitHub-Login: 101100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Attempting to fix Quodlibet by building on the comments in #61219.
Fixes #53938

###### Things done

Steps performed:

- excluded the quality tests and removed extra inputs for those tests
- added `$XDG_ICON_DIRS` to `XDG_DATA_DIRS` as in done in `wrap-gapps-hook.sh`
- added `gdk-pixbuf` to `checkInputs`

I'm not sure on the syntax I used for adding `gdk-pixbuf`.  It feels awkward; perhaps there is a better way to make that change?

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77796
base-commit: d77b68e48709887741a3ff61c568beb9699aaac8
