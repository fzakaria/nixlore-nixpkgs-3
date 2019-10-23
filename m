From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: remove 99-main.network
Date: Wed, 23 Oct 2019 10:15:09 +0000
Message-ID: <71790.c545373166@nixpkgs.nixlore.dev>
In-Reply-To: <71790@nixpkgs.nixlore.dev>
References: <71790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71790#issuecomment-545373166
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> :+1: in principle, but `networking.nameservers` will also cease to work. You might want to add that to the release notes.

`networking.nameservers` should still work, because enabling `networkd` also enables `resolved`, and inside there, we write `/etc/systemd/resolved.conf` configuring the global nameservers.

> Also, shouldn't we add assertions to make the use of these options eval errors like networking.useDHCP instead of silently disregarding them?

We already had assertions about global `useDHCP`, `defaultGateway`, `defaultGateway6` when `useNetworkd` is set to true - or was that in the context of the nameserver options?
