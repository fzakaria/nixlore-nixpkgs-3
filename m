From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config generates duplicate fileSystems entries and swapDevices
Date: Fri, 02 Aug 2019 07:43:26 +0000
Message-ID: <65773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65773
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've set up the following in my configuration.nix:

```
  fileSystems = {
    "/".device = "/dev/mapper/vg-root";
    "/home".device = "/dev/mapper/vg-home";
  };
  swapDevices = [ { device = "/dev/mapper/vg-swap"; } ];
```

`sudo nixos-generate-config` creates duplicate entries for these in /etc/nixos/hardware-configuration.nix:

```
  fileSystems."/" =
    { device = "/dev/disk/by-uuid/1f7ecf35-bebe-4655-8de0-4f0648b8bb35";
      fsType = "ext4";
    };

  fileSystems."/home" =
    { device = "/dev/disk/by-uuid/a2a744ac-923e-4217-b77e-e6c8e39e0f28";
      fsType = "ext4";
    };

  swapDevices =
    [ { device = "/dev/disk/by-uuid/50a66e47-cde9-4aa5-a3f9-9500b5aa1d8f"; }
    ];
```

This means I have to go against the advice in /etc/nixos/hardware-configuration.nix to make my modifications in /etc/nixos/configuration.nix.

**Metadata**
```
$ nix run nixpkgs.nix-info --command nix-info --markdown # package metadata 
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.63, NixOS, 19.03.173210.b978a94c8f9 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173210.b978a94c8f9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65773
