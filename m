From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: singularity-tools.buildImage: No space left on device
Date: Sat, 01 Feb 2020 01:08:02 +0000
Message-ID: <78976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78976
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to build non-trivial singularity images, I get ` cp: error writing /tmp/sbuild-360541823/fs/./nix/store/[...] : No space left on device` regardless of amount of space allocated to diskImage. Tested on computer with >200GB free space & >80GB available RAM.

Note that https://github.com/NixOS/nixpkgs/pull/78945 is needed for singularity to work

**To Reproduce**
Steps to reproduce the behavior:

`default.nix`:
```nix
{pkgs ? import <nixpkgs> {} }:

with pkgs;

singularity-tools.buildImage {
  name = "test";
  diskSize = 1024*25;
  contents = [ hello openjdk8 ];
  runScript = "${hello}/bin/hello";
}
```
This succeeds if openjdk8 is removed. Also fails if any other large derivation is used, not unique to openjdk8.

The dockerTools version succeeds however, so doesn't appear to be a VM issue:

`docker.nix`:
```nix
{pkgs ? import <nixpkgs> {} }:

with pkgs;

dockerTools.buildImage {
  name = "test";
  diskSize = 1024*25;
  contents = [ hello openjdk8 ];
  config = {
    Cmd = [ "${hello}/bin/hello" ];
  };
}
```
1. ...
2. ...
3. ...

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
@jbedo hope you're not getting sick of me! thanks for the great work and bugfixes :smiley:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78976
