From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bash relocation GLIBC error
Date: Sat, 11 Nov 2017 21:51:42 +0000
Message-ID: <31541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31541
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`zsh` seems to throw this error but otherwise seems to function as normal. `steam` hits the same error and is broken though.

### Steps to reproduce

```
$ zsh
/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash: relocation error: /nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib/libpthread.so.0: symbol __mmap, version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference
```

## Technical details

* System: 18.03.git.7ebacd1 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03pre120031.7ebacd1a43
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31541
