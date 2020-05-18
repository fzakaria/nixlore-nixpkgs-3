From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: allow setting a readable name for peers
Date: Mon, 18 May 2020 07:57:00 +0000
Message-ID: <71737.c630011790@nixpkgs.nixlore.dev>
In-Reply-To: <71737@nixpkgs.nixlore.dev>
References: <71737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71737#issuecomment-630011790
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't make it more sense to prefix the peer-specific unit name with the interface name, but keep the hash behind that?
Getting real human-readable peer names in here might be complicated, and probably a easier fix without any need for the user to supply more config would be telling what wireguard interface it belongs to.

Also, prefixing the peer-specific units with the wireguard interface name solves the unit file name clash, if we still add a `name` option for each peer.
