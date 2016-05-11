From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dosfstools: upgrade is causing tests failures
Date: Wed, 11 May 2016 23:21:53 +0000
Message-ID: <15394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15394
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

135fe56183a2c125a777ce59aa5e78f51f3dfec2 &
346482c8d586de299ff8f457d69653917a4d62e2 are causing tests to fail:
```
Usage size: 10676566
Image size: 12582912
mkfs.fat 4.0 (2016-05-06)
Total number of sectors (24576) not a multiple of sectors per track (63)!
Add mtools_skip_check=1 to your .mtoolsrc file to skip this test
```
### Steps to reproduce
``` bash
$ nix-build '<nixos/release.nix>' -A tests.boot.biosUsb.x86_64-linux
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15394
