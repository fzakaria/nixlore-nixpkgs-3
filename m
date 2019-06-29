From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpfpm: revert #63156
Date: Sat, 29 Jun 2019 21:06:43 +0000
Message-ID: <63931.rc298811238@nixpkgs.nixlore.dev>
In-Reply-To: <63931.patch.278d867a9b50@nixpkgs.nixlore.dev>
References: <63931@nixpkgs.nixlore.dev> <63931.patch.278d867a9b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63931#discussion_r298811238
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
> @@ -512,14 +512,12 @@ let
>  
>      services.phpfpm.pools = mkIf (cfg.pool == "${poolName}") {
>        "${poolName}" = {
> -        socketName = "${poolName}";
> -        phpPackage = pkgs.php;
> -        user = "${config.services.nginx.user}";
> -        group = "${config.services.nginx.group}";
> +        listen = "/var/run/phpfpm/${poolName}.sock";

Can you move that to /run as well?
