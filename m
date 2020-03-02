From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] https-dns-proxy: init at unstable-20200419
Date: Mon, 02 Mar 2020 16:30:08 +0000
Message-ID: <81365.rc386502836@nixpkgs.nixlore.dev>
In-Reply-To: <81365@nixpkgs.nixlore.dev>
References: <81365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81365#discussion_r386502836
X-GitHub-Login: Mic92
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

I am against hard coding this. Also this limits support to ipv4.
Can we just leave this open? I for example run `https://dns.thalheim.io/dns-query`.
In an option an example for cloudflare or google could be listed though.
However I would leave it up to to the user to make a choice explicitly.
