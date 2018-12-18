From: "pablode" <pablode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/oh-my-zsh: fix wrong manual information
Date: Tue, 18 Dec 2018 14:11:30 +0000
Message-ID: <52485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52485
X-GitHub-Login: pablode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The manual still refers to 'programs.ohMyZsh' although it should be 'programs.zsh.ohMyZsh' [\[1\]](https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/programs/zsh) [\[2\]](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/zsh/oh-my-zsh.nix#L33).
We change this, because we want to provide correct information to users reading the manual. 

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
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52485
base-commit: fb227af6a079b5ec70e9996237d62850bdb59364
