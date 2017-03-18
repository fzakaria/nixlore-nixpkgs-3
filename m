From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "nix-shell -p pythonPackages.setuptools" not working
Date: Sat, 18 Mar 2017 14:21:02 +0000
Message-ID: <24011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24011
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```nix-shell -p pythonPackages.setuptools``` doesn't create an environment where "setuptools" can be imported.

### Steps to reproduce
```
$ NIX_PATH=nixpkgs=$PWD nix-shell -p pythonPackages.setuptools --run "python -c 'import setuptools'"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ImportError: No module named setuptools
```
However, if I replace ```pythonPackages.setuptools``` above with something random like ```pythonPackages.mechanize```, the "import setuptools" statement runs just fine!

## Technical details

* System: NixOS
* Nix version: 1.11.7
* Nixpkgs version: 17.09.git.beb3493 (master as of today). Also happens on release-16.09 branch.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24011
