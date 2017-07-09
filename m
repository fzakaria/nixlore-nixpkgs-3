From: "char16t" <char16t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: install NixOS without internet connection
Date: Sun, 09 Jul 2017 08:34:45 +0000
Message-ID: <27252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27252
X-GitHub-Login: char16t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried install NixOS from graphical iso image and minimal iso image. Both requires internet connection for downloading "acl" package with nix package manager, but I have no internet connection via WiFi. File /etc/nixos/configuration.nix in live CD is read-only. File /etc/network/interfaces is not exists.
I have no availability connect to internet via Ethernet cable.

### Steps to reproduce

1. Download graphiclal ISO image from nixos.org
2. Write ISO image to USB drive via `dd`
3. Boot from USB without internet connection
4. Prepare drive (/dev/sda10 for example)
5. Mount /dev/sda10 to /mnt
6. Generate config with `nixos-generate-config`
7. Add only one line to config: `boot.loader.grub.device = "/dev/sda";`
8.  Execute `nixos-install`
9. Get error: build of nixos-system-nixos-17.03.drv failed

```
building the system configuration...
...
build of nixos-system-nixos-17.03.drv failed
```

## Technical details

* System: 17.03.1482.1b57bf274a (Gorilla)
* Nix version: 1.11.11
* Nixpkgs version:  17.03.1482.1b57bf274a
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27252
