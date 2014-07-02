From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing ZFS on the initial boot
Date: Wed, 02 Jul 2014 13:38:47 +0000
Message-ID: <3125.c47776463@nixpkgs.nixlore.dev>
In-Reply-To: <3125@nixpkgs.nixlore.dev>
References: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47776463
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai The only thing the zfs-mount service does is "zfs mount -a" when starting (and "zfs umount -a" when shutting down). These commands try to automatically mount (and unmount) all ZFS filesystems from all imported ZFS pools, but they ignore filesystems that have the mountpoint property set to `legacy`.

If this service is failing due to a filesystem being already mounted, it probably means that some ZFS filesystem is not correctly configured.

What is the output of "zfs get -t filesystem mountpoint" on your system?
