From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: start dhcpcd even when defaultGateway6 is set
Date: Mon, 19 Feb 2018 19:32:59 +0000
Message-ID: <35064.rc169157784@nixpkgs.nixlore.dev>
In-Reply-To: <35064.patch.e0930a190108@nixpkgs.nixlore.dev>
References: <35064@nixpkgs.nixlore.dev> <35064.patch.e0930a190108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35064#discussion_r169157784
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -155,8 +155,7 @@ in
>  
>      systemd.services.dhcpcd = let
>        cfgN = config.networking;
> -      hasDefaultGatewaySet = (cfgN.defaultGateway != null && cfgN.defaultGateway.address != "")
> -                          || (cfgN.defaultGateway6 != null && cfgN.defaultGateway6.address != "");
> +      hasDefaultGatewaySet = (cfgN.defaultGateway != null && cfgN.defaultGateway.address != "");

That this is invalid too -- this would prevent starting dhcpcd for resolving IPv6 addresses before declaring a network online if IPv4 gateway is set. We probably want `network-online.target` to signify that both stacks are ready.
