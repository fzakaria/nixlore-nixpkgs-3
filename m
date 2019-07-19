From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On unstable channel GRUB failed with ZFS root/boot
Date: Fri, 19 Jul 2019 14:03:53 +0000
Message-ID: <63765.c513240700@nixpkgs.nixlore.dev>
In-Reply-To: <63765@nixpkgs.nixlore.dev>
References: <63765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63765#issuecomment-513240700
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me this problem was caused by a hack I did ages ago to get nixos booting after some other upgrade.

I had commented out the following lines from `hardware-configuration.nix`, and I just had to uncomment them (and delete the contents of the directory `/boot/`, which had been created)

```
  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/E8FE-BC22";
      fsType = "vfat";
    };
```
