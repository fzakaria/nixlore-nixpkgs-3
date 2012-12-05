From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/47] python pureness, cleanup, and enable pth loaders (setuptoolsSite, recursivePthLoader)
Date: Wed, 05 Dec 2012 10:59:12 +0000
Message-ID: <206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request targets changes discussed at and supersedes https://github.com/NixOS/nixpkgs/pull/185:
- always-unzip eggs 
- make installCommand easily overridable for circular dependencies
- make distutils offline during installation, provide this offlineDistutils for optional later usage

beyond that a summary of changes:
- cleanup of python packages: enable more tests, some updates, switch more packages to buildPythonPackage
- pdb available as bin/pdb and bin/pdb2.7|6
- preserve easy_install.pth file to enable nix' runtime dependency detection and make them available to be used with a pth loader (see next two)
- remove colliding site.py files, packaged separately instead setuptoolsSite
- recursive pth loader as optional replacement for setuptools' site.py
- create pth file for propagated build inputs
- pil and pycrypto now for python2.6 and python2.7
- checkPhase after installPhase for python modules to test properly installed modules

Hydra builts a [python-rework](http://hydra.nixos.org/jobset/nixpkgs/python-rework) jobset. It uses the [python branch](https://github.com/chaoflow/nixpkgs/tree/python) which is this python-merge branch + hydra-specific patches.

The 273 failing builts also fail in master and are not python related.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/206
base-commit: f2ca98c0981e01c7b7b4aa9d0046ec7d9148d177
