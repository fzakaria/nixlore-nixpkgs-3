From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python2.7-pylint-1.7.1: cannot find configparser
Date: Wed, 21 Jun 2017 13:20:13 +0000
Message-ID: <26745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26745
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
pylint for Python 2 requires the Python-module configparser, which is not included in Python 2, but available as separate package. But even if the configparser-package is installed, pylint does not find it.

So, please add a dependency from python27Packages.pylint to probably python27Packages.configparser and make python27Packages.pylint find the configparser-module.

### Steps to reproduce

- install python27Packages.pylint
- $ which pylint
  /home/user/.nix-profile/bin/pylint
- $ pylint
  Traceback (most recent call last):
  ...
  ImportError: No module named configparser

## Technical details

* pylint version: python2.7-pylint-1.7.1
* System: Debian GNU/Linux 8.8 (jessie)
* Nix version: nix-env (Nix) 1.11.11

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26745
