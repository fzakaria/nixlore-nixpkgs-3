From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nethack cannot open file perm
Date: Tue, 19 Jun 2018 20:19:26 +0000
Message-ID: <42272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42272
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When starting nethack, I'm greeted by:

```
NetHack, Copyright 1985-2015
         By Stichting Mathematisch Centrum and M. Stephenson.
         Version 3.6.0 Unix, built Apr  8 16:04:14 2018.
         See license for details.
Cannot open file perm. This is a program bug.
Waiting for release of fcntl lock on perm. (9 retries left).
Waiting for release of fcntl lock on perm. (8 retries left).
Waiting for release of fcntl lock on perm. (7 retries left).
Waiting for release of fcntl lock on perm. (6 retries left).
Waiting for release of fcntl lock on perm. (5 retries left).
Waiting for release of fcntl lock on perm. (4 retries left).
Waiting for release of fcntl lock on perm. (3 retries left).
Waiting for release of fcntl lock on perm. (2 retries left).
Waiting for release of fcntl lock on perm. (1 retries left).
Waiting for release of fcntl lock on perm. (0 retries left).
I give up.  Sorry.
Some other process has an unnatural grip on perm.

Hit space to continue: 
```

### Steps to reproduce

`nix-shell -p nethack --run nethack`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.09pre142796.4b649a99d84 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(philipp): `"nixpkgs-18.09pre140731.c29d2fde74d"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/philipp/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42272
