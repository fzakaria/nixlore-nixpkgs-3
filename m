From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: document creating new system profiles out of old generations
Date: Fri, 24 Mar 2017 10:52:07 +0000
Message-ID: <24280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24280
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

while having trouble with broken recent generations of unstable i figured, that if i generate the correct symlinks in the system-profiles global profile folder, i could get the next run of `nixos-rebuild put them up into the boot menu while at the same time preserving them from garbage collection

this process should be documented somewhere (im just logging the issue cause i cant do it right now)

please comment on where to put that information as well

### Steps to reproduce

1. create a new generation symlink using the same target path as the system generation in question
2. create a default symlink matching the wanted generation
```
cd /nix/var/nix/profiles/
ln -s $(readlink system-124-link) system-profiles/backup-1-link
cd system-profiles/
ln -s backup-1-link backup
nixos-rebuild boot
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24280
