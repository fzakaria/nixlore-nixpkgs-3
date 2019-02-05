From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airsonic: Add virtualHost option to set up nginx virtual host
Date: Tue, 05 Feb 2019 08:13:20 +0000
Message-ID: <55024.rc253764775@nixpkgs.nixlore.dev>
In-Reply-To: <55024.rc253658782@nixpkgs.nixlore.dev>
References: <55024@nixpkgs.nixlore.dev> <55024.rc253658782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55024#discussion_r253764775
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
> @@ -25,6 +25,14 @@ in {
>          '';
>        };
>  
> +      virtualHost = mkOption {
> +        type = types.nullOr types.str;
> +        default = "airsonic";

tt-rss uses a default of `"tt-rss"`. Having said that, `null` is probably a better default choice.
