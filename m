From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airsonic: Add virtualHost option to set up nginx virtual host
Date: Mon, 04 Feb 2019 21:46:20 +0000
Message-ID: <55024.rc253658782@nixpkgs.nixlore.dev>
In-Reply-To: <55024.patch.027d4188b27f@nixpkgs.nixlore.dev>
References: <55024@nixpkgs.nixlore.dev> <55024.patch.027d4188b27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55024#discussion_r253658782
X-GitHub-Login: fpletz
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

The default should be `null`, right?
