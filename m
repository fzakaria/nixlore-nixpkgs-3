From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: Disable hugepages for redis via sysctl and not via a systemd-oneshot
Date: Fri, 08 Nov 2019 14:39:51 +0000
Message-ID: <71584.rc344203624@nixpkgs.nixlore.dev>
In-Reply-To: <71584.rc343319897@nixpkgs.nixlore.dev>
References: <71584@nixpkgs.nixlore.dev> <71584.rc343319897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71584#discussion_r344203624
X-GitHub-Login: flokli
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

followed up in https://github.com/NixOS/nixpkgs/pull/73049.
