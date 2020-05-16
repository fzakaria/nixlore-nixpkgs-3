From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.enableIPv6 is broken
Date: Sat, 16 May 2020 11:24:31 +0000
Message-ID: <87802.c629630690@nixpkgs.nixlore.dev>
In-Reply-To: <87802@nixpkgs.nixlore.dev>
References: <87802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87802#issuecomment-629630690
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `networking.enableIPv6` is just setting some `sysctl` values and hopes nothing else sets them back - which seems to be problematic in the case of both NetworkManager or networkd.

I don't think replacing it with a more drastical footgun (kernel module blacklisting, kernel cmdline) that also doesn't really work in all cases, or can possibly break other stuff would be an improvement either. Same goes for trying to patch around every possible userland that will set this too.

IMHO, if someone decides to disable IPv6, this should really be a sentient decision, taking into consideration the rest of the system configuration.

The [manual](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/configuration/ipv6-config.xml) already explains how to archieve "disabling IPv6" for an individual interface - I'd be inclined to remove the global `enableIPv6` NixOS module option (as it doesn't reliably work anyway), document the "all interfaces" `sysctl` in the current "single interface" section, and mention userland, with the examples of networkd and NetworkManager can set these back, while refering to their docs on how to disable IPv6 in these cases. WDYT?
