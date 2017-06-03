From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bcache udev rules not installed outside initrd
Date: Sat, 03 Jun 2017 08:04:08 +0000
Message-ID: <26281.c305959566@nixpkgs.nixlore.dev>
In-Reply-To: <26281@nixpkgs.nixlore.dev>
References: <26281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26281#issuecomment-305959566
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dfoxfranke: This is a bcache + LVM setup I've had for a while. Ah, that means that the filesystem in my setup is on _LVM_, not bcache.

```
$ lsblk -f
NAME                   FSTYPE      LABEL   UUID                                   MOUNTPOINT
sda                                                                               
└─sda1                 bcache              381515cc-ea19-405d-8fe9-0a9496cb0545   
  └─bcache0            LVM2_member         KqEBs6-fK2n-1qwJ-8ta7-JA1n-IwTA-0IEa76 
    └─nixos--vg2-lvol0 ext4        nixos   0ae86022-cd0d-4d14-be8b-130826ddb47e   /
sdb                                                                               
├─sdb1                 vfat        EFIBOOT 16F4-6466                              /boot
├─sdb2                 bcache              3cb32741-f983-4680-bb7a-b7161079e69f   
│ └─bcache0            LVM2_member         KqEBs6-fK2n-1qwJ-8ta7-JA1n-IwTA-0IEa76 
│   └─nixos--vg2-lvol0 ext4        nixos   0ae86022-cd0d-4d14-be8b-130826ddb47e   /
├─sdb3                                                                            
└─sdb4                                                                            
```

hardware-configuration.nix points to the UUID of the LVM device:
```
  fileSystems."/" =
    { device = "/dev/disk/by-uuid/0ae86022-cd0d-4d14-be8b-130826ddb47e";
      fsType = "ext4";
    };
```

And that UUID points to /dev/dm-0:
```
$ ls -l /dev/disk/by-uuid/0ae86022-cd0d-4d14-be8b-130826ddb47e
lrwxrwxrwx 1 root root 10 Jun  1 23:46 /dev/disk/by-uuid/0ae86022-cd0d-4d14-be8b-130826ddb47e -> ../../dm-0
```
