From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv-darwin build problem
Date: Thu, 14 Apr 2016 21:20:22 +0000
Message-ID: <14704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14704
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

i want to build a package on darwin (from git master commit https://github.com/NixOS/nixpkgs/tree/358900674b9ecf85ef4add5fa36aa0eb94f76c36) but get this error:

```
building path(s) ‘/nix/store/f2cdni6pj5mj7cv59w8hyny8gjn6q8gf-stdenv-darwin’
output ‘/nix/store/f2cdni6pj5mj7cv59w8hyny8gjn6q8gf-stdenv-darwin’ is not allowed to refer to path ‘/nix/store/96kz6yfzhx9v7i591sdp015lscwp1xa8-llvm-3.7.1’
```

same error on different machines, so not a local problem.
### Steps to reproduce

```
nix-env -iA hello -f ~/code/nixpkgs/
```
## Technical details
- System: OS X 10.10.5 / 10.9.5
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: git master

@edolstra @copumpkin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14704
