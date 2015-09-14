From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fstab "user" and "users" options need setuid mount/umount commands
Date: Mon, 14 Sep 2015 20:23:28 +0000
Message-ID: <9848.c140195648@nixpkgs.nixlore.dev>
In-Reply-To: <9848@nixpkgs.nixlore.dev>
References: <9848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9848#issuecomment-140195648
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm using both `user,users` and everything works.

What do you mean, how are you mounting it?  It doesn't work with
util-linux's mount command with those flags in fstab, e.g.

```
    fileSystems."/mnt/usb" = { options = "noauto,user,users"; }

    $ mount /mnt/usb
    mount: must be superuser to use mount
```

> I don't think we should make mount setuid. The modern approach is to
> use udisks.

What's wrong with the existing approach?  You're still communicating
with a process that has root.  I understand wanting to minimize the
number of setuid binaries on the system, but I think the risk is low
given the maturity of util-linux.  DEs integrate with udisks, but I
would think this would more be hit by WM and CLI users, and for my use
case, enabling this seems simpler than switching to udisks.
Configuring fstab is way simpler than configuring polkit, and also
udisksctl doesn't seem to support mounting by mountpoint.  It
shouldn't take a mounting daemon to mount filesystems as a user.  So
much needless complexity :(.

If you don't want to support this, then I'll respect that; at least
it's a simple setting to maintain.  I do wish there had been some
indication of what was wrong so I didn't have to investigate.  Perhaps
fstab generation should fail if it contains one of these options and
mount and umount aren't setuid.  I'd suggest a configuration option
for this setuid, but that would be more code than simply adding mount
and umount to security.setuidPrograms, and that seems silly.

(edit: edit-and-save to fix Github's horrible initial parse of my email)
(edit: okay never mind, it looks okay in Preview but it doesn't fix it when not editing, sorry)
(@vcunat edit: fixed quoted text at least by removing header lines)
