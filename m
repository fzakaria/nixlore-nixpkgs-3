From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/phpfpm: module cleanup
Date: Fri, 02 Aug 2019 00:42:57 +0000
Message-ID: <65706.rc309946893@nixpkgs.nixlore.dev>
In-Reply-To: <65706.rc309928692@nixpkgs.nixlore.dev>
References: <65706@nixpkgs.nixlore.dev> <65706.rc309928692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65706#discussion_r309946893
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -48,6 +31,83 @@ let
> [...]
> +            See the documentation on <literal>php-fpm.conf</literal> for
> +            details on configuration directives.
> +          '';
> +        };
> +      };
> +
> +      config = {
> +        socket = if poolOpts.listen == "" then "${stateDir}/${name}.sock" else poolOpts.listen;

But what is the improvement we get by using `socket` vs. `listen`? I guess there are a few valid use cases for wanting to change that value, e.g. listening on a TCP socket. I'd prefer not having `default = ""`, but rather `nullOr str` and `default = null;` and then a `mkDefault "/run/php-fpm/${poolName}.sock"` which makes it accessible from other modules but still allows overriding. I don't see any further advantages we get by making it read-only and only the disadvantage mentioned above.
