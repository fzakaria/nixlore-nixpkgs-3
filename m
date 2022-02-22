From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/{firewall,nat}: Standardize around an iptables-restore / nftables solution
Date: Tue, 22 Feb 2022 23:05:47 +0000
Message-ID: <4155.c1048295371@nixpkgs.nixlore.dev>
In-Reply-To: <4155@nixpkgs.nixlore.dev>
References: <4155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-1048295371
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to atomically replace individual *tables* inside nftables?

The currently proposed `iptables-{save,restore}` approach indeed has a lot of problems, similar to [exclusively replacing all nftable rules in our nftables module](https://github.com/NixOS/nixpkgs/issues/161428) - there's many different things in the system, except from the NixOS firewall with legitimate cases to insert things into the firewall.

If that's possible, one way out of this could be to have a NixOS-firewall specific nftables table. Other things could still mock around with `iptables` or their own nftables table, but they would stomp less on each others' feet.
