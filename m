From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: start dhcpcd even when defaultGateway6 is set
Date: Mon, 19 Feb 2018 19:39:48 +0000
Message-ID: <35064.rc169158830@nixpkgs.nixlore.dev>
In-Reply-To: <35064.rc169157784@nixpkgs.nixlore.dev>
References: <35064@nixpkgs.nixlore.dev> <35064.rc169157784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35064#discussion_r169158830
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

Nope, you actually have an advantage of yours: you also fix `hasDefaultGatewaySet` in `network-interface-scripted.nix` which I didn't know was there :3 I think it's better to unify those as a hidden NixOS option...
