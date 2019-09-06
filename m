From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/airsonic: Fix user configuration
Date: Fri, 06 Sep 2019 23:09:11 +0000
Message-ID: <68219.rc321937261@nixpkgs.nixlore.dev>
In-Reply-To: <68219.patch.b88f807e5405@nixpkgs.nixlore.dev>
References: <68219@nixpkgs.nixlore.dev> <68219.patch.b88f807e5405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68219#discussion_r321937261
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
> @@ -131,7 +131,7 @@ in {
>            -jar ${pkgs.airsonic}/webapps/airsonic.war
>          '';
>          Restart = "always";
> -        User = "airsonic";
> +        User = "${cfg.user}";

-> `User = cfg.user;`
