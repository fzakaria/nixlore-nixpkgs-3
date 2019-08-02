From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/phpfpm: module cleanup
Date: Fri, 02 Aug 2019 00:14:30 +0000
Message-ID: <65706.rc309942883@nixpkgs.nixlore.dev>
In-Reply-To: <65706.rc309928692@nixpkgs.nixlore.dev>
References: <65706@nixpkgs.nixlore.dev> <65706.rc309928692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65706#discussion_r309942883
X-GitHub-Login: aanderse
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

The idea is to eventually eliminate the already existing `listen` option. A `socket` option is useful so you don't have to count on magic socket locations which could change in the future.
