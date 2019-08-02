From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/phpfpm: module cleanup
Date: Fri, 02 Aug 2019 00:36:36 +0000
Message-ID: <65706.rc309946086@nixpkgs.nixlore.dev>
In-Reply-To: <65706.rc309928692@nixpkgs.nixlore.dev>
References: <65706@nixpkgs.nixlore.dev> <65706.rc309928692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65706#discussion_r309946086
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

Yeah... sockets are created in `/run`. For some reason an author at some point decided to use `stateDir` as a variable name for `/run/phpfpm`. I guess I should rename that to make things less confusing while I'm at it.

The difference is that existing code using `listen` doesn't break and the user gets a warning to stop using `listen` in favor of `socket`. In a subsequent release (20.03) we can then entirely remove `listen` option and configuration using `phpfpm` will use the read only `socket` option to get the socket path (which is better than magic strings, of course).

I hope I have explained my intention sufficiently. Please let me know if further clarification is required.
