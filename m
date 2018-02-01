From: "ajarara" <ajarara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piwik is now matomo
Date: Thu, 01 Feb 2018 04:04:45 +0000
Message-ID: <34028.rc165255437@nixpkgs.nixlore.dev>
In-Reply-To: <34028.patch.885e762d471e@nixpkgs.nixlore.dev>
References: <34028@nixpkgs.nixlore.dev> <34028.patch.885e762d471e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34028#discussion_r165255437
X-GitHub-Login: ajarara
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

This code looks correct. However when setting:
``` nix
  networking.hostName  = "jarmac"';
  networking.domain = "org";
```

I received errors from ACME that the machine was trying to register `matomo.jarmac.` which is clearly incorrect. 

Setting networking.hostname to `jarmac.org` caused an error with the prestart script looking for /var/lib/piwik, but this was resolved with another attempt, and is probably a relic from the first failed ACME attempt.
