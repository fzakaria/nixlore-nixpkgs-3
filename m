From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub should check if kernel/initrd/init exist while generating the grub.cfg
Date: Thu, 01 Sep 2016 07:20:40 +0000
Message-ID: <17531.c243996857@nixpkgs.nixlore.dev>
In-Reply-To: <17531@nixpkgs.nixlore.dev>
References: <17531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17531#issuecomment-243996857
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to implement this using `findmnt`, but it's tricky to filter our `/nix/store` bind mount:

```
$ findmnt --target /nix/store
TARGET     SOURCE                FSTYPE OPTIONS
/nix/store /dev/dm-0[/nix/store] btrfs  ro,noatime,ssd,space_cache,subvolid=5,subvol=/nix/store
```
