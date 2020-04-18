From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lektor: fix "ImportError: No module named pkg_resources"
Date: Sat, 18 Apr 2020 01:19:11 +0000
Message-ID: <85472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85472
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Without this change, the `lektor` command fails with
```
Traceback (most recent call last):
  File "/nix/store/5m4zpcdvvg87yyhizqh0jg9b1q53qm9r-python3.7-lektor-3.1.3/bin/.lektor-wrapped", line 7, in <module>
    from lektor.cli import main
  File "/nix/store/3i5djvb74iwng1mmmcm059i3sdn0py0b-python3-3.7.5-env/lib/python3.7/site-packages/lektor/cli.py", line 8, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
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

Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  3 package built:
- python27Packages.lektor
  - python37Packages.lektor
  - python38Packages.lektor

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85472
base-commit: 4b0b23db77d9a40f5e13a495819fc82182b9a460
