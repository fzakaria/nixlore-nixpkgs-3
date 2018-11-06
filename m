From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] vimPlugins: vim-go: make gocode, gocode-mod and keyify available to it
Date: Tue, 06 Nov 2018 06:16:43 +0000
Message-ID: <49815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49815
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a continuation of #49669, it seems that I have missed the gocode-gomod binary and I forgot to add gocode and go-tools to the vim-go path.

With regards to the `sed` change, initially, I patched [go#path#CheckBinPath()](https://github.com/fatih/vim-go/blob/5fffae94cbb45f3f5452fe423011729499f5389b/autoload/go/path.vim#L154) which is called anytime a binary is called. However, there's also [this call](https://github.com/fatih/vim-go/blob/5fffae94cbb45f3f5452fe423011729499f5389b/plugin/go.vim#L93) left unpached that can cause confusion if the user runs `:GoInstallBinaries` as it won't see the nix-store paths. In this PR, I decided to patch [go#config#BinPath()](https://github.com/fatih/vim-go/blob/5fffae94cbb45f3f5452fe423011729499f5389b/autoload/go/config.vim#L351-L353) which is called by any call out to a binary. As an added bonus, this patch patches the default go_bin_path, so a user can simply `let g:go_bin_path="..."` from the vimrc to override it.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49815
base-commit: 290dd06d1422fbac5c1439af6f55ddea3cb5f044
