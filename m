From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Mon, 09 Sep 2019 13:03:12 +0000
Message-ID: <68327.rc322229493@nixpkgs.nixlore.dev>
In-Reply-To: <68327.rc322082499@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.rc322082499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r322229493
X-GitHub-Login: mmilata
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

Removing this results in the module pulling in uwsgi package that is built without any plugins. I'll wrap the option in `mkDefault` so that adding more plugins is easier.
