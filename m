From: "clearyf" <clearyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cdparanoia: Fix private keyword in header
Date: Wed, 14 Mar 2018 11:51:41 +0000
Message-ID: <36979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36979
X-GitHub-Login: clearyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch taken from SVN, cdparanoia has not had a release since September
11, 2008.  Allows including the header in C++ files.

https://trac.xiph.org/changeset/15338/

###### Motivation for this change

The official cdparanoia releases are incredibly outdated and are missing many important patches, including this one, which allows one to build a C++ application that includes the cdparanoia headers. This patch is already included in debian & fedora.

###### Things done

Tested via building and running proprietary C++ application that uses cdparanoia as a library. However, this patch is a) already in upstream SVN and in multiple distros (debian, fedora + derivatives at a minimum) and b) only renames an opaque internal pointer, so the chance of breakage is extremely low.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions (Ubuntu 16.04)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36979
base-commit: 0077c7651c572b237f243abc898d1e0a84971d0b
