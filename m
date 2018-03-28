From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotier module: add option to join network and open port
Date: Wed, 28 Mar 2018 00:02:14 +0000
Message-ID: <37949.rc177607104@nixpkgs.nixlore.dev>
In-Reply-To: <37949.rc177604289@nixpkgs.nixlore.dev>
References: <37949@nixpkgs.nixlore.dev> <37949.rc177604289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37949#discussion_r177607104
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
> @@ -22,12 +32,13 @@ in
> [...]
> -        ''
> +      preStart = ''
>          mkdir -p /var/lib/zerotier-one
>          chmod 700 /var/lib/zerotier-one
>          chown -R root:root /var/lib/zerotier-one
> -        '';
> +      '' + optionalString (cfg.joinNetwork != null) ''
> +        touch "/var/lib/zerotier-one/networks.d/${cfg.joinNetwork}.conf"

Yup just noticed that too. Done.
