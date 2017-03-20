From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypi2nix seems to be broken
Date: Mon, 20 Mar 2017 07:39:59 +0000
Message-ID: <24111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24111
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
./result/bin/pypi2nix -h
Traceback (most recent call last):
  File "/nix/store/rp9hdj02sibvvdryhpv7qz01yzah260n-pypi2nix-1.6.0/bin/.pypi2nix-wrapped", line 2, in <module>
    import pypi2nix.cli
  File "/nix/store/rp9hdj02sibvvdryhpv7qz01yzah260n-pypi2nix-1.6.0/pkgs/pypi2nix/cli.py", line 9, in <module>
    import pypi2nix.stage2
  File "/nix/store/rp9hdj02sibvvdryhpv7qz01yzah260n-pypi2nix-1.6.0/pkgs/pypi2nix/stage2.py", line 9, in <module>
    import pkg_resources
ImportError: No module named 'pkg_resources'
```
### Steps to reproduce
On master,
```
nix-build ./ -A  pypi2nix
./result/bin/pypi2nix -h
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
15.09.706.45128de

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24111
