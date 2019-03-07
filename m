From: "vanzef" <vanzef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: System rebuild leads to X server freeze due to deletion of xorg.conf
Date: Thu, 07 Mar 2019 09:53:19 +0000
Message-ID: <57014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57014
X-GitHub-Login: vanzef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Nix delete `xorg.conf` and `xkb` from `/etc/X11`, which leads to X server freeze on start.
The new generation with old `xorg.conf` (copied manually from the working generation) works fine (so far).

### Steps to reproduce
For me steps were:
1. update nixpkgs to current nixos-unstable via `git pull --rebase`
2. run `nixos-rebuild test`
3. start another instance of X server

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.18, NixOS, 19.09.git.8a35143 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(ims): `""`
 - nixpkgs: `/home/ims/projs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57014
