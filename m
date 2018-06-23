From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Sat, 23 Jun 2018 17:56:44 +0000
Message-ID: <32588.c399697151@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-399697151
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if the same issue. After an update, boot started failing to mount multidevice btrfs / with 

```
 stage-1-init: mount: mounting /dev/disk/by-uuid/de267fb3-e908-4f94-8781-40fbda6790fe on /mnt-root/ failed: Invalid argument
 kernel: BTRFS error (device sdb6): open_ctree failed
 kernel: BTRFS error (device sdb6): failed to read the system array: -5
 kernel: BTRFS warning (device sdb6): devid 1 uuid 86b54406-c8d6-49aa-94bf-09d259b96b0c is missing
```


Looking at the logs with boot.trace on, apparently the problem is that "btrfs device scan" is being run before some HD initialization takes place. Putting "sleep 5s && btrfs device scan" on https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems/btrfs.nix#L74 avoids the problem. I thought the call to "udevadm settle" is supposed to force the scan to wait for device initialization, but apparently not.
