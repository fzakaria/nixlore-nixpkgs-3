From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airsonic: Add virtualHost option to set up nginx virtual host
Date: Mon, 04 Feb 2019 21:46:50 +0000
Message-ID: <55024.rc253658943@nixpkgs.nixlore.dev>
In-Reply-To: <55024.patch.027d4188b27f@nixpkgs.nixlore.dev>
References: <55024@nixpkgs.nixlore.dev> <55024.patch.027d4188b27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55024#discussion_r253658943
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
> @@ -116,6 +124,9 @@ in {
>            -Dserver.port=${toString cfg.port} \
>            -Dairsonic.contextPath=${cfg.contextPath} \
>            -Djava.awt.headless=true \
> +          ${if (cfg.virtualHost != null)
> +            then "-Dserver.use-forward-headers=true"
> +            else ""} \

You can use `optionalString` instead of `if ... then ... else ""` here.
