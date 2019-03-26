From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vimPlugins.vim-stylish-haskell: Patch path to executable
Date: Tue, 26 Mar 2019 21:40:03 +0000
Message-ID: <58409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58409
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Closes https://github.com/NixOS/nixpkgs/issues/57099

As one would expect, this increases the closure size of `vimPlugins.vim-stylish-haskell` by a lot, from 3.1KB to 40.6MB, but this is worth it and makes sense.

Tested this by doing
```
$ cd /path/to/nixpkgs
$ nix-build -E 'with import ./. {}; neovim.override { configure = { packages.myVimPackage = with pkgs.vimPlugins; { start = [  vim-stylish-haskell ]; }; }; }'
$ export PATH=""
$ result/bin/nvim
```
Then opening a non-stylished Haskell file (such as https://github.com/mrkkrp/megaparsec/blob/master/Text/Megaparsec.hs) and hitting `:w` -> stylish does the styling.

Ping @lrworth

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58409
base-commit: bd11aadc2b67e457a1cd7c0a375cbda7e9fc505e
