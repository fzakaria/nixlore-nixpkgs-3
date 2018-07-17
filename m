From: "lrittel" <lrittel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Onboard fails to start
Date: Tue, 17 Jul 2018 15:36:46 +0000
Message-ID: <43675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43675
X-GitHub-Login: lrittel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Onboard (the virtual keyboard) fails to start with:
```
$ onboard
Traceback (most recent call last):
  File "/nix/store/hz0nis98ajx70sdhqkg45mgskczs3z2j-onboard-1.4.1/bin/..onboard-wrapped-wrapped", line 36, in <module>
    from Onboard.OnboardGtk import OnboardGtk as Onboard
  File "/nix/store/hz0nis98ajx70sdhqkg45mgskczs3z2j-onboard-1.4.1/lib/python3.6/site-packages/Onboard/OnboardGtk.py", line 35, in <module>
    require_gi_versions()
  File "/nix/store/hz0nis98ajx70sdhqkg45mgskczs3z2j-onboard-1.4.1/lib/python3.6/site-packages/Onboard/Version.py", line 24, in require_gi_versions
    gi.require_version('Gtk', '3.0')
  File "/nix/store/wjbcd5x8ixql6j0d9wwibk00a0svs1d0-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/__init__.py", line 130, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
### Steps to reproduce

Run `nix-shell -p onboard --run onboard` in a shell.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.54, NixOS, 18.03.132847.aec217852f2 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43675
