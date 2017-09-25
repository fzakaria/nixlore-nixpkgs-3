From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use the directory given in the ACME configuration
Date: Mon, 25 Sep 2017 07:51:28 +0000
Message-ID: <29556.rc140708288@nixpkgs.nixlore.dev>
In-Reply-To: <29556.rc140645252@nixpkgs.nixlore.dev>
References: <29556@nixpkgs.nixlore.dev> <29556.rc140645252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29556#discussion_r140708288
X-GitHub-Login: andrew-d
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

Yes, it appears that this does work - just pushed a commit to use that instead.  Thanks for the suggestion! 😀
