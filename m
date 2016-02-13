From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable networking.firewall by default
Date: Sat, 13 Feb 2016 02:22:21 +0000
Message-ID: <12957.c183562966@nixpkgs.nixlore.dev>
In-Reply-To: <12957@nixpkgs.nixlore.dev>
References: <12957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12957#issuecomment-183562966
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please just no. :-1:

Is implementing https://github.com/t-woerner/firewalld one way to _fix_ this? (Is it maybe not an ideal fit for NixOS because of it's design?) firewalld integrates well with network manager and allows you to have multiple switch-able zones (which are themselves individual configuration rule sets) which can be toggled without any of the reloading of kernel modules normally required to complete configuration changes.

> After all, if you want a service to be available to the world, the netfilter can't help you either and if you don't want it to be available, why enable the service (or listening to ::) in the first place?

Many have often wondered why we have this thing called dbus which does; _things_.
People are also asking why we need kdbus which as I understand it; does some other _things_.
Try adding a portcullis and a retractable bridge to each of the gates in your castle analogy (as would be the norm for most medieval castles) if you follow.

> Ports in applications or services are dynamic and therefore the port itself does not describe the use case.

From:
https://fedoraproject.org/wiki/FirewallD#Port_metadata_information_.28proposed_by_Lennart_Poettering.29

Whether to enable a firewall is often a question found in an operating system installer and I am yet to  use an installer where the option is disabled by default.
I think that if the consensus was that firewalls did not work then no one would use them anyway.
