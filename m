From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Thu, 14 Feb 2019 12:30:26 +0000
Message-ID: <50891.rc256812538@nixpkgs.nixlore.dev>
In-Reply-To: <50891.patch.90f0ce0d60fb@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.patch.90f0ce0d60fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r256812538
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -32,23 +220,48 @@ with lib;
> [...]
>          tinydns-data
>        '';
> -      script = ''
> -        cd /var/lib/tinydns
> -        exec ./run
> +      reload = ''
> +        cd $ROOT
> +        ln -sf ${pkgs.writeText "tinydns-data" configTxt} data

You're linking to a build time text file which has already been linked. For what purpose? This file won't change during the life of a nixos generation.
