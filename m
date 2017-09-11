From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Silently ignored networking.nameservers setting #29202
Date: Mon, 11 Sep 2017 06:09:16 +0000
Message-ID: <29205.rc137986147@nixpkgs.nixlore.dev>
In-Reply-To: <29205.rc137956701@nixpkgs.nixlore.dev>
References: <29205@nixpkgs.nixlore.dev> <29205.rc137956701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29205#discussion_r137986147
X-GitHub-Login: vcunat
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

The intention of this PR (apparently): only use nameservers from the explicit `nameservers` list and not `127.0.0.1`.

Side note: I added another resolver months ago and didn't realize we had this magic; I should amend `hasLocalResolver` for that.
