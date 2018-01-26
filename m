From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package avogadro is broken
Date: Fri, 26 Jan 2018 22:22:11 +0000
Message-ID: <34307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34307
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Avogadro fails to start with: `avogadro: error while loading shared libraries: libX11.so.6: cannot open shared object file: No such file or directory`
This problem exists for 17.09 as well as on master (d085af7b7d1365d830b22327b744440b92205c2d). The error can be fixed by using `makeWrapper` to start the binary with `libX11` in the `LD_LIBRARY_PATH`. However, the program then segfaults immediately. Updating avogadro to version 1.2.0 gives the same result.

### Steps to reproduce



## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-97-generic, Linux Mint, 18.1 (Serena)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(markus): `"nixpkgs-17.09.2867.46301566ec7"`

The problem persists when run on NixOS 17.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34307
