From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/riemann: refactor config
Date: Thu, 06 Sep 2018 21:30:42 +0000
Message-ID: <44341.rc215785169@nixpkgs.nixlore.dev>
In-Reply-To: <44341.patch.1d497bbff193@nixpkgs.nixlore.dev>
References: <44341@nixpkgs.nixlore.dev> <44341.patch.1d497bbff193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44341#discussion_r215785169
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/riemann.nix b/nixos/modules/services/monitoring/riemann.nix
> @@ -15,11 +15,18 @@ let
>      [cfg.config] ++ (map (f: ''(load-file "${f}")'') cfg.configFiles)
>    );
>  
> +  configFile = (if (cfg.configFile != null)
> +    then
> +      cfg.configFile
> +    else
> +      "${writeText "riemann-config.clj" riemannConfig}"

Unnecessary `"${..}"`
