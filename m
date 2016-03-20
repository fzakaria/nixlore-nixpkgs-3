From: "Axiomatic-" <Axiomatic-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apulse doesnt work w/ skype
Date: Sun, 20 Mar 2016 18:36:12 +0000
Message-ID: <13895.c198984580@nixpkgs.nixlore.dev>
In-Reply-To: <13895@nixpkgs.nixlore.dev>
References: <13895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13895#issuecomment-198984580
X-GitHub-Login: Axiomatic-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible for Skype to pull in the correct apulse on its own?

I would assume so, possibly detect when `hardware.pulseaudio.enable` is set to `true`, do not pull apulse, when it is not set then pull apulse. This has a downside though, it will add the 32-bit version of apulse, when some people may not want this (as they use apulse with other programs). On Arch Linux the AUR package moves apulse to apulse32 when installing it for the 32-bit version.[1]  So I suppose one could create a apulse32 alias?

It would be simpler if someone just added that when you want to use apulse in conjunction with Skype, you need the 32-bit version of apulse, to the Nix Wiki though.

[1]https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=lib32-apulse
