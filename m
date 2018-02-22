From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piwik is now matomo
Date: Thu, 22 Feb 2018 20:24:56 +0000
Message-ID: <34028.rc170082656@nixpkgs.nixlore.dev>
In-Reply-To: <34028.rc165255437@nixpkgs.nixlore.dev>
References: <34028@nixpkgs.nixlore.dev> <34028.rc165255437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34028#discussion_r170082656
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

When I designed this I did only think of `networking.hostName = "<hostname>.<domain.org>";` and `domain = null;` (what most people are probably doing today) or, imho preferrable, `networking.hostName = "<hostname>";` and `networking.domain = "<domain.org>";`. But `hostName = "jarmac";` and `domain = "org";` is nice, should really work and is what I'd like to recommend from now on for people that only want to put a single computer in their domain.

I could not reproduce the issue, though. :disappointed_relieved: The only explanation I have is that somehow the domain was set to `""`, which would explain the output. Maybe you can recheck whether that still occurs, and if yes, check what server_name landed in your nginx config (`systemctl status nginx` -> master process ngnix -c /nix/store…nginx-conf), and what landed in the acme service (should be like `systemctl status acme-matomo.jarmac..service`, and then the service file). If the issue persists, we're hopefully able to track the wrong output down that way.
