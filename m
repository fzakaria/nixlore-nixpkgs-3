From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python36Full does not provide pip while it says it does
Date: Tue, 04 Jul 2017 08:30:30 +0000
Message-ID: <27109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27109
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In NixOS, when I try to run `pip` and the program is not found, the following message is shown
```shell
$  pip
The program ‘pip’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.python27Packages.bootstrapped-pip
  nix-env -iA nixos.python27Packages.pip
  nix-env -iA nixos.python3
  nix-env -iA nixos.python33
  nix-env -iA nixos.python33Full
  nix-env -iA nixos.python34
  nix-env -iA nixos.python34Full
  nix-env -iA nixos.python35Packages.bootstrapped-pip
  nix-env -iA nixos.python36
  nix-env -iA nixos.python36Full
  nix-env -iA nixos.python3Full
```
even when `nixos.python36Full` is installed via `systemPackages` or `nix-env`.

In fact, the `bin` folder in the nix store for the `python36Full` package contains a broken symlink named `pip` that points to a non-existent `pip3` file:
```shell
$ nix-instantiate --eval '<nixpkgs>' -A python36Full.outPath
"/nix/store/103x241k4pvb950w5smy4lgq2nblxbs5-python3-3.6.1"
$ file /nix/store/103x241k4pvb950w5smy4lgq2nblxbs5-python3-3.6.1/bin/pip
/nix/store/103x241k4pvb950w5smy4lgq2nblxbs5-python3-3.6.1/bin/pip: broken symbolic link to /nix/store/103x241k4pvb950w5smy4lgq2nblxbs5-python3-3.6.1/bin/pip3
```
### Steps to reproduce

Install `nixos.python36Full` and check the `bin` directory.

## Technical details

* System: NixOS: `17.03.1449.2e983f14f6 (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.11`
* Nixpkgs version: `17.03.1449.2e983f14f6`
* Sandboxing enabled: `build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27109
