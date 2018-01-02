From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Purescript-0.11.7 fails to compile on unstable (dependencies)
Date: Tue, 02 Jan 2018 22:12:46 +0000
Message-ID: <33355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33355
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Purescript-0.11.7 fails to install with the error below:
```
Setup: Encountered missing dependencies:
Glob >=0.7 && <0.9, ansi-terminal >=0.6.2 && <0.7
```
The `Glob` dependency is bumped upstream, `ansi-terminal` is not.

### Steps to reproduce

Run `nix-env --install purescript`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.71, NixOS, 18.03pre123588.ade98dc442e (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre124015.f59a0f7f1a6"`
 - channels(kai): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33355
