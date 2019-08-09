From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swapDevices.*.encrypted doesn't work
Date: Fri, 09 Aug 2019 23:05:43 +0000
Message-ID: <66406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66406
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `swapDevices.*.encrypted` does not work. It tries to swapon the partition containing the luks container instead of the luks container itself.



**To Reproduce**
$ fdisk -l
```
Device             Start       End   Sectors   Size Type
/dev/nvme0n1p1      2048   2099199   2097152     1G EFI System
/dev/nvme0n1p2   2099200 913858559 911759360 434.8G Linux filesystem
/dev/nvme0n1p3 913858560 976773119  62914560    30G Linux filesystem
```
$ lsblk -o name,uuid
```
NAME              UUID
nvme0n1           
├─nvme0n1p1       83CD-FFE4
├─nvme0n1p2       9460e8e9-89bc-4355-9337-f42642d56169
│ └─nixos-decrypt ca22f388-6161-480f-b1cb-7b6359a75c38
└─nvme0n1p3       0cbf5dfd-b148-4e4c-ae75-981a4d62e11e
  └─decryptedSwap 7406719e-134a-4705-9c70-c04abd63f832
```

```
  swapDevices = [
    {
      device = "/dev/disk/by-uuid/0cbf5dfd-b148-4e4c-ae75-981a4d62e11e"; ## uuid of partition containing the luks container
      encrypted = {
        blkDev = "/dev/disk/by-uuid/7406719e-134a-4705-9c70-c04abd63f832"; ## UUID of luks container 
        enable = true;
        label = "decryptedSwap";
        keyFile = "${config.secrets}/swap/swap.key";
      };
    }
  ];

```
$ nixos-rebuild switch
```
building the system configuration...
activating the configuration...
setting up /etc...
reloading user units for lhebendanz...
setting up tmpfiles
A dependency job for swap.target failed. See 'journalctl -xe' for details.
warning: the following units failed: dev-disk-by\x2duuid-0cbf5dfd\x2db148\x2d4e4c\x2dae75\x2d981a4d62e11e.swap

● dev-disk-by\x2duuid-0cbf5dfd\x2db148\x2d4e4c\x2dae75\x2d981a4d62e11e.swap - /dev/disk/by-uuid/0cbf5dfd-b148-4e4c-ae75-981a4d62e11e
   Loaded: loaded (/etc/fstab; generated)
   Active: failed (Result: exit-code) since Sat 2019-08-10 01:07:25 CEST; 44ms ago
     What: /dev/disk/by-uuid/0cbf5dfd-b148-4e4c-ae75-981a4d62e11e
     Docs: man:fstab(5)
           man:systemd-fstab-generator(8)

Aug 10 01:07:25 bln04nb0405 systemd[1]: Activating swap /dev/disk/by-uuid/0cbf5dfd-b148-4e4c-ae75-981a4d62e11e...
Aug 10 01:07:25 bln04nb0405 swapon[12806]: swapon: /dev/nvme0n1p3: read swap header failed
Aug 10 01:07:25 bln04nb0405 systemd[1]: dev-disk-by\x2duuid-0cbf5dfd\x2db148\x2d4e4c\x2dae75\x2d981a4d62e11e.swap: Swap process exited, code=exited status=255
Aug 10 01:07:25 bln04nb0405 systemd[1]: dev-disk-by\x2duuid-0cbf5dfd\x2db148\x2d4e4c\x2dae75\x2d981a4d62e11e.swap: Failed with result 'exit-code'.
Aug 10 01:07:25 bln04nb0405 systemd[1]: Failed to activate swap /dev/disk/by-uuid/0cbf5dfd-b148-4e4c-ae75-981a4d62e11e.
warning: error(s) occurred while switching to the new configuration

```
I tried switching the uuids around or having the same uuids in blkDev as in device but with no success. 


**Metadata**
```
- system: `"x86_64-linux"`
 - host os: `Linux 4.19.64, NixOS, 19.03.173251.56d94c8c69f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173251.56d94c8c69f, nixos-unstable-19.09pre186820.bf39fc17d46"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66406
