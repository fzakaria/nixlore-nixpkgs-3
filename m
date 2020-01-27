From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/dnscrypt-proxy2: init
Date: Mon, 27 Jan 2020 13:45:18 +0000
Message-ID: <78543.rc371246533@nixpkgs.nixlore.dev>
In-Reply-To: <78543.rc371036973@nixpkgs.nixlore.dev>
References: <78543@nixpkgs.nixlore.dev> <78543.rc371036973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78543#discussion_r371246533
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -0,0 +1,77 @@
> [...]
> +    }];
> +
> +    networking.nameservers = lib.mkDefault [ "127.0.0.1" ];
> +
> +    systemd.services.dnscrypt-proxy2 = let
> +      configuration = if cfg.configFile == null
> +                      then toml
> +                      else cfg.configFile;

Does this look good? https://github.com/NixOS/nixpkgs/pull/78543/commits/fb868cc9d7cd5be68ea3b2e1ee3e7a7f55528dc7
