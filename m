From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwupd upgrade of Logitech Unifying dongles fails on 19.03
Date: Thu, 11 Jul 2019 14:37:47 +0000
Message-ID: <64631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64631
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Updating a Logitech Unifying dongle through fwupd on NixOS 19.03 is impossible due to a bug that was only fixed after v1.2.7.

https://github.com/hughsie/fwupd/issues/1139
https://github.com/hughsie/fwupd/commit/b62c3a4fae1104c4a1052adc7b3196afa8c33307

This is security critical as they are affected by the following vulnerability:

https://www.heise.de/ct/artikel/Logitech-keyboards-and-mice-vulnerable-to-extensive-cyber-attacks-4464533.html
https://www.cvedetails.com/cve/CVE-2019-13052/

### Steps to reproduce

1. Connect the Unifying dongle
2. fwupdmgr refresh
3. fwupdmgr update
fails with: "cannot handle firmware requirement 'not-child'"

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.16, NixOS, 19.03.git.ecc64b374b2 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173085.ecc64b374b2, nixos-hardware, nixos-unstable-19.09pre184820.aa2a7e49b82"`
 - channels(hexa): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64631
