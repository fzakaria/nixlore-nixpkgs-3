From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tasknc: update (0.8 -> 2017-05-15), fix, cleanup and man pages
Date: Fri, 02 Feb 2018 09:30:26 +0000
Message-ID: <34520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34520
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
tasknc has been broken for some reason for as long as I can remember, segfaulting at the start. man pages were not available either.

This commit updates tasknc to the most recent version which contains some fixes. Made the manpages work (also removes the makefile hack). Cleaned up dependencies (fixed the taskwarrior dependency, it's a runtime one. Also some nativeBuildInputs stuff). Apparently tasknc changed owners, so I got that changed too.

Ping @matthiasbeyer

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/34520
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
