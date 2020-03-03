From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] https-dns-proxy: init at unstable-20200419
Date: Tue, 03 Mar 2020 00:19:11 +0000
Message-ID: <81365.rc386730065@nixpkgs.nixlore.dev>
In-Reply-To: <81365.rc386502836@nixpkgs.nixlore.dev>
References: <81365@nixpkgs.nixlore.dev> <81365.rc386502836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81365#discussion_r386730065
X-GitHub-Login: peterhoeg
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

How about a `custom` option? So cf, google or custom and you then need to provide the servers yourself?
