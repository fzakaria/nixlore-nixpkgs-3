From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Thu, 17 Oct 2019 13:08:26 +0000
Message-ID: <68327.rc335992670@nixpkgs.nixlore.dev>
In-Reply-To: <68327@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r335992670
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moin.nix b/nixos/modules/services/web-apps/moin.nix
> @@ -0,0 +1,291 @@
> [...]
> +                extraLibs = [ python.pkgs.gevent python.pkgs.setuptools pkg ];
> +              };
> +            in {
> +              PYTHONPATH= "${dataDir}/${wikiIdent}/config:${penv}/${python.sitePackages}";
> +            };
> +
> +            serviceConfig = {
> +              Type = "simple";

I think this can be removed as it's the default option.
