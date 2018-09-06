From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/riemann: refactor config
Date: Thu, 06 Sep 2018 21:30:12 +0000
Message-ID: <44341.rc215785034@nixpkgs.nixlore.dev>
In-Reply-To: <44341.patch.1d497bbff193@nixpkgs.nixlore.dev>
References: <44341@nixpkgs.nixlore.dev> <44341.patch.1d497bbff193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44341#discussion_r215785034
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/riemann.nix b/nixos/modules/services/monitoring/riemann.nix
> @@ -84,6 +100,8 @@ in {
>          User = "riemann";
>          ExecStart = "${launcher}/bin/riemann";
>        };
> +      serviceConfig.LimitNOFILE = 65536;
> +      restartTriggers = [ configFile ];

Since the launcher will change every time the config file changes, there's no need to add it to the restart triggers manually.
