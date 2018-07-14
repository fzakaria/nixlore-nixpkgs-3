From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3.totem can't parallel-build
Date: Sat, 14 Jul 2018 10:55:28 +0000
Message-ID: <43518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43518
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In master, since a few days ago, `gnome3.totem` is broken when built in parallel mode.

### Steps to reproduce

`nix-build -A gnome3.totem`

if I add `enableParallelBuilding = false` to the derivation, it works fine.

This variable defaults to true, normally, in `pkgs/development/tools/build-managers/ninja/setup-hook.sh`. I presume there is some kind of race condition in this package's build, and my brief try to debug ninja's execution led me nowhere.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.46, NixOS, 18.09.git.50dad060420 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43518
