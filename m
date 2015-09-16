From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fstab "user" and "users" options need setuid mount/umount commands
Date: Wed, 16 Sep 2015 04:41:50 +0000
Message-ID: <9848.c140625343@nixpkgs.nixlore.dev>
In-Reply-To: <9848@nixpkgs.nixlore.dev>
References: <9848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9848#issuecomment-140625343
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, let's see if Github is any happier with this quoting style... (edit: @vcunat tried old quoting style)

> BTW, for you it's probably easier to add `security.setuidPrograms` into your `configuration.nix` than maintaining a patch atop nixpkgs.

Aye, it makes more sense, although it's six of one, half a dozen of
the other, already having nixpkgs.git and nixos-etc.git and forgetting
to make sure they're on corresponding branches sometimes :).

> I don't know if udisks handles this now but it would require setuid to mount if not.

Udisks ignores user/users completely, and quoting udisks(8):

> By default, logged-in users in active log-in sessions are permitted to perform operations (for example, mounting, unlocking or modifying) on devices attached to the seat their session is on.

So yes you can use udisksctl as long as your session is active, and
you only use the device path.  This is more permissive than fstab in
that users can mount devices that aren't in fstab.

One possible argument against is that NixOS modules' list options are
additive by nature; I'm not sure if it's possible to specify a value
to remove?

Vladimír, Eelco, what do you think of fstab generation asserting
setuid mount/umount then?  It should abort if it knows that part of
fstab is not going to work.
