From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow using existing ACME certificate
Date: Sun, 21 Aug 2022 00:27:04 +0000
Message-ID: <33900.rc950764692@nixpkgs.nixlore.dev>
In-Reply-To: <33900.rc950746877@nixpkgs.nixlore.dev>
References: <33900@nixpkgs.nixlore.dev> <33900.rc950746877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33900#discussion_r950764692
X-GitHub-Login: jtojnar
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

Hmm, I actually have no idea if it is needed. I probably just kept it in case Let’s Encrypt runs the challenge on all subdomains in the certificate.
