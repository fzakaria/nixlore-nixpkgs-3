From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkd: disallow useDHCP
Date: Mon, 23 Sep 2019 19:43:14 +0000
Message-ID: <69302.c534253723@nixpkgs.nixlore.dev>
In-Reply-To: <69302@nixpkgs.nixlore.dev>
References: <69302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69302#issuecomment-534253723
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth Thanks for the hint. I would prefer to add a `boot.initrd.network.useDHCP` or something under `boot.initrd.network.udhcpc.` for that use case if needed. But are you really running networkd with `networking.useDHCP` enabled so that this becomes a real issue?

Note that this module already invokes udhcpc for interfaces that have `useDHCP` explicitly set, which is also the way we plan to move forward.

Also note that initrd-network does neither use our scripted networking nor dhcpcd as we do later in the running system anyway. So for now I see no immediate reason to change the initrd-network to networkd even if we switch to it by default in stage2.
