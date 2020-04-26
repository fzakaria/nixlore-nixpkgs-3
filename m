From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] linux_*_hardened: refactor update script
Date: Sun, 26 Apr 2020 19:11:24 +0000
Message-ID: <86074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86074
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Successor to #86034, plus more refactoring, sans the updates.

Passes `mypy --strict` with https://github.com/PyGithub/PyGithub/pull/1489:
```
emily@renko ~/s/nixpkgs (refactor-linux-hardened-update-script)> 
nix-shell -I nixpkgs=. -p "python38.withPackages (ps: [(ps.PyGithub.overrideAttrs (_: {src=/home/emily/src/PyGithub;})) ps.mypy])" --run "mypy --strict pkgs/os-specific/linux/kernel/hardened/update.py"
Success: no issues found in 1 source file
```
and successfully recreates `hardened/patches.json` from scratch locally.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86074
base-commit: 50684f118ab83034bd027e026052ac8db1be6ab1
