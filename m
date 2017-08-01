From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make enabling SSL port-specific
Date: Tue, 01 Aug 2017 16:20:59 +0000
Message-ID: <27426.rc130655114@nixpkgs.nixlore.dev>
In-Reply-To: <27426.rc129723886@nixpkgs.nixlore.dev>
References: <27426@nixpkgs.nixlore.dev> <27426.rc129723886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27426#discussion_r130655114
X-GitHub-Login: wmertens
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

@rnhmjoj Hmm, you can set `forceSSL` but not `addSSL` right? That would be wrong of course, but why not make `addSSL` be true if `forceSSL` is true? Or assert it at least?
