From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mounting /nix/store and updating grub results into unbootable system
Date: Fri, 14 Jul 2017 10:26:52 +0000
Message-ID: <14999.c315327098@nixpkgs.nixlore.dev>
In-Reply-To: <14999@nixpkgs.nixlore.dev>
References: <14999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14999#issuecomment-315327098
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It takes a path to a file in argument, and returns a struct (pardon my lack of  knowledge in proper perl vocabulary) containing information on the filesystem of the disk where this file lives : 
* `type` is the filesystem type (ext4, btrfs)
* `device` is the device file from where this filesystem can be mounted, for example `/dev/disk/by-uuid/f2eb657e-4c6c-4a53-b3db-67d1c4f7812d`
* `mount` is the mountpoint of the top of the filesystem of that device, excluding bind mounts because that early in the boot process, grub can't see those bind mounts

Hope it's clear and correct
