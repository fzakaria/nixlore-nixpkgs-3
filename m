From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/redis: unbreak module, add test
Date: Sun, 01 Sep 2019 06:51:36 +0000
Message-ID: <67845.rc319745731@nixpkgs.nixlore.dev>
In-Reply-To: <67845.patch.ff2fd6c4e572@nixpkgs.nixlore.dev>
References: <67845@nixpkgs.nixlore.dev> <67845.patch.ff2fd6c4e572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67845#discussion_r319745731
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -218,7 +187,7 @@ in
>      };
>  
>      users.users.redis =
> -      { name = cfg.user;
> +      { name = "redis";

`name` doesn't need to be set here. AFAIK, it's implied by `users.users.redis`.
