From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What wrong with snat (nftables)?
Date: Fri, 07 Jul 2017 21:54:06 +0000
Message-ID: <27093.c313802178@nixpkgs.nixlore.dev>
In-Reply-To: <27093@nixpkgs.nixlore.dev>
References: <27093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27093#issuecomment-313802178
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant, you could use public ipv6 subnets inside your vpn instead of snat. Actually conntrack should have flows or something went wrong. It fails to track the connection that's why it does not translate back. I cannot tell why as it is working for me with `nftables` and the rules seems correct to me. You could also try `netmap`, which is some kind of symmetrical NAT and does not require state.
