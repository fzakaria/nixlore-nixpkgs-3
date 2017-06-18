From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Enable HSTS when forceSSL is on
Date: Sun, 18 Jun 2017 07:12:29 +0000
Message-ID: <26681.rc122583635@nixpkgs.nixlore.dev>
In-Reply-To: <26681.patch.7072a932bb0b@nixpkgs.nixlore.dev>
References: <26681@nixpkgs.nixlore.dev> <26681.patch.7072a932bb0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26681#discussion_r122583635
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -170,6 +170,9 @@ let
>              ssl_certificate ${vhost.sslCertificate};
>              ssl_certificate_key ${vhost.sslCertificateKey};
>            ''}
> +          ${optionalString vhost.forceSSL ''
> +            add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;

This should be definitely mentioned in both documention for `forceSSL` and nixos release changelog. There might be also the use case for people wanting a redirect, but no `HSTS` (yet), when testing.
