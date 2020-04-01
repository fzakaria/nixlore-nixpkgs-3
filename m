From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-notes: mention that dhcpcd stopped giving IPv4 addresses to bridges
Date: Wed, 01 Apr 2020 11:00:05 +0000
Message-ID: <82295.c607181711@nixpkgs.nixlore.dev>
In-Reply-To: <82295@nixpkgs.nixlore.dev>
References: <82295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82295#issuecomment-607181711
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interfaces with useDHCP set should probably be added to allowInterfaces automatically…

The problem is, once you use `allowInterfaces`, there is no implicit discovery of interfaces anymore. Everything has to be explicitly listed in `allowInterfaces`. See [NixOS option](https://nixos.org/nixos/options.html#networking.dhcpcd.allowinterfaces) and `man 5 dhcpcd.conf` for this:
```man
     allowinterfaces pattern
             When discovering interfaces, the interface name must match pattern which is a space or comma
             separated list of patterns passed to fnmatch(3).  If the same interface is matched in
             denyinterfaces then it is still denied.
```
`networking.interfaces.<name?>.useDHCP` defaults to `true`, so a lot of people might have no config at all to use DHCP on their interfaces. I'm afraid this would break peoples setups more than it'd save them.

I think we should stick with informing people about the breakage in the release notes. Optionally we could throw an error if people had `networking.interfaces.<name?>.useDHCP` set on a bridge, as this makes never sense with the new dhcpcd version.
