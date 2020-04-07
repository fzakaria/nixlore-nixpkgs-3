From: "ch1bo" <ch1bo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zsh-syntax-highlighting: add -share script
Date: Tue, 07 Apr 2020 16:41:54 +0000
Message-ID: <84627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84627
X-GitHub-Login: ch1bo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a `zsh-syntax-highlighting-share` helper and update documentation
for [Interactive shell helpers]
(https://nixos.org/nixpkgs/manual/#sec-shell-helpers)

###### Motivation for this change
Use the zsh plugin `zsh-synstax-highlighting` from nixpkgs in dotfiles like documented (https://nixos.org/nixpkgs/manual/#sec-shell-helpers), i.e.
```
source "$(zsh-syntax-highlighting-share)/zsh-syntax-highlighting.zsh"
```
instead of something like
```
source "$(nix-build -Q '<nixpkgs>' -A zsh-syntax-highlighting)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84627
base-commit: eb036df54a553437e1406da6d35632911e32a6df
