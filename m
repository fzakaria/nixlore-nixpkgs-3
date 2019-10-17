From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: po4a build stuck in busyloop with services.sssd.enable
Date: Thu, 17 Oct 2019 18:40:44 +0000
Message-ID: <71296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71296
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
when doing 
nixos-rebuild build -I nixos-config=./nix-vmhost.nix -I nixpkgs=/mnt/vmpool/jkarlson/repos/nixpkgs
po4a-0.55 build gets stuck in a busyloop in command 
perl po4a --previous --no-translations --msgid-bugs-address devel@lists.po4a.org --package-name po4a --package-version 0.55 po/pod.cfg

This dependency is caused by enabling services.sssd.enable = true;

**To Reproduce**
Steps to reproduce the behavior:
1. checkout master or release-19.09 to nixpkgs path
2. get attached config
3. run  nixos-rebuild build -I nixos-config=./nix-vmhost.nix -I nixpkgs=/path/to/nixpkgs

**Expected behavior**
build to complete

**Additional context**
Installing po4a as a normal package just fetches the binary cache, I am not sure where this package actually builds.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.76, NixOS, 19.09beta606.3ba0d9f75cc (Loris)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.840.8bf142e001b"`
 - channels(jkarlson): `"nixos-19.09beta277.21be1354d29"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
po4a
# a list of nixos modules affected by the problem
module:
services.sssd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71296
