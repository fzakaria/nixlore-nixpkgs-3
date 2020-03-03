From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] https-dns-proxy: init at unstable-20200419
Date: Tue, 03 Mar 2020 01:07:53 +0000
Message-ID: <81365.rc386744456@nixpkgs.nixlore.dev>
In-Reply-To: <81365.rc386502836@nixpkgs.nixlore.dev>
References: <81365@nixpkgs.nixlore.dev> <81365.rc386502836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81365#discussion_r386744456
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/https-dns-proxy.nix b/nixos/modules/services/networking/https-dns-proxy.nix
> @@ -0,0 +1,86 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.services.https-dns-proxy;
> +
> +  providerCfg =
> +    if cfg.provider == "cloudflare"

Instead of using `custom`, it's IMHO better to just make `provider` and (something like) `dnsUrl` mutually exclusive options.
