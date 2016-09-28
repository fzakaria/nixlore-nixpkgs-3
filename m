From: "jxy" <jxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plan9port build broken on non-nixos
Date: Wed, 28 Sep 2016 20:27:43 +0000
Message-ID: <19055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19055
X-GitHub-Login: jxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It doesn't compile.  It goes through the installation, and after that you can find the install.sum file:
```
$ cat /sandbox/nix/store/qlwqlw4phi8ps13nphf9lw5f6s2i6xjz-plan9port-2016-04-18/plan9/install.sum
* Compiler version:
        gcc version 4.6.3 (Ubuntu/Linaro 4.6.3-1ubuntu5) 
* Running on Linux: checking for NPTL...
        NPTL found.
        fontsrv dependencies found.
>>> Using LOCAL.config options:
        CFLAGS="-I/sandbox/nix/store/3c4yyhhhbjj846xih2cwfldkhjp8yni8-fontconfig-2.11.1-dev/include -I/sandbox/nix/store/y0mpj7fhg265v25xjikgf0x9i2l808z2-libXt-1.1.5-dev/include -I/sandbox/nix/store/l4vf7jp2g308rchg9l6fgd9lfqh3q825-freetype-2.6.5-dev/include"
        X11="/sandbox/nix/store/y0mpj7fhg265v25xjikgf0x9i2l808z2-libXt-1.1.5-dev/include"

* Installation failed: /tmp/nix-build-plan9port-2016-04-18.drv-0/plan9-35d4392/bin/cleanname does not exist.
```
So it finds the system gcc instead of the nixpkgs gcc, and it fails after that `cleanname` does not exist.

I put nixpkgs directory under `/sandbox/nix` for that's where I have write privilege, but I don't think it matters in this issue.
### Steps to reproduce

Install it with nix-env on a non-nixOS.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, …)
```
$ lsb_release -a
LSB Version:    core-2.0-amd64:core-2.0-noarch:core-3.0-amd64:core-3.0-noarch:core-3.1-amd64:core-3.1-noarch:core-3.2-amd64:core-3.2-noarch:core-4.0-amd64:core-4.0-noarch
Distributor ID: Ubuntu
Description:    Ubuntu 12.04.5 LTS
Release:        12.04
Codename:       precise
```
- Nix version: (run `nix-env --version`)
```
$ nix-env --version
nix-env (Nix) 1.11.4
```
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03pre91860.124f25b"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19055
