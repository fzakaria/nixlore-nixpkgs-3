From: "gwitmond" <gwitmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Silently ignored networking.nameservers setting #29202
Date: Mon, 11 Sep 2017 18:45:47 +0000
Message-ID: <29205.rc138157285@nixpkgs.nixlore.dev>
In-Reply-To: <29205.rc137956701@nixpkgs.nixlore.dev>
References: <29205@nixpkgs.nixlore.dev> <29205.rc137956701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29205#discussion_r138157285
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -9,7 +9,7 @@ let
>    cfg = config.networking;
>    dnsmasqResolve = config.services.dnsmasq.enable &&
>                     config.services.dnsmasq.resolveLocalQueries;
> -  hasLocalResolver = config.services.bind.enable || dnsmasqResolve;
> +  hasLocalResolver = cfg.nameservers == [] && ( config.services.bind.enable || dnsmasqResolve );

@peti: When 'nameservers' is empty, it follows the old behaviour. That is: it sets 'nameserver = 127.0.0.1' in networking.nix when either services.bind.enable == true or services.dnsmasq.resolveLocalQueries == true at https://github.com/gwitmond/nixpkgs/blob/4b8c7065e2d9f2961855e7ed2cd51b4bbb6d5f11/nixos/modules/config/networking.nix#L241

If neither networking.nameservers is set nor either of those services, it defaults to standard behaviour.

@vcunat: Indeed, my goal is to give the user specified nameservers priority over any automatic ones.
