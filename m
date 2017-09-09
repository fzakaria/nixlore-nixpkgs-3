From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Opening luks devices fails when all have keyfiles set
Date: Sat, 09 Sep 2017 06:33:20 +0000
Message-ID: <29142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29142
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Opening a luks device with a keyfile via fileSystems.*.encrypted.enable fails at boot (and the corresponding systemd task hangs) when no non-keyfile luks devices are configured, as cryptsetup is missing from the initrd.

It seems that cryptsetup is only added to the initrd when boot.initrd.luks.devices has entries.

https://github.com/NixOS/nixpkgs/blob/6b5150d29dada2f8366e0e1c1220dd8736f51aea/nixos/modules/system/boot/luksroot.nix#L420

But when fileSystems.*.encrypted.keyFile is set, the device is unlocked "manually".

https://github.com/NixOS/nixpkgs/blob/75b3113a4dc90cf1565c167ee510f6f892405889/nixos/modules/tasks/encrypted-devices.nix#L65-L67

### Steps to reproduce

Add a fileSystems entry with encrypted.keyFile set, and no other luks devices. E.g. something like (not actually tested)

```
fileSystems."/foo" = {
  device = "/dev/foo";
  fsType = "ext4";
  encrypted.enable = true;
  encrypted.blkDev = "/dev/bar";
  encrypted.label = "luks";
  encrypted.keyFile = "/keyfile";
};
```

## Technical details

* System: 17.03.1814.46fc14b6b2 (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1814.46fc14b6b2"
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29142
