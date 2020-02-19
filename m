From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lightworks are missing libraries
Date: Wed, 19 Feb 2020 13:35:10 +0000
Message-ID: <80535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80535
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I cannot run lightworks from 19.09 branch. Running `lightworks-14.0.0` produces `/nix/store/qpip8xrj0ghkrkkw86ljl4mz5rw6fprl-lightworks-14.0.0/lib/lightworks/ntcardvt: error while loading shared libraries: libGL.so.1: cannot open shared object file: No such file or directory`. I am using ThinkPad W530 with i7-3740QM. I use the integrated Intel GPU and optionally use optirun to run tasks on the NVIDIA QUADRO 1000M. When I run `optirun lightworks-14.0.0` I get `/nix/store/qpip8xrj0ghkrkkw86ljl4mz5rw6fprl-lightworks-14.0.0/lib/lightworks/ntcardvt: error while loading shared libraries: libjpeg.so.8: cannot open shared object file: No such file or directory`.

**To Reproduce**
Steps to reproduce the behavior without optirun:
1. `nix-shell -p lightworks`
2. `lightworks-14.0.0`

Steps to reproduce the behavior with optirun:
1. Add `hardware.bumblebee.enable = true;` to your `configuration.nix`
2. `nix-shell -p lightworks`
3. `optirun lightworks-14.0.0`

**Expected behavior**
Lightwork would start up.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.101, NixOS, 19.09.2036.c49da6435f3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(vojta001): `""`
 - channels(root): `"nixos-19.09.2036.c49da6435f3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80535
