From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] https-dns-proxy: init at unstable-20200419
Date: Tue, 03 Mar 2020 09:40:27 +0000
Message-ID: <81365.rc386899840@nixpkgs.nixlore.dev>
In-Reply-To: <81365.rc386502836@nixpkgs.nixlore.dev>
References: <81365@nixpkgs.nixlore.dev> <81365.rc386502836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81365#discussion_r386899840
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

I would not add any provider option at all. I think users should educate themselves, where they sent all their DNS queries to. I would rather link to https://github.com/curl/curl/wiki/DNS-over-HTTPS#publicly-available-servers in the documentation.
