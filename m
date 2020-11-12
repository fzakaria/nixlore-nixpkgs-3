From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] IPv6 containers and NAT
Date: Thu, 12 Nov 2020 19:41:22 +0000
Message-ID: <6208.c726298989@nixpkgs.nixlore.dev>
In-Reply-To: <6208@nixpkgs.nixlore.dev>
References: <6208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6208#issuecomment-726298989
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would still be useful to me. I am routing all my v4 and v6 traffic through my server via WireGuard, and I'd like to use masquerading for both protocols.

Currently I'm doing something like
```nix
{ # networking.nat
  enable = true;
  externalInterface = "ens3";
  internalIPs = [ "10.42.0.0/16" ];
  extraCommands = "ip6tables -w -t nat -A nixos-nat-post -s fd42::/16 -o ens3 -j MASQUERADE";
}
```
which is not very symmetrical.

Should I open a new issue/PR?
