From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Fri, 15 Feb 2019 02:21:56 +0000
Message-ID: <50891.rc257085586@nixpkgs.nixlore.dev>
In-Reply-To: <50891.rc256812538@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.rc256812538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r257085586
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

Ah, yeah that all makes sense. Thanks for the answer.
