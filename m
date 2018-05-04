From: "ngortheone" <ngortheone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS KVM instances fail to boot because NVMe device doesn't appear
Date: Fri, 04 May 2018 14:12:43 +0000
Message-ID: <39867.c386614225@nixpkgs.nixlore.dev>
In-Reply-To: <39867@nixpkgs.nixlore.dev>
References: <39867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39867#issuecomment-386614225
X-GitHub-Login: ngortheone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some digging and found a few interesting facts.
I modified `stage-1-init.sh`.  Added 3 debug commands into `waitDevice` funciton
* find /dev/disk
* find /dev/nvm*
* lsblk -o name,mountpoint,label,size,uuid

So every second that it waits for device to appear it prints the output of these commands and here is what I see before `waitDevice` is called
```
...
starting device mapper and LVM...
DEBUG: find /dev/disk
find: /dev/disk: No such file or directory
DEBUG: find /dev/nvm*
/dev/nvme0
...
```
There is no block device present, only char device 
`File: /dev/nvme0  Size: 0         Blocks: 0          IO Block: 4096   character special file`

And then it starts waiting for device:
```
waiting for device /dev/disk/by-label/nixos to appear...
DEBUG: find /dev/disk
find: /dev/disk: No such file or directory
DEBUG: find /dev/nvm*
/dev/nvme0
/dev/nvme0n1
/dev/nvme0n1p1
DEBUG: lsblk -o name,mountpoint,label,size,uuid
NAME        MOUNTPOINT LABEL  SIZE UUID
nvme0n1                       200G 
`-nvme0n1p1                     2G 
...
```
I see that block device has appeared. But it has no uuid, lablel and it was not picked up by udev - so no links were created in `/dev/disk-by*`

The issue at hand looks similar to what CoreOS folks have too https://github.com/coreos/bugs/issues/2371


P.S. Later I added the following commands to the same `waitDevice` func in attempt to force udev/kernel to re-initialize device, but it did not help a bit
* rmmod nvme
* rmmod nvme_core
* modprobe nvme_core
* modprobe nvme
* udevadm control --reload-rules && udevadm trigger
* udevadm settle
