From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openmpi fails to cross-compile
Date: Tue, 26 May 2020 15:53:07 +0000
Message-ID: <88951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88951
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
$ nix build -L -f '<nixpkgs>' pkgsCross.aarch64-multiplatform.openmpi
error: attribute 'gfortran' missing, at /nix/store/dlg2shsy7xv1razi5gv8q3j2fcl70kr2-nixos-20.09pre225898.7319061eef4
/nixos/pkgs/development/libraries/openmpi/default.nix:87:38
(use '--show-trace' to show detailed location information)
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix build -L -f '<nixpkgs>' pkgsCross.aarch64-multiplatform.openmpi`

**Expected behavior**

Cross-compile should succeed

**Additional context**

The error appears to be stemming from [this line](https://github.com/NixOS/nixpkgs/blob/72066757c8bd31cc592914cb944f8d7da569d741/pkgs/development/libraries/openmpi/default.nix#L87), but it is not clear to me what the correct fix would be, but spelunking with `nix repl` reveals that `pkgsTargetTarget` contains no packages other than `stdenv`:
```
nix-repl> :l <nixpkgs>
Added 11871 variables.
nix-repl> :p pkgsCross.aarch64-multiplatform.pkgsTargetTarget
{ __raw = true; recurseForDerivations = false; stdenv = { cc = «derivation /nix/store/5arr75j28416hs6n0xm5mv4w62jz1ykg-gcc-debug-wrapper-9.3.0.drv»; }; }
```
**Notify maintainers**

@markuskowa

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.13, NixOS, 20.09pre225898.7319061eef4 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre225898.7319061eef4"`
 - channels(nagisa): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88951
