From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub2: os-prober not installed
Date: Sun, 04 Jun 2017 17:48:42 +0000
Message-ID: <26377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26377
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
finalising the installation...
updating GRUB 2 menu...
mkdir: cannot create directory ‘/var/lib/os-prober’: No such file or directory
installing the GRUB 2 boot loader on /dev/sdb...
Installing for i386-pc platform.
Installation finished. No error reported.
```

### Steps to reproduce

/mnt/etc/nixos/configuration.nix
```
  boot = {
    loader.grub = {
      enable = true;
      version = 2;
      device = "/dev/sda";
      useOSProber = true;
    };
  };
```

then `nixos-install`

### Workaround

```
mkdir -p /mnt/var/lib/os-prober
```

Maybe `-p` should just get added or should `/var/lib` exists?

## Technical details

I'm on this branch https://github.com/NixOS/nixpkgs/pull/25603 but i think it doesn't matter.

* System: 17.09.git.4979803 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.03.1123.4a7a03913d"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26377
