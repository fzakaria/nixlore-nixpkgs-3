From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wayland locks on lack of networking
Date: Wed, 27 Nov 2019 04:52:42 +0000
Message-ID: <74306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74306
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I am riding on the subway my network connection is non-existant/flakey. This isnt a problem except that my machine freezes for seconds at a time. it looks like kbfs/keybase are trying to restart over and over again. the machine seems to lock for a few minutes and then it goes back to normal.

**To Reproduce**
Steps to reproduce the behavior:
1. enable keybase.service
2.  have network connection disconnect
3. wait a few seconds.

**Expected behavior**
I expect that the service would stop retrying, and that a failure to connect to keybase wouldnt result in a locked machine.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.11, NixOS, 19.09.1320.4ad6f1404a8 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1320.4ad6f1404a8, home-manager-19.09, nixos-hardware, oldstable-19.03.173668.0d357bbdb8c, unstable-20.03pre202088.e89b21504f3"`
 - channels(mog): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74306
