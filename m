From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airsonic: Add virtualHost option to set up nginx virtual host
Date: Tue, 05 Feb 2019 08:16:41 +0000
Message-ID: <55024.rc253765531@nixpkgs.nixlore.dev>
In-Reply-To: <55024.rc253658943@nixpkgs.nixlore.dev>
References: <55024@nixpkgs.nixlore.dev> <55024.rc253658943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55024#discussion_r253765531
X-GitHub-Login: telotortium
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

Done
