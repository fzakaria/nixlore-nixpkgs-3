From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFromGitlab results in 404 for at least shrinkpath.el when trying to build doom-modeline
Date: Sun, 25 Aug 2019 11:12:20 +0000
Message-ID: <67434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67434
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If I try to build doom-modeline for emacs it can't find shrinkpath.el with 404.

**To Reproduce**

nix-build this file:
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.emacsWithPackages (epkgs:
    (with epkgs.melpaStablePackages; [
	doom-modeline
    ])
)
```
**Expected behavior**
It builds

**Additional context**
Looking at the resulting derivation it seems that the generated url from fetchFromGitlab is wrong:
https://gitlab.com/api/v4/projects/bennya%2Fshrink-path.el/repository/archive.tar.gz?sha=a94c80743280fe317cf56cd4d4cd6385ce9e3dfb

This does work however:
https://gitlab.com/bennya/shrink-path.el/repository/archive.tar.gz?sha=a94c80743280fe317cf56cd4d4cd6385ce9e3dfb

Is the fetcher broken? (https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgitlab/default.nix)
Or is the generated derivation broken?

Possibly related: https://github.com/NixOS/nixpkgs/issues/65796

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.118, NixOS, 19.03.173135.58b68770692 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2574.a7e559a5504, nixos-18.09-18.09, nixos-19.03-19.03.173135.58b68770692"`
 - channels(jappie): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67434
