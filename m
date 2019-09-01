From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/redis: unbreak module, add test
Date: Sun, 01 Sep 2019 01:11:20 +0000
Message-ID: <67845.rc319740412@nixpkgs.nixlore.dev>
In-Reply-To: <67845.patch.ff2fd6c4e572@nixpkgs.nixlore.dev>
References: <67845@nixpkgs.nixlore.dev> <67845.patch.ff2fd6c4e572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67845#discussion_r319740412
X-GitHub-Login: aanderse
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

I suggest removing the `pidFile` option entirely as there is no code to ensure the directory exists or the `redis` user has permissions to write there, which could also cause breakage.
