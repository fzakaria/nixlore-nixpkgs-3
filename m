From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fstab "user" and "users" options need setuid mount/umount commands
Date: Tue, 15 Sep 2015 07:37:02 +0000
Message-ID: <9848.c140307085@nixpkgs.nixlore.dev>
In-Reply-To: <9848@nixpkgs.nixlore.dev>
References: <9848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9848#issuecomment-140307085
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`man fstab`

Common for all types of file system are the options ''noauto'' (do not
mount when "mount -a" is given, e.g., at boot time), ''user'' (allow a user
to mount)

I think this is directly relevant and is the feature he is asking for here.
I don't know if udisks handles this now but it would require setuid to
mount if not.

On Tue, Sep 15, 2015 at 12:29 AM Vladimír Čunát notifications@github.com
wrote:

> I do think the main point of those fstab options is to be able to mount as
> a user. I'm not certain of extending our setuid usage for this (by default).
> 
> BTW, for you it's probably easier to add security.setuidPrograms into
> your configuration.nix than maintaining a patch atop nixpkgs.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9848#issuecomment-140304532.
