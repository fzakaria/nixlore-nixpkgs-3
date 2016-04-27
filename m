From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KSycoca database breaks when XDG_DATA_DIRS is too large
Date: Wed, 27 Apr 2016 20:11:50 +0000
Message-ID: <15044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15044
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nixpkgs blows up the size of XDG_DATA_DIRS. In KDE, there is an upper limit on this variable of ~4096 bytes. Above this value, KSococa can write the cache file, but not read it.
### Steps to reproduce
- Make XDG_DATA_DIRS very long, either manucally or by installing many packages that add to it.
- Run a KDE application
- Observe 'ERROR: KSycoca database corruption!' on the console.
## Technical details

The attached patch to kde5.kservice fixes the issue.

https://git.reviewboard.kde.org/r/127770/
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

[patch.txt](https://github.com/NixOS/nixpkgs/files/239312/patch.txt)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15044
