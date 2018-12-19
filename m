From: "SmilingHorse" <SmilingHorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nouveau needs video decode firmwares from the nvidia driver
Date: Wed, 19 Dec 2018 15:05:12 +0000
Message-ID: <51944.c448626877@nixpkgs.nixlore.dev>
In-Reply-To: <51944@nixpkgs.nixlore.dev>
References: <51944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51944#issuecomment-448626877
X-GitHub-Login: SmilingHorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You make a lot of good points. But the thing is, I've already tested it on Arch and wayland worked rather well decoding videos and the likes. Though I didn't really do any 3d since I don't care much for games...

Open source wise, hardware accelerated video decoding is already closed source DRMed proprietary silicon so even Intel's open source drivers are just wrappers around black boxes when it comes to this.

As for finding the time, yeah I can't really say anything about that. I can only comment that Arch's package basically went unaltered since 2015 so I think it shouldn't be too difficult or time consuming? Like, instead of modifying the Nvidia package, maybe it would be easier to derive a nouveau-tainted package or the likes and just have that pull that specific nvidia blob and extract the relevant decoders using that script they're using... Well, just something to consider I guess.

Anyhow, thanks for the straight answer. I'll try making due with the legacy340 and X on this machine with Nix. It's an old machine so it might die before I'm forced to switch to Arch anyhow :D
