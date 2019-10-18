From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Fri, 18 Oct 2019 01:33:14 +0000
Message-ID: <68327.rc336290161@nixpkgs.nixlore.dev>
In-Reply-To: <68327.r303620211@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.r303620211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r336290161
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moin.nix b/nixos/modules/services/web-apps/moin.nix
> @@ -0,0 +1,291 @@
> [...]
> +
> +            environment = let
> +              penv = python.buildEnv.override {
> +                # setuptools: https://github.com/benoitc/gunicorn/issues/1716
> +                extraLibs = [ python.pkgs.gevent python.pkgs.setuptools pkg ];
> +              };
> +            in {
> +              PYTHONPATH= "${dataDir}/${wikiIdent}/config:${penv}/${python.sitePackages}";

Extremely minor nitpick... spacing.
