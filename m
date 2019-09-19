From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux_5_2 and linux_5_3 not reproducible
Date: Thu, 19 Sep 2019 13:46:02 +0000
Message-ID: <69100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69100
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Building `linux_5_2` locally on a 19.03 install (and I presume the same is true for 19.09 and master, but have not tested it yet) the resulting outputs differ from what is in the binary cache and result in a checksum mismatch when run with `--check`:
```
error: derivation '/nix/store/dcy1vplvfwjbckhvfrk8dqv973sm7mh3-linux-5.2.14.drv' may not be deterministic: output '/nix/store/im1y2sf411940gyn1x59rpfbw1k508b3-linux-5.2.14' differs from '/nix/store/im1y2sf411940gyn1x59rpfbw1k508b3-linux-5.2.14.check'
```
cc @grahamc due to previous convo on IRC.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -k -K '<nixpkgs>' -A pkgs.linux_5_2 --check`

**Expected behavior**

A local build without modifications of flags or config should result in the same outputs.

**Additional context**

I ran `diffoscope` on the two resulting store locations. Here is a shortened output, where I cut out ~39MB of `.rodata`. If needed, I can upload the full dump.

https://gist.github.com/d-goldin/12c7cd9998ed9d8f31ca5792a6b5aa69#file-shortened_diffoscope

I tried this for a few different patch versions of 5.2 and so far they all seem to be affected, or I missed something.

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.14, NixOS, 19.03.173506.2dfae8e22fd (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173506.2dfae8e22fd, home-manager-19.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgs.linux_5_2
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69100
