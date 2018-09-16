From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] vimPlugins: vim-plug, fixes and updates
Date: Sun, 16 Sep 2018 16:50:34 +0000
Message-ID: <46751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46751
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I was unable to make https://github.com/fatih/vim-go work using either the "native" plugin manager, or vam, hence I added a simple `vim-plug` implementation, which fixed the issue.
- Added `vim-plug` implementation of vim addon manager, accessible via `configure.plug`
- Fixed `Shougo` username being spelled with lower-case. See https://github.com/Shougo
- Updated some plugins along the way

Example usage can be seen [here](https://github.com/rvolosatovs/infrastructure/blob/e78db7855199278a2b01a230e55e8688799460d4/nixpkgs/neovim/default.nix#L46-L48)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46751
base-commit: 42f486703d09168dc907442eafb3ac8c2c818e65
