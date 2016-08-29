From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: usermod does not modify ownership in /nix/var/nix/
Date: Mon, 29 Aug 2016 17:19:49 +0000
Message-ID: <18089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18089
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`usermod` does not automatically adjust permissions in `/nix/var/nix/`.
### Steps to reproduce
``` shell
usermod -u 1001 <username with UID=1000>
```
Installing as `username` with `nix-env -i` will stop working because of wrong ownership of some files in `/nix/var/nix/`, in particular in `/nix/var/nix/profiles/per-user/`.
## Technical details
- NixOS version: 16.03.1242.c5cbda2 (Emu).
- Nix version: nix-env (Nix) 1.11.2.
- Nixpkgs version: 16.03.1242.c5cbda2.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18089
