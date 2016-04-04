From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: byobu missing libnewt dependency
Date: Mon, 04 Apr 2016 13:50:02 +0000
Message-ID: <14443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14443
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ byobu-config
ERROR: Could not import the python snack module
```

The "snack module" is related to libnewt. Looking at the AUR for byobu, it appears that the libnewt dependency is missing.

https://aur.archlinux.org/packages/byobu/
https://www.archlinux.org/packages/community/x86_64/libnewt/
### Steps to reproduce

```
nix-env -f . -i byobu
byobu-config
```
## Technical details

```
nixos-version
16.09pre78971.5bb0aa3 (Flounder)
nix-env --version
nix-env (Nix) 1.11.2
```
- Nixpkgs version: nixpkgs-channels-unstable 32b7b0009f168cb7e020d297c2f336ef352e9ec1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14443
