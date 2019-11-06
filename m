From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: Disable hugepages for redis via sysctl and not via a systemd-oneshot
Date: Wed, 06 Nov 2019 21:34:08 +0000
Message-ID: <71584.rc343339471@nixpkgs.nixlore.dev>
In-Reply-To: <71584.rc343319897@nixpkgs.nixlore.dev>
References: <71584@nixpkgs.nixlore.dev> <71584.rc343319897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71584#discussion_r343339471
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -186,9 +186,9 @@ in
> [...]
>    config = mkIf config.services.redis.enable {
>  
> -    boot.kernel.sysctl = mkIf cfg.vmOverCommit {
> -      "vm.overcommit_memory" = "1";
> -    };
> +    boot.kernel.sysctl = {
> +      "vm.nr_hugepages" = "0";
> +    } // mkIf cfg.vmOverCommit { "vm.overcommit_memory" = "1"; };

Ah, I didn't know that. What is the explanation?
