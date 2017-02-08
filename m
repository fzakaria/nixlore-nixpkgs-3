From: "samvher" <samvher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell sets $PYTHONPATH, normal environment does not
Date: Wed, 08 Feb 2017 09:54:03 +0000
Message-ID: <22548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22548
X-GitHub-Login: samvher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to install python with some packages, for use by a vim plugin (CoVim). This means I want that setup to be available in my regular shell. However, even though I can properly import all the packages in a python prompt, vim cannot access them because the `$PYTHONPATH` is not set. When I make the same packages available with nix-shell, it sets the `$PYTHONPATH` and everything works fine.

Is there some way I can generate the `PYTHONPATH` in my regular environment?

### Steps to reproduce
I put this in python.nix:
```
with import <nixpkgs> {};
pkgs.python27.withPackages (ps: with ps; [ twisted argparse service-identity ])
```
and activated with `nix-env -if python.nix`. Running `import twisted` in python works fine, but loading CoVim gives an error. `echo $PYTHONPATH` shows the variable is empty.

If I run `nix-shell -p pythonPackages.twisted` and then `echo $PYTHONPATH` everything I need is there.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
NixOS version 16.09.1650.d2cd8a0 (Flounder)
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.6
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
16.09.1650.d2cd8a0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22548
