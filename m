From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Shibboleth Service Provider Module
Date: Tue, 02 May 2017 14:55:23 +0000
Message-ID: <25422.rc114338094@nixpkgs.nixlore.dev>
In-Reply-To: <25422.patch.9f18af599164@nixpkgs.nixlore.dev>
References: <25422@nixpkgs.nixlore.dev> <25422.patch.9f18af599164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25422#discussion_r114338094
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/shibboleth-sp.nix b/nixos/modules/services/security/shibboleth-sp.nix
> @@ -0,0 +1,71 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to include the shibauthorizer and shibresponder FastCGI processes";
> +      };
> +
> +      fastcgi.shibAuthorizerPort = mkOption {
> +        type = types.str;
> +        default = "9100";

Mind making this and the one below numeric, and using `toString` on it?
