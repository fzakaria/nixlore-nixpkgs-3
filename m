From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build-support ld-wrapper.sh uses wrong readlink on darwin
Date: Fri, 26 Feb 2016 18:40:01 +0000
Message-ID: <13492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13492
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel: Darwin knedlbook.local 13.4.0 Darwin Kernel Version 13.4.0: Wed Mar 18 16:20:14 PDT 2015; root:xnu-2422.115.14~1/RELEASE_X86_64 x86_64
- System: Mac OS 10.9.5
- Nix version: 1.10
- Nixpkgs version: "16.03pre76763.be0abb3"
## Issue:

Interactively using the gcc-wrapper-4.9.3 to compile some C++ on darwin outputs the following error during linking:
```
~/.nix-profile/bin/c++   ...<some_stuff>...
...
readlink: illegal option -- f
usage: readlink [-n] [file ...]
```
## Possible culprit:

One of the following three ld-wrapper.sh files seems to be the culprit, due to the line `path2=$(readlink -f "$path")`.
https://github.com/NixOS/nixpkgs/blob/788800e437c4a0a25d95e217540bded68804b25e/pkgs/build-support/gcc-wrapper-old/ld-wrapper.sh
https://github.com/NixOS/nixpkgs/blob/b8c489e781a8690c39fb9e967dfafb9ad6a65fa1/pkgs/build-support/cc-wrapper/ld-wrapper.sh
https://github.com/NixOS/nixpkgs/blob/788800e437c4a0a25d95e217540bded68804b25e/pkgs/build-support/gcc-cross-wrapper/ld-wrapper.sh
## Related pull request:

This merge seems to be of a similar topic:
https://github.com/NixOS/nixpkgs/pull/11798

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13492
