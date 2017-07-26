From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make enabling SSL port-specific
Date: Wed, 26 Jul 2017 23:52:10 +0000
Message-ID: <27426.rc129725051@nixpkgs.nixlore.dev>
In-Reply-To: <27426.patch.a912a6a291ea@nixpkgs.nixlore.dev>
References: <27426@nixpkgs.nixlore.dev> <27426.patch.a912a6a291ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27426#discussion_r129725051
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -70,12 +66,24 @@ with lib;
> [...]
> +      type = types.bool;
> +      visible = false;
> +      default = false;
> +    };
> +
>      forceSSL = mkOption {
>        type = types.bool;
>        default = false;

Description proposal:

    Whether to add a separate nginx server block that permanently redirects (301) all
    plain HTTP traffic to HTTPS. This option needs <literal>addSSL</literal> to be
    set to true.
