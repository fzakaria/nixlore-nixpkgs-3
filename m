From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: point to latests longterm kernel 3.18
Date: Sat, 28 Mar 2015 23:20:19 +0000
Message-ID: <6858.c87329168@nixpkgs.nixlore.dev>
In-Reply-To: <6858@nixpkgs.nixlore.dev>
References: <6858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6858#issuecomment-87329168
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington Yes, that's correct. There's really not much we can do about this, as there doesn't exist any archive of old patches[1]. There are two grsec branches: 'unstable', which tracks the latest 'mainline' Linux release (for the most part), and 'stable', which tracks specific, older kernels marked 'stable' by the developers, like 3.2, or 3.14. Not every Linux -stable release has a grsec release. These are the options we have, meaning the kernel version necessarily deviates if we want `linuxPackages` to always track the latest `stable` (3.18, in this case). The alternative is that `linuxPackages` is always synced to the most recent grsec stable release, which in this case would be 3.14.

So divergence here isn't really an issue, I'd say. Also, it's not clear to me what the grsec release schedule is like anyway - the next stable grsec kernel may be 4.0, or 4.2, or whatever we choose to ship in 15.10, or not. So we'll have to figure this out down the road, I think...

[1] Actually, there might be a mirror maintained by the Hardened Gentoo people, but I can't remember where their sources are... Alternatively, I've been meaning to setup a grsec patches -> git mirror for a while.
