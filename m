From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python-setuptools update broke thefuck
Date: Thu, 14 Dec 2017 15:48:39 +0000
Message-ID: <32670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32670
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`thefuck` has failing tests.

### Steps to reproduce

`nix-shell -p thefuck`

## Technical details

Specifically, the tests seem to be failing because `pytest` is no longer available.

I traced back the issue to an update of `python-setuptools`, using `git bisect`:
```sh
git bisect start master master~1000
git bisect run nix-build . -A thefuck
```
output:
```
[...]
running nix-build . -A thefuck
/nix/store/p2c451zqs3hmws9zy8mn9lh6s46grrp0-python2.7-thefuck-3.18
70c189976809dfdcedee4a9a69558866c1ff95a1 is the first bad commit
commit 70c189976809dfdcedee4a9a69558866c1ff95a1
Author: Spencer Baugh <sbaugh@catern.com>
Date:   Fri Dec 1 20:46:51 2017 +0000

    python.pkgs.setuptools: 36.7.1 -> 38.2.3

:040000 040000 622ad61a4406340e01f426826bab09049f480d68 34783fbac88aa04423a537e06c72cd40ca28c997 M      pkgs
bisect run success
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.66, NixOS, 18.03pre121925.3eccd0b11d1 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre122666.afe9649210c"`
 - channels(synthetica): `"nixos-18.03pre119110.2ddcdcce26"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32670
