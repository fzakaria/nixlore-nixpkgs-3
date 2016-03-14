From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-XYZ --manual contains incorrect sed subsitution
Date: Mon, 14 Mar 2016 00:40:18 +0000
Message-ID: <13904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13904
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll be happy to take this on, but am filing this for the record.
## Basic info

To make sure that we are on the same page:
- Kernel: (run `uname -a`): `Linux irmo 4.4.3 #1-NixOS SMP Thu Feb 25 20:01:36 UTC 2016 x86_64 GNU/Linux`
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...): `Linux irmo 4.4.3 #1-NixOS SMP Thu Feb 25 20:01:36 UTC 2016 x86_64 GNU/Linux`
- Nix version: (run `nix-env --version`): `nix-env (Nix) 1.11.2`
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`): `"16.03.30.2068621"`
## Describe your issue here

Reading the manual output for `xdg-open` indicates that the `substituteInPlace` of `sed` was a bit too eager: the `sed` in `passed` was replaced.
This is in the section on Exit Codes, item 2.
### Expected result

The sentence should read:

> One of the files passed on the command line did not exist.
### Actual result

> One of the files pas/nix/store/19v1hw11lsipbf79gvrhfg8ix0bjkyr3-gnused-4.2.2/bin/sed on the command line did not exist.
### Steps to reproduce
1. `xdg-XYZ --manual`

where XYZ is one of the xdg utilities
### Relevant links:
- [xdg-utils/default.nix](https://github.com/NixOS/nixpkgs/blob/34721289d95549d9d30fdc3d96abbcd9a5e33daf/pkgs/tools/X11/xdg-utils/default.nix#L37) on 3472128

Edit: fixed steps to reproduce
Edit: realized this is affects all xdg tools

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13904
