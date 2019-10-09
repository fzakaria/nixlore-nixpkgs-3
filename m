From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.slither-analyzer: add setuptools
Date: Wed, 09 Oct 2019 17:21:03 +0000
Message-ID: <70870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70870
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change
noticed it was broken while reviewing #70779

before:
```
slither --help
Traceback (most recent call last):
  File "/nix/store/avcqq2i4qxrq0q88lcfjcqwp5kwncsc0-python3.7-slither-analyzer-0.3.0/bin/.slither-wrapped", line 7, in <module>
    from slither.__main__ import main
  File "/nix/store/avcqq2i4qxrq0q88lcfjcqwp5kwncsc0-python3.7-slither-analyzer-0.3.0/lib/python3.7/site-packages/slither/__main__.py", line 12, in <module>
    from pkg_resources import iter_entry_points, require
ModuleNotFoundError: No module named 'pkg_resources'
```
after:
```
$ slither --help
usage: slither.py contract.sol [flag]

Slither

positional arguments:
....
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
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70870
base-commit: 67323040e3e37dbe44a8bba84a1215c804b17446
