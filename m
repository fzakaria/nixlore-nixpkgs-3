From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Thu, 01 Mar 2018 21:11:49 +0000
Message-ID: <35841.rc171694886@nixpkgs.nixlore.dev>
In-Reply-To: <35841.rc171671901@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev> <35841.rc171671901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#discussion_r171694886
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -12,7 +12,13 @@ let
> [...]
>      ++ optionals cfg.enableIPv6 i.ipv6.addresses;
>  
> -  dhcpStr = useDHCP: if useDHCP == true || useDHCP == null then "both" else "none";
> +  dhcpStr = useDHCP:
> +    if useDHCP == true || useDHCP == null
> +    then
> +      if cfg.enableIPv6
> +      then "both"

Very good observation indeed. I think I got confused because `both` is not a valid option....

 My goad writing this was to only not enable DHCPv6 if it was not strictly needed. What I needed in my case, was to use `DHCP=ipv4` so that there was that the interface would get stuck in  the configuring state.

I don't think the use of `networking.enableIPv6 = false` is mainstream, the only reason I used it is to work around problems like https://github.com/coreos/bugs/issues/1419.
