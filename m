From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option: --help fails to open the existing man page
Date: Mon, 27 Apr 2020 10:54:37 +0000
Message-ID: <86120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86120
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**
Steps to reproduce the behavior:
1. on nixos-unstable,
2. run `nixos-option --help` and see error: `No manual entry for nixos-option`
3. run `man nixos-option` and see the nixos-option(8) manual page

**Expected behavior**
`nixos-option --help` to yield the same result as `man nixos-option`

**Notify maintainers**
@chkno

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.0-rc5, NixOS, 20.09.git.733e9f90842 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `""`
 - channels(evils): `"nixos-20.09pre222244.22a3bf9fb9e, nixos-stable-19.09.2437.c4799f080ba, nixos-unstable-small-20.09pre222828.0dfdfc263d1, nixpkgs-20.09pre221814.10100a97c89"`
 - nixpkgs: `/home/evils/.nix-defexpr/channels/nixpkgs`
```
that's nixos-unstable plus some patches

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
this seems slightly too integrated for me to find the attribute or module

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86120
