From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awstats: refactor module
Date: Sat, 23 Nov 2019 12:17:32 +0000
Message-ID: <73959.rc349870358@nixpkgs.nixlore.dev>
In-Reply-To: <73959.patch.dade94cdb995@nixpkgs.nixlore.dev>
References: <73959@nixpkgs.nixlore.dev> <73959.patch.dade94cdb995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73959#discussion_r349870358
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/awstats.nix b/nixos/modules/services/logging/awstats.nix
> @@ -4,31 +4,130 @@ with lib;
> [...]
> +      description = "The directory where awstats data will be stored.";
>      };
> 
> -    extraConfig = mkOption {
> -      type = types.lines;
> -      default = "";
> -      description = "Extra configuration to be appendend to awstats.conf.";
> +    runDir = mkOption {

Is there a specific need to allow the user to customize the runtime directory? If this directory simply holds transient files I would suggest removing the `runDir` option in favor of the `systemd` `RuntimeDirectory` option, if possible.
