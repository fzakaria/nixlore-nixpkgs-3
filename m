From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binutils override withAllTargets does not work
Date: Tue, 17 Mar 2020 17:13:13 +0000
Message-ID: <82792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82792
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am trying to get binutils to support all targets by overriding the withAllTargets argument. But I get the following error message:
```
error: anonymous function at /nix/store/5w02kc6nw8xybgfy4n787ssks3a88c5i-nixpkgs-20.03pre211462.0c960262d15/nixpkgs/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'meta', at /nix/store/5w02kc6nw8xybgfy4n787ssks3a88c5i-nixpkgs-20.03pre211462.0c960262d15/nixpkgs/pkgs/build-support/fetchpatch/default.nix:14:1
(use '--show-trace' to show detailed location information)
```
**To Reproduce**
Steps to reproduce the behavior:
1. Create shell.nix:
```
{
  pkgs ? import <nixpkgs> {},
}:

pkgs.mkShell {
  nativeBuildInputs = [ (pkgs.binutils-unwrapped.override { withAllTargets = true; }) ];
}
```
2. Execute nix-shell

**Expected behavior**
A shell environment containing binutils with all targets enabled.

**Additional context**
The higher-level goal is to obtain a version of `objcopy` that supports `pe-i386` and `pe-x86-64` targets. I need to copy a 32-bit PE object file to a 64-bit one. If there is a better way to accomplish this goal, I'd appreciate guidance.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-76-generic, Ubuntu, 18.04.4 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(parthy): `"nixpkgs-20.03pre211462.0c960262d15"`
 - nixpkgs: `/home/parthy/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82792
