From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: debootstrap --foreign does not produce compatible results
Date: Sat, 15 Jul 2017 08:04:56 +0000
Message-ID: <27396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27396
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The debootstrap script created by `debootstrap --foreign` in `/debootstrap/debootstrap` contains a reference to the nix system's `sh` and `dpkg` rather than an `sh` and `dpkg` which can actually be found in the chroot it creates.


### Steps to reproduce

```
# nix-shell -p debootstrap --run 'debootstrap --foreign stretch /some/dir http://http.debian.net/debian'
```

## Technical details
- System: 17.03.1482.1b57bf274a (Gorilla)
- Nix version: nix-env (Nix) 1.11.11
- Nixpkgs version: "17.03.1482.1b57bf274a"
- Sandboxing enabled:  true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27396
