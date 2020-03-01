From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sage build is broken
Date: Sun, 01 Mar 2020 17:39:35 +0000
Message-ID: <81449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81449
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Whenever I run:

```bash
nixos-rebuild switch --upgrade
```

with `sagemath` listed in `systemPackages` the sagemath package is rebuilt, even when the latest version of SageMath available (8.9) is installed on my system. This is very irritating given that SageMath's test suite uses up a lot of CPU and RAM and takes around half an hour to an hour to complete and that's assuming it's successful, it frequently fails to run successfully on my PC. 

**To Reproduce**
Steps to reproduce the behaviour:
1. Add `sagemath` to /etc/nixos/configuration.nix under systemPackages.
2. Run `nixos-rebuild switch --upgrade`
3. After your system has been successfully upgraded run the above command again and if you're observing this bug you should find that nix-build attempts to build sagemath again, despite SageMath already being installed. 

**Expected behaviour**
I expected SageMath to only be built by Nix when it was a new install (i.e. right after I had added it to systemPackages) or when a new version of SageMath was out.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.22, NixOS, 20.09pre215183.7948e6785b4 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(fusion809): `"nixos-20.09pre215183.7948e6785b4, nixos-unstable"`
 - channels(root): `"nixos-20.09pre215183.7948e6785b4, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos-unstable`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: sagemath
# a list of nixos modules affected by the problem
module: ?
```
(Not sure what 'module' to list above).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81449
