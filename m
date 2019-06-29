From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpfpm: revert #63156
Date: Sat, 29 Jun 2019 21:06:28 +0000
Message-ID: <63931.rc298811231@nixpkgs.nixlore.dev>
In-Reply-To: <63931.patch.278d867a9b50@nixpkgs.nixlore.dev>
References: <63931@nixpkgs.nixlore.dev> <63931.patch.278d867a9b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63931#discussion_r298811231
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix b/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
> @@ -1,6 +1,7 @@
>  { config, lib, pkgs, ... }: with lib; let
>    cfg = config.services.icingaweb2;
>    poolName = "icingaweb2";
> +  phpfpmSocketName = "/var/run/phpfpm/${poolName}.sock";

Can you move that to /run as well?
