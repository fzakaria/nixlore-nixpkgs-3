From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox syncserver service: fix PYTHONPATH
Date: Sat, 12 Aug 2017 12:17:11 +0000
Message-ID: <28188.rc132816874@nixpkgs.nixlore.dev>
In-Reply-To: <28188.rc132815148@nixpkgs.nixlore.dev>
References: <28188@nixpkgs.nixlore.dev> <28188.rc132815148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28188#discussion_r132816874
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox/sync-server.nix b/nixos/modules/services/networking/firefox/sync-server.nix
> @@ -124,7 +124,13 @@ in
> [...]
>        path = [ pkgs.pythonPackages.pasteScript pkgs.coreutils ];
> -      environment.PYTHONPATH = "${pkgs.pythonPackages.syncserver}/lib/${pkgs.pythonPackages.python.libPrefix}/site-packages";
> +      environment.PYTHONPATH = let
> +          penv = pkgs.python.buildEnv.override {
> +            extraLibs = [ pkgs.pythonPackages.syncserver ];
> +            ignoreCollisions = true;
> +          };
> +        in "${penv}/${pkgs.python.sitePackages}/";

Indeed, `webtest` is a testing framework, it should never be propagated. But a number of packages do not make the distinction (e.g. https://github.com/mozilla-services/pyramid_hawkauth/blob/master/setup.py)
