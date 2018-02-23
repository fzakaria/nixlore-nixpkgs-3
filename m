From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piwik is now matomo
Date: Fri, 23 Feb 2018 08:27:41 +0000
Message-ID: <34028.rc170190964@nixpkgs.nixlore.dev>
In-Reply-To: <34028.rc165255437@nixpkgs.nixlore.dev>
References: <34028@nixpkgs.nixlore.dev> <34028.rc165255437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34028#discussion_r170190964
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -13,17 +14,22 @@ let
>    phpExecutionUnit = "phpfpm-${pool}";
>    databaseService = "mysql.service";
>  
> +  fqdn =
> +    let
> +      join = hostName: domain: hostName + optionalString (domain != null) ".${domain}";
> +     in join config.networking.hostName config.networking.domain;
> +

Ok I see!

The `fqdn = let … in join config.networking.hostName config.networking.domain` snippet is actually from my `configuration.nix`, you might want a copy of that yourself so you can write `${fqdn}` everywhere and avoid that error / doing it by hand every time.. On my list of things to upstream next, as `config.lib.networking.fqdn` helper value or something. :wink: But will be quite a lot of work to find all places in nixpkgs where this should be used but isn't.
