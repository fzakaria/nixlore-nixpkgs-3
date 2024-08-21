From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Wed, 21 Aug 2024 12:11:21 +0000
Message-ID: <23926.c2301900062@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-2301900062
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Technically not true still. IIRC boot entries remain after a collect-garbage call, though depending on whether your system copies the initrd or symlinks it, it wont affect your boot size at all. Point still stands that boot isnt cleaned up until activation, either via reboot or manually running it
> > 
> > 
> > Hm, then why does running ` sudo nix-collect-garbage --delete-old` solve the error?
> 
> It cant. I'm not sure if youre speaking from personal experience or from what the other uset said but it does not touch boot at all. That command ONLY affects the /nix/store. Actual boot cleanup occurs when the activation script fires, as that contains the actual logic for cleanup

Interesting. Yeah, I'm speaking from experience, which seems to be shared by others (https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-1987300455)
