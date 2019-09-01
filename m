From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: disable transparent huge pages (TLP) before starting Redis
Date: Sun, 01 Sep 2019 06:58:50 +0000
Message-ID: <67768.rc319745959@nixpkgs.nixlore.dev>
In-Reply-To: <67768.rc319741203@nixpkgs.nixlore.dev>
References: <67768@nixpkgs.nixlore.dev> <67768.rc319741203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67768#discussion_r319745959
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -40,7 +40,12 @@ in
> [...]
>          type = types.bool;
>          default = false;
> -        description = "Whether to enable the Redis server.";
> +        description = ''
> +          Whether to enable the Redis server. Note that the NixOS module for
> +          Redis disables kernel support for Transparent Huge Pages (THP),
> +          because this features causes major performance problems for Redis,
> +          e.g. (https://redis.io/topics/latency).

Yes, that is true. I'll add it ASAP.
