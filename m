From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sage: wrong hash for cypari2 patch
Date: Thu, 14 Feb 2019 19:43:27 +0000
Message-ID: <55780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55780
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The hash for `cypari2-2.0.3.patch` in pkgs/applications/science/math/sage/sage-src.nix appears to have changed.  (I believe #54690 would also fix this.)
```
hash mismatch in fixed-output derivation '/mnt/home/sw/nix/store/3g4ichm7slah3yy4a0rnzhk8p8v6r80s-cypari2-2.0.3.patch':
  wanted: sha256:08l2b9w0rn1zrha6188j72f7737xs126gkgmydjd31baa6367np2
  got:    sha256:0h9aj741db8n3njsp3rpmy4370gr8b2jzkmha5j6cv7gpcznf9fs
```

### Steps to reproduce

nix-build -A sage

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-957.1.3.el7.x86_64, CentOS Linux, 7 (Core)`
 - multi-user?: `no`
 - sandbox: `yes` (really no)
 - version: `nix-env (Nix) 2.2`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55780
