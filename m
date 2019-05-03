From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add background option to dhcpcd
Date: Fri, 03 May 2019 22:44:15 +0000
Message-ID: <58526.c489262499@nixpkgs.nixlore.dev>
In-Reply-To: <58526@nixpkgs.nixlore.dev>
References: <58526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58526#issuecomment-489262499
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dhcpcd actually has various other possible configurations regarding waiting:

`man dhcpcd`:
> If any interface reports a working carrier then dhcpcd will try and obtain a lease before forking to the background, otherwise it will fork right away.  This behaviour can be modified with the -b, --background and -w, --waitip options.

> --waitip=[4 | 6]
>               Wait for an address to be assigned before forking to the background.  4 means wait for an IPv4 address to be assigned.  6 means wait for an IPv6 address to be assigned.  If no argument is given, dhcpcd will wait for any address protocol to be assigned.  It is possible to wait for more than one address protocol and dhcpcd will only fork to the background when all waiting conditions are satisfied.

So perhaps we should have a multiway option e.g.
```
dhcpcd.wait = one of {"never", "if-network-up", "any", "ipv4", "ipv6", "both"}
```

See also https://github.com/NixOS/nixpkgs/pull/44524#issuecomment-410673195
> @Mic92 The dhcpcd unit already activates `network-online.target` if a lease has been obtained but unfortunately does this on IPv6 or IPv4. So `network-online.target` may be activated without an IPv4 default route if IPv6 succeeds first.
> 
> Dhcpcd can be configured to either wait for IPv4 or IPv6 but this will break IPv4-only or IPv6-only systems. Not sure what we should do here without introducing new options and rethinking the NixOS networking autoconfiguration logic.
