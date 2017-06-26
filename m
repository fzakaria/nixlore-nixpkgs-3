From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox: 32-bit support
Date: Mon, 26 Jun 2017 18:36:37 +0000
Message-ID: <26880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26880
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It seems that VirtualBox required 32-bit support to be explicitly disabled:

```
[...]
Checking for ALSA: found version 1.1.2, OK.
Checking for libdevmapper: found version 1.02.114 (2016-01-16), OK.
Checking for libcap library: found, OK.
Checking for compiler.h: compiler.h not found, OK.
Checking for 32-bit support: 
  Cannot execute 32-bit applications! Either enable 32-bit support in the
  kernel configuration or use --disable-vmmraw to disable 32-bit guests.
Check /tmp/nix-build-virtualbox-5.1.22.drv-0/VirtualBox-5.1.22/configure.log for details
builder for ‘/nix/store/190m6ddsam5c7kfmfs3mdlz188xx4lfv-virtualbox-5.1.22.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/9j45qhdy3jby7975c2sc2p4d2lqwhw16-nixos-system-nixus-17.09.git.a9ba1e1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/9j45qhdy3jby7975c2sc2p4d2lqwhw16-nixos-system-nixus-17.09.git.a9ba1e1.drv’ failed
```

### Steps to reproduce
- Build VirtualBox from master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26880
