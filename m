From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config: use uuid instead of device if possible
Date: Mon, 31 Jul 2017 06:47:19 +0000
Message-ID: <27789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27789
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I mounted a btrfs partition (raid1 of 2 devices) and generated hardware config again.

```
mount /dev/disk/by-label/data /data
nixos-generate-config
```

device is `/dev/sdb` instead of it's uuid. so i will have problems when that changes...

```
  fileSystems."/" =
    { device = "/dev/disk/by-uuid/ed270d50-b685-4d07-a287-c425dc3712a4";
      fsType = "ext4";
    };

  fileSystems."/data" =
    { device = "/dev/sdb";
      fsType = "btrfs";
    };

  swapDevices =
    [ { device = "/dev/disk/by-uuid/5296e692-60b2-4137-93db-8ea08261246a"; }
    ];
```

### Steps to reproduce



## Technical details

* System: NixOS 17.03.1316.412b0a17aa (Gorilla)
* Nix version: nix-env (Nix) 1.11.10
* Nixpkgs version: "17.03.1316.412b0a17aa"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27789
