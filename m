From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Silently ignored networking.nameservers setting #29202
Date: Sun, 10 Sep 2017 18:35:46 +0000
Message-ID: <29205.rc137956701@nixpkgs.nixlore.dev>
In-Reply-To: <29205@nixpkgs.nixlore.dev>
References: <29205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29205#discussion_r137956701
X-GitHub-Login: peti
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

What exactly happens here when `nameservers` is *not* empty?
