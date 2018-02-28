From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: installing sqitch from master on macOS fails
Date: Wed, 28 Feb 2018 19:08:17 +0000
Message-ID: <36139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36139
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
installing 'perl-App-Sqitch-0.9996'
error: while evaluating the attribute 'propagatedBuildInputs' of the derivation 'perl-App-Sqitch-0.9996' at /nix/store/p0ww35zx7jacxpsly5dxrz8r547krxsk-latest/latest/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'perl-IO-Pager-0.39' at /nix/store/p0ww35zx7jacxpsly5dxrz8r547krxsk-latest/latest/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'handled' at /nix/store/p0ww35zx7jacxpsly5dxrz8r547krxsk-latest/latest/pkgs/stdenv/generic/check-meta.nix:203:3:
while evaluating 'handleEvalIssue' at /nix/store/p0ww35zx7jacxpsly5dxrz8r547krxsk-latest/latest/pkgs/stdenv/generic/check-meta.nix:126:21, called from /nix/store/p0ww35zx7jacxpsly5dxrz8r547krxsk-latest/latest/pkgs/stdenv/generic/check-meta.nix:204:10:
Package ‘util-linux-2.31.1’ in /nix/store/p0ww35zx7jacxpsly5dxrz8r547krxsk-latest/latest/pkgs/os-specific/linux/util-linux/default.nix:71 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```

### Steps to reproduce

1. add latest as channel:
```
$ nix-channel --add https://github.com/NixOS/nixpkgs/archive/master.tar.gz latest
$ nix-channel --update latest
```
2. run `nix-env -iA latest.perlPackages.AppSqitch --show-trace`

## Technical details
I think this is from this commit: https://github.com/NixOS/nixpkgs/pull/30798/commits/d8ef4d510bc80cb073aedf45767777ca8ed6d416#diff-7125c606898e1eb839ffc277a5eca467R7163
That propagated build input should not be activated for macOS.

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.4.0, macOS 10.13.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixpkgs-18.03pre129212.098c7f3d945"`
 - channels(me): `"latest"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36139
