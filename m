From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incomplete dependencies for nuitka
Date: Wed, 25 Dec 2019 16:54:50 +0000
Message-ID: <76505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76505
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Nuitka requires binutils and chrpath as well.

**To Reproduce**
Steps to reproduce the behavior:
1. Install nuitka
2. compile this python file:
```
import os
import re
```

nuitka3 t.py --standalone --follow-imports
3. This throws an error

The compilation works if `binutils` and `chrpath` are installed as well

**Metadata**
 - system: `0`
 - host os: `Linux 4.19.80, NixOS, 19.09.976.c75de8bc12c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76505
