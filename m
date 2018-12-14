From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/munin: New options (and some bugfixes) for service configuration
Date: Fri, 14 Dec 2018 22:54:00 +0000
Message-ID: <51980.rc241914388@nixpkgs.nixlore.dev>
In-Reply-To: <51980.patch.ace4855cf699@nixpkgs.nixlore.dev>
References: <51980@nixpkgs.nixlore.dev> <51980.patch.ace4855cf699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51980#discussion_r241914388
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/munin.nix b/nixos/modules/services/monitoring/munin.nix
> @@ -24,6 +24,10 @@ let
>        logdir    /var/log/munin
>        rundir    /run/munin
>  
> +      ${if cronCfg.extraCSS != ""

How about
```
${lib.optionalString (cronCfg.extraCSS != "") "staticdir ${customStaticDir}"}
```
- should give the same result and be more explicit.
