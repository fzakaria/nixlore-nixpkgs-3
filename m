From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use mailcap mime.types
Date: Wed, 28 Aug 2019 08:46:35 +0000
Message-ID: <67566.rc318462453@nixpkgs.nixlore.dev>
In-Reply-To: <67566.rc318438296@nixpkgs.nixlore.dev>
References: <67566@nixpkgs.nixlore.dev> <67566.rc318438296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67566#discussion_r318462453
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -59,7 +59,7 @@ let
>  
>      ${optionalString (cfg.httpConfig == "" && cfg.config == "") ''
>      http {
> -      include ${cfg.package}/conf/mime.types;
> +      include ${pkgs.mailcap}/etc/nginx/mime.types;

Done
