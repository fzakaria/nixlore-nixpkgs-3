From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add support for default routing
Date: Wed, 08 Nov 2017 04:49:27 +0000
Message-ID: <31250.rc149575107@nixpkgs.nixlore.dev>
In-Reply-To: <31250.patch.822521334809@nixpkgs.nixlore.dev>
References: <31250@nixpkgs.nixlore.dev> <31250.patch.822521334809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31250#discussion_r149575107
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -227,13 +227,16 @@ let
>  
>              (optionals (values.allowedIPsAsRoutes != false) (map (peer:
>              (map (allowedIP:
> -            "${ipCommand} route replace ${allowedIP} dev ${name} table ${values.table}"
> +            if (allowedIP == "0.0.0.0/0") || (builtins.match "[0:]+/0" allowedIP != null)
> +            then "${pkgs.wireguard}/bin/wg-default add ${name} ${allowedIP}"

Please do *not* ship distro-specific tools that use the `wg-` prefix namespace. This will likely clash with upstream.

Instead, call your utility something like: `nixos-set-wg-default-route` -- long, descriptive, distro-specific.
