From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Thu, 01 Mar 2018 19:42:55 +0000
Message-ID: <35841.rc171671901@nixpkgs.nixlore.dev>
In-Reply-To: <35841.patch.6e78964b2cbe@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev> <35841.patch.6e78964b2cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#discussion_r171671901
X-GitHub-Login: andir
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

I am (and never was, so far) happy with how this worked.

Let me quote the `DHCP=` option from `systemd.network`:

        DHCP=
           Enables DHCPv4 and/or DHCPv6 client support. Accepts "yes", "no",
           "ipv4", or "ipv6".

           Note that DHCPv6 will by default be triggered by Router Advertisement,
           if that is enabled, regardless of this parameter. By enabling DHCPv6
           support explicitly, the DHCPv6 client will be started regardless of the
           presence of routers on the link, or what flags the routers pass. See
           "IPv6AcceptRA=".

The painpoint for me is the fact that we will enable DHCPv6. DHCPv6 is not the default way of configuring IPv6. It will not hurt (most people, anyway).

I would prefer having an option to specify the IPv6 DHCP configuration on it's own. 

What do you think of having `useDHCP` which enables two (new) options: `useDHCPv4` & `useDHCPv6`? Whoever cares about such details (like me) can then use the specific protocol switch to configure it.

Or, maybe just allow `useDHCP` to be an `types.nullOr enum [ "off" "ipv6" "ipv4" "both" ];`?

Opinions?
