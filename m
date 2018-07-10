From: "iimog" <iimog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error installing rPackages.rhdf5
Date: Tue, 10 Jul 2018 14:37:37 +0000
Message-ID: <43285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43285
X-GitHub-Login: iimog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installation of `rPackages.rhdf5` fails using the current `master` branch of `NixOS/nixpkgs` (18.03-beta-14687-g2698bb461fe).

### Steps to reproduce
```
nix-build -E 'with import <nixpkgs> {}; rWrapper.override { packages = [rPackages.rhdf5]; }';
```
This error is very similar to #42878. Again the relevant error is:
```
./config.status: line 1686: /bin/mv: No such file or directory
```
Apparently, `rhdf5` was updated from `2.22.0` to `2.25.4` in `nixpkgs`. This version does no longer compile its own version of `libhdf5`. Instead it relies on `rPackages.Rhdf5lib` to do that. So the patch from #42879 basically remains the same but has to be applied to `rPackages.Rhdf5lib` instead of `rPackages.rhdf5`.

I'll prepare a pull request for that.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.46, NixOS, 18.03.132545.c40fdcd26c2 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.03.132545.c40fdcd26c2"`
 - channels(user): `"nixpkgs-18.09pre144939.14a9ca27e69"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43285
