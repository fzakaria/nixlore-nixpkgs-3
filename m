From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Corrupt fontconfig files
Date: Sun, 12 Mar 2017 17:48:31 +0000
Message-ID: <23798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23798
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The latest 17.03 seems to produce an empty font config for me, which results in no fonts working at all, as can be seen in this screenshot:

![2017-03-12-125902_1920x1080_scrot](https://cloud.githubusercontent.com/assets/20878/23834298/152a3fcc-074c-11e7-877b-cf040476b78c.png)


### Steps to reproduce

With the following configuration:

```nix
{
  imports = [];

  boot = {
    loader.grub = {
      version = 1;
      device = "/dev/sda";
    };
  };

  fileSystems."/" =
    { device = "/dev/sda1";
      fsType = "ext4";
    };
}
```

Run 

```
NIXOS_CONFIG=/path/to/configuration-above.nix nixos-rebuild build
```

Observe that `result/etc/fonts/2.11/fonts.conf` is the empty file.

If you were to boot this configuration, `fc-list` will result in `Fontconfig error: line 1: not well-formed`.

## Technical details

* Nixpkgs version: `17.03beta320.ade5837`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23798
