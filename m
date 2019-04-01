From: "Meptl" <Meptl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pytest-rerunfailures: 6.0 -> 7.0
Date: Mon, 01 Apr 2019 20:27:59 +0000
Message-ID: <58710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58710
X-GitHub-Login: Meptl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Failing hydra build for 19.03. Figured I'd update to the package in the process.
Python3: https://hydra.nixos.org/build/90113585
Python2: https://hydra.nixos.org/build/90308802

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Tests
 * nix-build -A pytest-rerunfailures
 * (Looks to be the only expression to use this package) nix-build -A tmuxp
Click to see nix-shell testing
shell.nix (Also modify for python2)
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation rec {
  name = "xonsh";
  buildInputs = with pkgs; [
    tmuxp
    python3Packages.pytest
    python3Packages.pytest-rerunfailures
  ];
}
```
test_rerun.py
```python
import pytest
import time

def test_foo():
    assert int(time.time()) % 10 in (1)
```
```
nix-shell --pure -I nixpkgs=/path/to/nixpkgs 
pytest --reruns 10 --reruns-delay 1
tmuxp --version  # I don't know how to use tmuxp
tmuxp --help
```
##### Additional Notes
https://pypi.org/project/pytest-rerunfailures/#id1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58710
base-commit: ca09fff87e44eac27f963eff10f03c3031ee481f
