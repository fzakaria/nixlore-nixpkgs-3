From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/*: Add types to the database module options
Date: Mon, 30 Dec 2019 02:26:55 +0000
Message-ID: <76667.rc361887530@nixpkgs.nixlore.dev>
In-Reply-To: <76667.patch.815eaf580f3f@nixpkgs.nixlore.dev>
References: <76667@nixpkgs.nixlore.dev> <76667.patch.815eaf580f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76667#discussion_r361887530
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -46,16 +46,12 @@ in
> [...]
> -          Whether to enable the Redis server. Note that the NixOS module for
> -          Redis disables kernel support for Transparent Huge Pages (THP),
> -          because this features causes major performance problems for Redis,
> -          e.g. (https://redis.io/topics/latency).
> -        '';
> -      };
> +      enable = mkEnableOption ''
> +        Whether to enable the Redis server. Note that the NixOS module for

`mkEnableOption`'s description is basically `Whether to enable <name>`, while `<name>` is the first argument passed to `mkEnableOption`. Thereforce I think that your text might seem rather confusing when looking at it from the manual. I'd suggest that you either adjust your text or that you do e.g. `(mkEnableOption "opt-name") // { description = ''A little more details''; }`.
