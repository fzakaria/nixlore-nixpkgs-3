From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "zsh: move setEnvironment stuff to zprofile"
Date: Sat, 19 May 2018 08:24:08 +0000
Message-ID: <40759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40759
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 77a6cbb1c1feeb6b6424d35319ac6226c780b34a.

###### Motivation for this change

Start of non-interactive, non-login shells (e.g. directly executing commands via ssh) is broken due to missing `$PATH`.

`cfg.shellInit` and `cfge.shellInit` need `$PATH`, too:

> /etc/zshenv:10: command not found: mkdir
> /etc/zshenv:11: command not found: stat
> /etc/zshenv:11: command not found: id
> /etc/zshenv:32: command not found: mkdir
> /etc/zshenv:33: command not found: stat
> /etc/zshenv:33: command not found: id

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40759
base-commit: 301072dc271edc84f722e1bac508f4ed0d4700d3
