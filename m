From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: powerline commands fail due to a missing module
Date: Fri, 04 Nov 2016 18:21:52 +0000
Message-ID: <20167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20167
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have installed powerline but all commands I tried (powerline-config, powerline-daemon) show an error message:
```
$ powerline-config bash setup
Traceback (most recent call last):
  File "/nix/store/fqilwb46il7f15s2a8wslpcj05mny12z-python2.7-powerline-2.1.4/bin/.powerline-config-wrapped", line 12, in <module>
    from powerline.commands.config import get_argparser
ImportError: No module named commands.config
```
### Steps to reproduce
```
nix-env -iA nixpkgs.python27Packages.powerline
powerline-config bash setup
```
## Technical details

* System:
```
$ lsb_release -a
LSB Version:    :base-4.0-amd64:base-4.0-noarch:core-4.0-amd64:core-4.0-noarch:graphics-4.0-amd64:graphics-4.0-noarch:printing-4.0-amd64:printing-4.0-noarch
Distributor ID: RedHatEnterpriseServer
Description:    Red Hat Enterprise Linux Server release 6.8 (Santiago)
Release:        6.8
Codename:       Santiago
```
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: "16.09pre90254.6b20d5b"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20167
