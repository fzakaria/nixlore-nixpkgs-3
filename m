From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/phpfpm: module cleanup
Date: Sat, 10 Aug 2019 15:42:45 +0000
Message-ID: <65706.rc312706851@nixpkgs.nixlore.dev>
In-Reply-To: <65706.rc312704727@nixpkgs.nixlore.dev>
References: <65706@nixpkgs.nixlore.dev> <65706.rc312704727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65706#discussion_r312706851
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -84,60 +198,51 @@ in {
> [...]
> +      '') (filterAttrs (pool: poolOpts: poolOpts.extraConfig != null) cfg.pools) ++
> +      optional (cfg.extraConfig != null) ''
> +        Using config.services.phpfpm.extraConfig is deprecated and will become unsupported in a future release. Please migrate your configuration to config.services.phpfpm.settings.
> +      ''
> +    ;
> +
> +    services.phpfpm.settings = mapAttrs (name: mkForce){
> +      error_log = "syslog";

Thank you! I will update.
