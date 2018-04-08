From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: allow basic auth passwords to be specified in a file
Date: Sun, 08 Apr 2018 14:01:39 +0000
Message-ID: <38539.rc179948779@nixpkgs.nixlore.dev>
In-Reply-To: <38539.patch.f55cd06c8e47@nixpkgs.nixlore.dev>
References: <38539@nixpkgs.nixlore.dev> <38539.patch.f55cd06c8e47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38539#discussion_r179948779
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -217,7 +217,10 @@ let
>              ssl_certificate_key ${vhost.sslCertificateKey};
>            ''}
>  
> -          ${optionalString (vhost.basicAuth != {}) (mkBasicAuth vhostName vhost.basicAuth)}
> +          ${optionalString (vhost.basicAuthFile != null || vhost.basicAuth != {}) ''
> +            auth_basic secured;
> +            auth_basic_user_file ${if vhost.basicAuthFile != null then vhost.basicAuthFile else (mkHtpasswd vhostName vhost.basicAuth)};

The parentheses aren't needed here.
