From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Mon, 09 Sep 2019 06:05:25 +0000
Message-ID: <68327.rc322075142@nixpkgs.nixlore.dev>
In-Reply-To: <68327.r285290524@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.r285290524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r322075142
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moin.nix b/nixos/modules/services/web-apps/moin.nix
> @@ -0,0 +1,273 @@
> [...]
> +    };
> +
> +    users.groups = {
> +      moin = {};
> +      "${config.services.uwsgi.group}".members = mkIf isNginxUwsgi [ config.services.nginx.user ];
> +    };
> +
> +    environment.systemPackages = [ moinCliWrapper ];

This overrides `moin` from the `moinmoin` package. I am not sure, but I think in general it is good to avoid such global installs. But you might want to wait for @abbradar 's comments before changing this. (I do see the benefits of a 'moin' command with the right user and configuration set.)
