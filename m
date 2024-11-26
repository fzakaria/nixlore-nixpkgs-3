From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Tue, 26 Nov 2024 19:16:57 +0000
Message-ID: <3702.c2501738461@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-2501738461
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arjan-s @dschrempf 
Now that you mention: I have a user timer for changing wallpapers, and indeed it doesn't start after reboot.
I don't have linger on those hosts, since these are not servers and indeed I _don't_ need user services that survive login for them (they're "interactive only" so to speak), but I _do_ expect timers to start automatically. 

In other words, it seems counter-intuitive to have user-timers depend on linger, but I guess `startServices` would be acceptable if it works as expected; does it after boot/login though?
