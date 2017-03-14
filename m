From: "devoid" <devoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: afpstats program incorrectly packaged
Date: Tue, 14 Mar 2017 17:11:07 +0000
Message-ID: <23895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23895
X-GitHub-Login: devoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The `afpstats` program in the netatalk package is a python program requiring the "dbus" library.
However the netatalk package does not require either the package or the dbus library when installing.
Consequentially the `afpstats` program does not work.

### Steps to reproduce
```
$ nix-env -i netatalk
$ afpstats
# <error message>
# (can't find python or dbus)
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
nixos-version
16.09.1836.067e66a (Flounder)

* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.7
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"16.09.1836.067e66a"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23895
