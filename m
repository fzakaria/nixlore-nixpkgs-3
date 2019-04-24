From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tmuxPlugins.vim-tmux-navigator: fix runtimepath
Date: Wed, 24 Apr 2019 15:12:46 +0000
Message-ID: <60165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60165
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was using home-manager to manage my tmux configuration when I noticed that the vim-tmux-navigator plugin didn't seem to work.

After some investigation, I found that the generated runtimepath for the vim-tmux-navigator plugin was broken:
```
$ nix repl
Welcome to Nix version 2.2.2. Type :? for help.

nix-repl> :l <nixpkgs>
Added 10237 variables.

nix-repl> pkgs.tmuxPlugins.vim-tmux-navigator.rtp
"/nix/store/kad7bgna5f6halc84xc793y9c8602iy2-tmuxplugin-vim-tmux-navigator/share/tmux-plugins/vim-tmux-navigator/vim_tmux_navigator.tmux"
```
This file doesn't exist, but `/nix/store/kad7bgna5f6halc84xc793y9c8602iy2-tmuxplugin-vim-tmux-navigator/share/tmux-plugins/vim-tmux-navigator/vim-tmux-navigator.tmux` does. <s>I tracked down the culprit, which was a call to `builtins.replaceStrings` changing the `-` for `_` and removed it; I have no idea why it's there. Perhaps @kalbasit can explain?</s> I added a `rtpFilePath` for vim-tmux-navigator to fix this.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60165
base-commit: a08252919a0c4c2b69bbb7c735e1990cb490956c
