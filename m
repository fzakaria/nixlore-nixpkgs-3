From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cli-visualizer: fix
Date: Fri, 13 Oct 2017 12:54:42 +0000
Message-ID: <30388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30388
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
cli-visualizer hasn't been working (at least for me with pulseaudio backend) since #28334. Downgrading to ncurses5 at least made it work somehow. There are still some weird artifacts though, with konsole, alacritty and maybe others, but not termite and probably xterm. The issue is the same as https://github.com/dpayne/cli-visualizer/issues/62. Wrapping the binary with TERM set to either `xterm-termite` or `rxvt-256color` solves the issue for now (the latter of which I used here). See [this comment](https://github.com/dpayne/cli-visualizer/issues/62#issuecomment-330738075).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30388
base-commit: ea1a925a95493e5e3122f0bb714d7b5f1392265a
