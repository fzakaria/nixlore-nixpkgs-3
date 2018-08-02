From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/riemann: refactor config
Date: Thu, 02 Aug 2018 21:58:30 +0000
Message-ID: <44341.rc207387812@nixpkgs.nixlore.dev>
In-Reply-To: <44341.patch.1d497bbff193@nixpkgs.nixlore.dev>
References: <44341@nixpkgs.nixlore.dev> <44341.patch.1d497bbff193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44341#discussion_r207387812
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/riemann.nix b/nixos/modules/services/monitoring/riemann.nix
> @@ -80,10 +115,13 @@ in {
> [...]
>        path = [ inetutils ];
> +      environment = cfg.environment;
>        serviceConfig = {
>          User = "riemann";
>          ExecStart = "${launcher}/bin/riemann";
>        };
> +      serviceConfig.LimitNOFILE = 65536;
> +      restartTriggers = [ configFile ];

These 2 lines are the only ones I can agree with right now.
