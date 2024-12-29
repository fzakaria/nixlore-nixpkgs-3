From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Sun, 29 Dec 2024 19:45:09 +0000
Message-ID: <69414.c2564822623@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-2564822623
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info fpletz. That all sounds great. To date, my direction has been to continue this hard fork of the existing container infrastructure rather than migrate the existing stuff, only because I assumed from the start that there was some exploration made before my time. If it is is a feasible option, I would be keen to explore it also.

Right now though, the fork in my repo is almost feature complete. One thing I could definitely do with help is the network configuration side of things, as my knowledge of all things networking is limited. Between when Max wrote the first POC and now, there have been a number of improvements in systemd itself. Namely, the ipv6 stack got router advertisement and NAT support, and I don't think radvd is necessary any more. Testing this theory was my motive for getting the test suite working again. If you have anything to share from your own research I'd be keen to hear it.

The other benefit to this being a hard fork is the fact that it can (mostly) live in a separate flake/repo, with only the small changes in #216025 required in nixpkgs. This makes it really easy for people to try it out.

One last thing I have been thinking about is the use of imperative containers on non-NixOS systems. I haven't tested it yet, but throughout the implementation there is nothing specific to NixOS there. I think it would be really interesting to support this and offer NixOS Nspawn containers as an option on any systemd platform. There's some really interesting use cases that opens up, but perhaps I'm being too bullish :wink:
