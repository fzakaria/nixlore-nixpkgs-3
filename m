From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use the directory given in the ACME configuration
Date: Sun, 24 Sep 2017 01:41:56 +0000
Message-ID: <29556.rc140645252@nixpkgs.nixlore.dev>
In-Reply-To: <29556.patch.f01380bf8c59@nixpkgs.nixlore.dev>
References: <29556@nixpkgs.nixlore.dev> <29556.patch.f01380bf8c59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29556#discussion_r140645252
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -13,8 +13,8 @@ let
>      vhostConfig // {
>        inherit serverName;
>      } // (optionalAttrs vhostConfig.enableACME {
> -      sslCertificate = "/var/lib/acme/${serverName}/fullchain.pem";
> -      sslCertificateKey = "/var/lib/acme/${serverName}/key.pem";
> +      sslCertificate = "${cfg.acmeDir}/${serverName}/fullchain.pem";

I haven't tested this, but I think you should be able to use `config.security.acme.directory` directly here instead of making an nginx-specific wrapper option.
