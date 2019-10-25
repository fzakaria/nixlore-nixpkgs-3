From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Fri, 25 Oct 2019 11:38:55 +0000
Message-ID: <68327.rc339009679@nixpkgs.nixlore.dev>
In-Reply-To: <68327.rc336286404@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.rc336286404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r339009679
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moin.nix b/nixos/modules/services/web-apps/moin.nix
> @@ -0,0 +1,291 @@
> [...]
> +              ExecStart = ''${python.pkgs.gunicorn}/bin/gunicorn moin_wsgi \
> +                --name gunicorn-${wikiIdent} \
> +                --workers ${toString cfg.gunicorn.workers} \
> +                --worker-class gevent \
> +                --bind unix:/run/moin/${wikiIdent}/gunicorn.sock
> +              '';
> +
> +              StateDirectory = "moin/${wikiIdent}";

I added this in order for the service to have read-write access to the directory when using `ProtectSystem="strict"`. IMO it's more self-descriptive than using `ReadWritePaths=`.
