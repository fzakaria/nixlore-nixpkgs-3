From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.poppler fails to build
Date: Sun, 29 Jan 2017 14:26:00 +0000
Message-ID: <22265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22265
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

    Preprocessing library poppler-0.14.1...
    In file included from /nix/store/49hz360b2i923wg8dcccwlbqc8yv4yii-glibc-2.24-dev/include/stdio.h:938:0,
                 from ./template-hsc-gtk2hs.h:4,
                 from Structs.hsc:26:
    /nix/store/49hz360b2i923wg8dcccwlbqc8yv4yii-glibc-2.24-dev/include/bits/stdio2.h: In function ‘sprintf’:
    /nix/store/49hz360b2i923wg8dcccwlbqc8yv4yii-glibc-2.24-dev/include/bits/stdio2.h:33:10: error: invalid use of ‘__builtin_va_arg_pack ()’
       return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,

etc.

[gist of full output](https://gist.github.com/dbeecham/b5d610c910b7c1cb5e892efc7f36354f)

### Steps to reproduce

`nix-build -E "(import <nixpkgs> {}).haskellPackages.poppler"`

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
17.03pre99626.f1ba2c8 (Gorilla)
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.6
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"17.03pre99759.f66d782"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22265
