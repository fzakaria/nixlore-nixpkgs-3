From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibreOffice Fresh crashes on start up on nixos-unstable
Date: Thu, 12 Mar 2020 01:42:12 +0000
Message-ID: <82372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82372
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
LibreOffice 6.4 crashes on start up on NixOS unstable (20.09pre215947.82b54d49066). 

**To Reproduce**
Steps to reproduce the behaviour:
1. Add `libreoffice-fresh` to your system configuration file under systemPackages
2. Make sure your system is using nixos-unstable as its Nix channel.
3. Run `nixos-rebuild switch --upgrade`
4. Run `libreoffice` in your terminal, or from a file manager and lo and behold it should crash on you.

**Expected behaviour**
For LibreOffice to start without crashing. 

**Metadata**
```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.23, NixOS, 20.09pre215947.82b54d49066 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(fusion809): `"nixos-20.09pre215947.82b54d49066, nixos-unstable-20.09pre215947.82b54d49066"`
 - channels(root): `"nixos-20.09pre215947.82b54d49066, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos-unstable`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: raskin
# a list of nixos modules affected by the problem
module:
```
unsure what module is affected, unless this is just the package affected, in which case libreoffice-fresh.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82372
