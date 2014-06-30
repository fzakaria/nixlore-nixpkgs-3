From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wip: Allow booting nixos from a subdirectory of the root device
Date: Mon, 30 Jun 2014 12:43:35 +0000
Message-ID: <3143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3143
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming we are installing nixos under /nixos, we mount --rbind /nixos /mnt and do the usual installation.
Then in the configuration.nix:

```
  boot.loader.grub.doInstall = false;

  fileSystems."/mnt/root" =
    { device = "/dev/foo";
      fsType = "bar";
      neededForBoot = true;
    };

  fileSystems."/" =
    { device = "/mnt/root/nixos";
      fsType = "none";
      options = "bind";
    };
```

Finally add a menu entry to the existing grub loader of your device with something like: `configfile (hd0,...)/nixos/boot/grub/grub.cfg`.

This PR must not be merged, I need some help on what's the best practice for factorizing bootFileSystems and closestMountPoint which are used in both grub.nix and stage-1.nix.
They are used to automatically detect the correct order of the mounts and to detect the subdirectory of the nixos installation to be used in the grub configuration. This was a choice from a discussion with @edolstra on irc.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3143
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
