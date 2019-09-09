From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Mon, 09 Sep 2019 06:38:27 +0000
Message-ID: <68327.rc322082499@nixpkgs.nixlore.dev>
In-Reply-To: <68327.r285290524@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.r285290524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r322082499
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moin.nix b/nixos/modules/services/web-apps/moin.nix
> @@ -0,0 +1,273 @@
> [...]
> +      "${config.services.uwsgi.group}".members = mkIf isNginxUwsgi [ config.services.nginx.user ];
> +    };
> +
> +    environment.systemPackages = [ moinCliWrapper ];
> +
> +    services.uwsgi = mkIf isNginxUwsgi {
> +      enable = true;
> +      plugins = [ "python2" ];

*I think* that if you remove this and add `plugin = "python2"` to the moin vassal configuration, the same uwsgi instance/emperor can be used for Python 2 and Python 3. (untested)
