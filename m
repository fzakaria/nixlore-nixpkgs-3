From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] awslogs: propagate setuptools
Date: Tue, 15 Oct 2019 09:51:10 +0000
Message-ID: <71172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71172
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

awslogs is broken:
```
Traceback (most recent call last):
  File "/nix/store/r8c43gkr0awz054n7fq6kq9ldfnzpq1l-awslogs-0.11.0/bin/.awslogs-wrapped", line 7, in <module>
    from awslogs.bin import main
  File "/nix/store/r8c43gkr0awz054n7fq6kq9ldfnzpq1l-awslogs-0.11.0/lib/python3.7/site-packages/awslogs/__init__.py", line 1, in <module>
    from ._version import __version__  # noqa
  File "/nix/store/r8c43gkr0awz054n7fq6kq9ldfnzpq1l-awslogs-0.11.0/lib/python3.7/site-packages/awslogs/_version.py", line 1, in <module>
    from pkg_resources import get_distribution
ModuleNotFoundError: No module named 'pkg_resources'
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @dbrock

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71172
base-commit: 8040e5c13b7dbf65c8fc9b55330ed96dc91175f1
