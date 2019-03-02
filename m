From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redmine: fix permissions & cleanup
Date: Sat, 02 Mar 2019 15:33:07 +0000
Message-ID: <56243.rc261830853@nixpkgs.nixlore.dev>
In-Reply-To: <56243.rc261830802@nixpkgs.nixlore.dev>
References: <56243@nixpkgs.nixlore.dev> <56243.rc261830802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56243#discussion_r261830853
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
> @@ -252,28 +266,28 @@ in
> [...]
> -        done
> -
> -        for i in plugin_assets themes; do
> -          mkdir -p "${cfg.stateDir}/public/$i"
> -          ln -fs "${cfg.stateDir}/public/$i" /run/redmine/public/
> -        done
> -
> +        mkdir -m 0750 -p \

@flokli No need. The root has already been created with appropriate permission so the preStart script is free to operate here.

Do you have a style preference that says use tmpfiles.d over bash?
