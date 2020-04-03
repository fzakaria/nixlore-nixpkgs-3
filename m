From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-notes: mention that dhcpcd stopped giving IPv4 addresses to bridges
Date: Fri, 03 Apr 2020 22:02:02 +0000
Message-ID: <82295.c608707677@nixpkgs.nixlore.dev>
In-Reply-To: <82295@nixpkgs.nixlore.dev>
References: <82295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82295#issuecomment-608707677
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have this same setup, and as of my current nixpkgs version of b0c2858 it seems to work if you set networking.useDHCP = false; as the manpage of configuration.nix suggests.

@kyren Thanks for the hint! The logic that configures an explicit list of interfaces if `notworking.useDHCP = false` is defined in [`modules/services/networking/dhcpcd.nix`](https://github.com/NixOS/nixpkgs/blob/release-20.03/nixos/modules/services/networking/dhcpcd.nix#L33).

> ...it does it seems easier to suggest changing the networking.useDHCP setting rather than networking.dhcpcd.allowInterfaces.

I agree and will change the PR accordingly.
