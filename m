From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing ZFS on the initial boot
Date: Thu, 03 Jul 2014 00:40:30 +0000
Message-ID: <3125.c47854608@nixpkgs.nixlore.dev>
In-Reply-To: <3125@nixpkgs.nixlore.dev>
References: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47854608
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, "pool" is the name of the pool, but it's also a dataset.
Yes, you can just use "pool" as your root filesystem, that's what I do on all my systems, actually :)

Just be aware that the way you structure your dataset tree can be important because of manageability. For example, for most dataset properties, when you set a property on a dataset, by default the children datasets also inherit that property (but you may override that by setting the property directly on the children).
Also, I think "zfs snapshot -r ..." will atomically snapshot a filesystem and all its children, but I think you can't do that for sibling filesystems.
Also, you can't easily move a filesystem from one part of the dataset tree to another, especially if you have snapshots. So having "pool" as your root filesystem can have these kind of implications.

The reason we bother with legacy is that, at least a couple of months ago, "zfs mount -a" had a bug where it wouldn't mount the filesystems in the right order. So depending on the directory structure of your mountpoints, and probably whether you are mounting ZFS filesystems on top of non-ZFS filesystems or vice-versa, the "zfs-mount" service could fail.

On modern Linux systems such as NixOS, it's systemd who is responsible for mounting the filesystems. It is supposed to know about all filesystems, to ensure that they are always mounted in the right order, among other features (such as only starting a service when its mountpoint is available).

But in order to use systemd, you have to set the mountpoint property on your ZFS filesystems to "legacy", otherwise the "zfs-mount" will mount them (or, if you set it to "none", then neither systemd nor the "zfs-mount" service will be able to mount them).

Now you may ask, if systemd is responsible for mounting the filesystems, why do we have the zfs-mount service, then? It's merely because sometimes, especially if you're not experiencing mount ordering issues, it may be very convenient (and cheap) to create and/or destroy filesystems at will, without having to worry about changing the system configuration all the time.

For example, if you want to create a filesystem for every user (on a mail server, for instance), it's much easier to just run the commands "zfs create pool/home/user" and "zfs destroy pool/home/user" than having to modify the system configuration and then run "nixos-rebuild switch", especially if this is intended to run in an automated way (say, in a cloud server).

Although, I admit, this is not the strongest argument, so I personally could be persuaded to just remove the zfs-mount service if it causes much trouble... although, I think it would be better to actually fix the ordering issues instead, because it's a bit of a shame to lose a nice ZFS feature...
