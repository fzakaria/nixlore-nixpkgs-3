From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sslh: make it possible (and the default) to listen on ipv6, plus regression test
Date: Sat, 18 Jan 2020 14:17:06 +0000
Message-ID: <77982.rc368229137@nixpkgs.nixlore.dev>
In-Reply-To: <77982.rc368228044@nixpkgs.nixlore.dev>
References: <77982@nixpkgs.nixlore.dev> <77982.rc368228044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77982#discussion_r368229137
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sslh.nix b/nixos/modules/services/networking/sslh.nix
> @@ -56,9 +60,9 @@ in
>        };
>  
>        listenAddress = mkOption {
> -        type = types.str;
> -        default = "0.0.0.0";
> -        description = "Listening address or hostname.";
> +        type = types.coercedTo types.str singleton (types.listOf types.str);
> +        default = [ "0.0.0.0" "[::]" ];

Found it: https://github.com/yrutschle/sslh/blob/49e8bff01bb544aea881622c593ca022ee820721/common.c#L173

IMO this should probably not be the case. Maybe the maintainers here know something.
