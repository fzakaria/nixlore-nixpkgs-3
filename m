From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install python with nixpkgs.python37Packages.tensorflow-bin_2
Date: Sun, 12 Apr 2020 17:27:29 +0000
Message-ID: <85090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85090
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to build a shell with python 3.7 and tensorflow, yields the following build error:
```
ERROR: Could not find a version that satisfies the requirement tensorboard<2.2.0,>=2.1.0 (from tensorflow-cpu==2.1.0) (from versions: none)
ERROR: No matching distribution found for tensorboard<2.2.0,>=2.1.0 (from tensorflow-cpu==2.1.0)
```
This is similar to #73703, although this issue is for the old tensorflow 1.15.0 version.

**To Reproduce**
Steps to reproduce the behavior:
1. Use the following `shell.nix` file:
```nix
{ pkgs ? import <nixpkgs-unstable> {} }:

let
  customPython = (pkgs.python37.withPackages (ps: with ps; [
    tensorflow-bin_2 #  tensorflow-tensorboard_2
    matplotlib jupyter_core notebook pip numpy
    autologging
  ])).override (args: { ignoreCollisions = true; });
in
  pkgs.mkShell {
    name = "Tensorflow_Environment";
    buildInputs = [ customPython ];
  }
```
2. Run `nix-shell shell.nix`

**Expected behavior**
Tensorflow 2.1.0 is installed correctly.

**Screenshots**
n / a

**Additional context**
n / a

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.13, NixOS, 19.09.2370.e10c65cdb35 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(da): `"nixpkgs-unstable-20.09pre219796.f601ab37c2f"`
 - channels(root): `"nixos-19.09.2370.e10c65cdb35, nixos-unstable-20.09pre218613.ae6bdcc5358, nixpkgs-20.09pre218717.05f0934825c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - python37Packages.tensorflow-bin_2
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85090
