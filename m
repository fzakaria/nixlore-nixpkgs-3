From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/redis: unbreak module, add test
Date: Sun, 01 Sep 2019 01:17:24 +0000
Message-ID: <67845.rc319740488@nixpkgs.nixlore.dev>
In-Reply-To: <67845.rc319740412@nixpkgs.nixlore.dev>
References: <67845@nixpkgs.nixlore.dev> <67845.rc319740412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67845#discussion_r319740488
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -50,15 +50,9 @@ in
> [...]
> -        default = "redis";
> -        description = "User account under which Redis runs.";
> -      };
> -
>        pidFile = mkOption {
>          type = types.path;
> -        default = "/var/lib/redis/redis.pid";
> +        default = "/run/redis/redis.pid";

right - I doubt anybody is using pidfiles…
