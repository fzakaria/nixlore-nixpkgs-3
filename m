From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Rosie init at unstable 2020-01-11
Date: Wed, 15 Jan 2020 17:21:11 +0000
Message-ID: <77777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77777
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Packages request #73921. A supercharged alternative to regular expressions (regex), matching patterns against any input text.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

# Notes
- Currently Rosie uses its own Lua, so I don't use luaPackages.callPackage (see https://gitlab.com/rosie-pattern-language/rosie/issues/111)
- Using unstable branch currently, as it contains some fixes for Nix packaging (as a result of previously mentioned gitlab issue).
- Not using fetchFromGitLab but fetchgit as we need to fetch the submodules
- Editor plugins have some bugs:
  - Emacs requires `(require 'rpl-mode)` before being able to `M-x rpl-mode`
  - Not sure how/where vim plugins should be installed, I tried to replicate something like `vimPlugins.syntastic` in the output directory but couldn't get it to auto-load using `vim_configurable.customize` (neovim picks up package from `~/.nix-profile/share/nvim/site` when `nix-env -i`'d)

(It pleases me that this is pull request 77777, just because it's the same digits.)

Edit: fixes #73921

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77777
base-commit: 281e3a3c2360d1058769b8eaa286eb16a3f94f56
