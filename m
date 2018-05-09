From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pgrep and pkill segfault when no pattern is given
Date: Wed, 09 May 2018 07:58:15 +0000
Message-ID: <40208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40208
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
[linus@sudoku:~]$ nix-shell -I nixpkgs=channel:nixos-unstable -p procps --run 'pgrep -G nixbld'
/tmp/nix-shell-27800-0/rc: line 1: 28280 Segmentation fault      pgrep -G nixbld
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.15, NixOS, 18.03.132217.c56ebaba1b0 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03, nixos-unstable-18.09pre137207.92f0d31b949"`
 - channels(linus): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

Note that the issue *only* occurs on the current nixos-unstable (1d9330d63a5), not 18.03.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40208
