From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/phpfpm: module cleanup
Date: Thu, 01 Aug 2019 23:00:48 +0000
Message-ID: <65706.rc309928692@nixpkgs.nixlore.dev>
In-Reply-To: <65706.patch.400c6aac71fb@nixpkgs.nixlore.dev>
References: <65706@nixpkgs.nixlore.dev> <65706.patch.400c6aac71fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65706#discussion_r309928692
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

Why not just mkDefault this for `listen` and drop the hidden `socket` option?
