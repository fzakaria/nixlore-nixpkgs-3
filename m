From: "XA21X" <XA21X@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add ipvlan option
Date: Wed, 24 Oct 2018 13:58:18 +0000
Message-ID: <48753.c432668260@nixpkgs.nixlore.dev>
In-Reply-To: <48753@nixpkgs.nixlore.dev>
References: <48753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48753#issuecomment-432668260
X-GitHub-Login: XA21X
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You have a sandbox if you are using 18.09 or newer btw.

Missed that from the release notes, although I was using 18.03 for the tests instead of the 18.09 server where I'm using these changes. Thanks for reminding me to upgrade! :)

> I think dhcpcd does use mac addresses while networkd uses duid by default for dhcp.

I've looked through the documentation for dhcpcd and networkd which confirms that only the latter defaults to DUID, but I'm still not sure how networkd's implementation works. If I assume it's similar to dhcpcd, the DUID is generated from some machine UUID which should remain constant for a given VM, and the IAID should also be the same because the ipvlan has the same MAC as *eth1*, which *should* result in a conflict, but it doesn't.
