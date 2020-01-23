From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimUtils.vimrcFile: fixes packpath order
Date: Thu, 23 Jan 2020 19:02:59 +0000
Message-ID: <78385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78385
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix `vimUtils.vimrcFile`'s packDir import order:
1. Currently the packDir's plugins are added in `rtp` after `$VIMRUNTIME`. This breaks a lot of plugins as most of them expect the pack that the plugin is in  to be loaded before `$VIMRUNTIME`.
2. Just adding `set packpath^=...` is not enough and rtp must also be prepended with the packDir's path. This's makes vim/neovim load plugins from packs in packDir in order specified by its placement in rtp (weird behavior but that's how it works).
3. With the changes in this PR `vim` and `neovim` will load the `packDir` in a similar manner as when placed in `.vim/` or `.config/neovim` and load order will be correct.

Fixes #39364

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78385
base-commit: 0df887dd7bb190127373c65d695f714f5200ba27
