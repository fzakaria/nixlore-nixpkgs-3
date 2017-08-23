From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] airsonic: init at 10.0.0
Date: Wed, 23 Aug 2017 13:02:49 +0000
Message-ID: <28476.rc134744506@nixpkgs.nixlore.dev>
In-Reply-To: <28476.rc134568642@nixpkgs.nixlore.dev>
References: <28476@nixpkgs.nixlore.dev> <28476.rc134568642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28476#discussion_r134744506
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
> @@ -0,0 +1,119 @@
> [...]
> +          -Djava.awt.headless=true \
> +          -verbose:gc \
> +          -jar ${pkgs.airsonic}/webapps/airsonic.war
> +      '';
> +
> +      preStart = ''
> +        # Install transcoders.
> +        ${pkgs.coreutils}/bin/rm -rf ${cfg.home}/transcode ; \

NixOS has support for directly using upstream units, via the ```systemd.packages``` option. I don't have first-hand experience with using that option (and how one adapts the unit afterwards, with custom options etc.), but you may want to look into it. (Just FYI.)
