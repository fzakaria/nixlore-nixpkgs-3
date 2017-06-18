From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Enable HSTS when forceSSL is on
Date: Sun, 18 Jun 2017 11:34:17 +0000
Message-ID: <26681.rc122588753@nixpkgs.nixlore.dev>
In-Reply-To: <26681.rc122583635@nixpkgs.nixlore.dev>
References: <26681@nixpkgs.nixlore.dev> <26681.rc122583635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26681#discussion_r122588753
X-GitHub-Login: kirelagin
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

Yes, I agree that some people might want that. At the same time my point is that, if not for testing, compulsory redirect without HSTS is useless in terms of security.

How would you suggest to implement that? Have a completely separate config option? Have a separate config option, enabled by default by `forceSSL` and mentioned in its documentation? Other ideas?
