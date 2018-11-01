From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinc: remove unnecessary networking.interfaces
Date: Thu, 01 Nov 2018 00:30:31 +0000
Message-ID: <48682.c434892171@nixpkgs.nixlore.dev>
In-Reply-To: <48682@nixpkgs.nixlore.dev>
References: <48682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48682#issuecomment-434892171
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly it also caused long delays on machines with gigabit ethernet and no dependencies on dns.
I also studied the code a bit and as I understood it, it seems to be the very first thing after creating tun/tap to also run `tinc-up` no matter if any other peer is connected or not: https://github.com/gsliepen/tinc/blob/228a03aaa707a5fcced9dd5148a4bdb7e5ef025b/src/net_setup.c#L866 So from my point of view `tinc-up` could be used for device setup at least also some people would prefer their existing modules
