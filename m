From: "newskooler" <newskooler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot find `~/.config/nixpkgs/config.nix` by following the documentation in `python.section.md`
Date: Wed, 06 May 2020 13:10:45 +0000
Message-ID: <87094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87094
X-GitHub-Login: newskooler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am trying to follow the documentation for Python as described here:
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md
however, after I run `nix-env -if build.nix` I do not understand what does it mean that

> Environment defined in `~/.config/nixpkgs/config.nix`

Such file does not exist in my system.

**To Reproduce**
Steps to reproduce the behavior:
1. Create a file, e.g. `build.nix`, with the following expression:
```
with import <nixpkgs> {};

python35.withPackages (ps: with ps; [ numpy toolz ])
```
2. and install it in your profile with: `nix-env -if build.nix`

**Expected behavior**
I am not sure what I expect, since I am following the guide and trying to learn.
I guess if since the guide says:

> Environment defined in `~/.config/nixpkgs/config.nix`

I expect to see such as file defining some environment.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-66-generic, Ubuntu, 18.04.3 LTS (Bionic Beaver)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixpkgs-20.09pre221814.10100a97c89"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
P.S. Any lead that can help me solve this issue would be appreciated (thing to read, etc). I already read the Nix Manual and other python related pages. My end goal is to lean how to build a python environment with some packages inside it via nix. Then to enter ("switch on") that environment and work from it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87094
