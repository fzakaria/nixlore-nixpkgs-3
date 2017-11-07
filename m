From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: List-generations empty.
Date: Tue, 07 Nov 2017 10:24:37 +0000
Message-ID: <31351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31351
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
With efi & grub2.
Server (In grub menu 3 entries available):
```
root@server> nix-env --list-generations
root@server>
```
Laptop (Only 2 entries found, but in efi menu more than 100 entries exists.
nix-store --gc, nix-collect-garbage -d doesn't clean them...):
```
root@nixos_laptop> nix-env --list-generations
   1   2017-11-05 19:22:24   
   2   2017-11-06 09:07:46   (current)
root@nixos_laptop> ls /boot/loader/entries/
nixos-generation-216.conf  nixos-generation-218.conf  nixos-generation-220.conf  nixos-generation-222.conf
nixos-generation-217.conf  nixos-generation-219.conf  nixos-generation-221.conf  nixos-generation-223.conf
```
After `nix-collect-garbage -d` and `nix-store --gc` (after reboot to new generation) old entries still exist in grub/uefi menu. Why?

### Steps to reproduce
Server configuration.nix - https://gist.github.com/MrSorcus/a52ecc23ee126bc847599241f560641b
Laptop configuration.nix - https://gist.github.com/MrSorcus/3aa2f023d580d9a4a54416e917b0e821
`nix-install`

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
Laptop: 18.03pre119245.5cfd049a03 (Impala)
Server: 18.03.git.eece875 (Impala)
* Nix version: (run `nix-env --version`)
Laptop & Server: nix-env (Nix) 1.11.15
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
Laptop: 18.03pre119245.5cfd049a03
Server: 18.03.git.eece875
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
Laptop: build-use-sandbox = false
Server: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31351
