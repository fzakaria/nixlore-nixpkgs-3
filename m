From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-generate-config: Fix parsing 'btrfs subvolume show' of btrfs-progs 4.1
Date: Tue, 07 Jul 2015 15:06:30 +0000
Message-ID: <8685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8685
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the update of btrfs-progs to 4.1, btrfs subvolume related tests
are failing since nixos-generate-config isn't detecting btrfs subvolume
options anymore:

Good build: http://hydra.nixos.org/build/23347516/log/raw

```
machine#   fileSystems."/" =
machine#     { device = "/dev/disk/by-uuid/33a12c46-f802-4f50-8489-e946bf9ad2b5";
machine#       fsType = "btrfs";
machine#       options = "subvol=nixos";
machine#     };
```

Bad build: http://hydra.nixos.org/build/23427059/nixlog/2/raw

```
machine#   fileSystems."/" =
machine#     { device = "/dev/disk/by-uuid/56df7e14-d6ee-4a88-9e13-445c79b344de";
machine#       fsType = "btrfs";
machine#     };
```

This apparently happens due to change of field names in the output of
'btrfs subvolume show'.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8685
base-commit: afb7655c6854151d84427f1c04600032ad12cace
