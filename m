From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make enabling SSL port-specific
Date: Sun, 30 Jul 2017 10:34:31 +0000
Message-ID: <27426.rc130238934@nixpkgs.nixlore.dev>
In-Reply-To: <27426.rc129723886@nixpkgs.nixlore.dev>
References: <27426@nixpkgs.nixlore.dev> <27426.rc129723886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27426#discussion_r130238934
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -122,16 +122,32 @@ let
> [...]
> +        listenString = { addr, port, ssl, ... }:
> +          "listen ${addr}:${toString port} "
>            + optionalString ssl "ssl http2 "
> -          + optionalString vhost.default "default_server"
> +          + optionalString vhost.default "default_server "
>            + ";";
>  
> +        redirectListen = filter (x: !x.ssl) defaultListen;

ping
