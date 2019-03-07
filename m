From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cozy-0.6.7 fails to run
Date: Thu, 07 Mar 2019 16:02:49 +0000
Message-ID: <57029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57029
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
i tried installing the version of cozy that is in nixpkgs git repo. It crashes on running.

### Steps to reproduce
nix-env -i cozy -f ~/code/nixos/nixpkgs/
cozy
Traceback (most recent call last):
  File "/nix/store/jjz2dzbd4i1yrwnq26g8490zcn6dd9ip-cozy-0.6.7/bin/..com.github.geigi.cozy-wrapped-wrapped", line 36, in <module>
    from cozy.ui import CozyUI
  File "/nix/store/jjz2dzbd4i1yrwnq26g8490zcn6dd9ip-cozy-0.6.7/lib/python3.7/site-packages/cozy/ui.py", line 5, in <module>
    gi.require_version('Gst', '1.0')
  File "/nix/store/kiw47xswi1041sbvbgrlfy0xs0zlwyvk-python3.7-pygobject-3.30.4/lib/python3.7/site-packages/gi/__init__.py", line 129, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gst not available

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.26, NixOS, 18.09.2318.4c089d328fe (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2318.4c089d328fe"`
 - channels(mog): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57029
