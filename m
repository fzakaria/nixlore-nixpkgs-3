From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python36: Problem using Pillow
Date: Fri, 07 Sep 2018 12:44:49 +0000
Message-ID: <46314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46314
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Possibly, I'm doing something wrong, but the `PIL` module cannot be found. I tried this in a larger nix  shell expression I've been using without issue for other projects, but when adding Pillow it doesn't work. I've added a more minimal reproduction below.

### Steps to reproduce
```
$ nix-shell -p 'python36.withPackages (pillow: [pillow])'                                                                                                                                                                                         [nix-shell:~/workspace/pyxel]$ python
Python 3.6.6 (default, Jun 27 2018, 05:47:41) 
[GCC 7.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from PIL import Image
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ModuleNotFoundError: No module named 'PIL'
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-33-generic, Ubuntu, 18.04 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(brandon): `"nixos-18.09pre147850.2428f5dda13, nixpkgs-18.09pre147700.03e47c388ac"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/brandon/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46314
