From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/redis: unbreak module, add test
Date: Sun, 01 Sep 2019 06:54:23 +0000
Message-ID: <67845.rc319745795@nixpkgs.nixlore.dev>
In-Reply-To: <67845.patch.ff2fd6c4e572@nixpkgs.nixlore.dev>
References: <67845@nixpkgs.nixlore.dev> <67845.patch.ff2fd6c4e572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67845#discussion_r319745795
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -285,6 +285,13 @@ with lib;
> [...]
>  
> +    # Redis
> +    (mkRemovedOptionModule [ "services" "redis" "user" ] "The redis module now is hardcoded to the redis user.")
> +    (mkRemovedOptionModule [ "services" "redis" "dbpath" ] "The redis module now uses /var/lib/redis as data directory.")
> +    (mkRemovedOptionModule [ "services" "redis" "dbFilename" ] "The redis module now uses /var/lib/redis/dump.rdb as database dump location.")
> +    (mkRemovedOptionModule [ "services" "redis" "appendOnlyFilename" ] "This option was never used.")
> +    (mkRemovedOptionModule [ "services" "redis" "pidFile" ] "This option was removed.")
> +

Personally, I am in favor of removing those options. I fear there might be push-back, though.
