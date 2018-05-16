From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] systemd.network: module fixes
Date: Wed, 16 May 2018 06:34:02 +0000
Message-ID: <40573.rc188515174@nixpkgs.nixlore.dev>
In-Reply-To: <40573.patch.69c091096769@nixpkgs.nixlore.dev>
References: <40573@nixpkgs.nixlore.dev> <40573.patch.69c091096769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40573#discussion_r188515174
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -96,7 +96,7 @@ let
>        "Description" "DHCP" "DHCPServer" "IPForward" "IPMasquerade" "IPv4LL" "IPv4LLRoute"
>        "LLMNR" "MulticastDNS" "Domains" "Bridge" "Bond" "IPv6PrivacyExtensions"
>      ])
> -    (assertValueOneOf "DHCP" ["both" "none" "v4" "v6"])

Nitpick about the commit message: 
It's that those were wrong. They were simply not being documented anymore. As per systemd policy you do not (immediately) remove those old options but instead drop them from the documentation ;-)

https://github.com/systemd/systemd/blob/master/src/network/networkd-network.c#L832-L840
