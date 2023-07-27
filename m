From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow using existing ACME certificate
Date: Thu, 27 Jul 2023 13:32:18 +0000
Message-ID: <33900.rc1276288390@nixpkgs.nixlore.dev>
In-Reply-To: <33900.rc950746877@nixpkgs.nixlore.dev>
References: <33900@nixpkgs.nixlore.dev> <33900.rc950746877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33900#discussion_r1276288390
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -174,7 +177,7 @@ let
>  
>          redirectListen = filter (x: !x.ssl) defaultListen;
>  
> -        acmeLocation = ''
> +        acmeLocation = optionalString (vhost.enableACME || vhost.useACMEHost != null) ''

Necessary to allow challenges to be reachable for HTTP-01, not necessary when using `security.acme.certs.<cert>.dnsProvider`. See https://github.com/NixOS/nixpkgs/pull/245737
