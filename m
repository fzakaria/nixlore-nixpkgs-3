From: "pjan" <pjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] adds tmuxPlugins
Date: Sun, 11 Mar 2018 08:57:48 +0000
Message-ID: <36790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36790
X-GitHub-Login: pjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Similar as the plugins for vim, but now for tmux.

How to use:
They can be loaded by installing the pkg, as well as adding a line in the tmux config like this:
```
run-shell ${tmuxPlugins.sessionist.rtp}
```
or, if you have a set of plugins (e.g.: `plugins = with tmuxPlugins; [ sessionist yank ];`):
```
${lib.concatStrings (map (x: "run-shell ${x.rtp}\n") plugins)}
```
I plan on adding the latter in the tmux modules for both `nixos` and `nix-darwin` once this gets merged in follow-up PRs.

ps: I didn't add myself to the contributor/maintainer list yet. I'm not sure when that becomes needed or appropriate.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36790
base-commit: 370e01accea27172cbfaa2ba5a38f26737a17dd3
