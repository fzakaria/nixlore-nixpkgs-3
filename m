From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Sat, 28 Sep 2019 13:46:06 +0000
Message-ID: <69414.c536191346@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-536191346
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure that we need to take a more careful look especially since networkd takes ownership of  the veth-pairs nixos-container makes by default. Weird things might happen that we currently don't test for.  E.g. DHCP will be on by default and networkd is handing out IPs on the container interface, eventhough `nixos-container` sets `useDHCP = false;`
