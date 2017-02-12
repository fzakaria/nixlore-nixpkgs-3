From: "rsynnest" <rsynnest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default NixOS VM Running Out of Memory
Date: Sun, 12 Feb 2017 08:04:55 +0000
Message-ID: <22696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22696
X-GitHub-Login: rsynnest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running an upgrade (`nix-env -u`) runs out of memory using the default NixOS demo VM image with 1.5GB of RAM, despite the Nix manual recommending only 768MB RAM.

```
$ nix-env -u
GC Warning: Header allocation failed: Dropping block.
Killed
```

### Steps to reproduce
Run default NixOS VM Image with 1.5GB RAM.
Install `nix` `nix-repl`, `man` to user-profile.
run `nix-env -u`.

### Fix
Adding a swapfile is enough to fix this issue.
My recommendation is to edit the default Nix VM Image to include a swapfile by default.
Users who wish to add a swapfile themselves can simply do the following as root
```
# fallocate -l 512M /swapfile
# chmod 600 /swapfile
# mkswap /swapfile
# swapon /swapfile
```
Then edit `/etc/fstab` to add an entry for the swap file:
`/swapfile none swap defaults 0 0`

## Technical details

* System: NixOS 16.09.1502.bb58438 (Flounder)
* Nix version: 1.11.6
* Nixpkgs version: 16.09.1502.bb58438

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22696
