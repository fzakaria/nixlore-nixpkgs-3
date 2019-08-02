From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/phpfpm: module cleanup
Date: Fri, 02 Aug 2019 02:08:25 +0000
Message-ID: <65706.rc309958949@nixpkgs.nixlore.dev>
In-Reply-To: <65706.rc309928692@nixpkgs.nixlore.dev>
References: <65706@nixpkgs.nixlore.dev> <65706.rc309928692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65706#discussion_r309958949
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

One motivation I had in doing so was to provide a smooth transition from running `phpfpm` as `root` to non `root`.

If we keep the `listen` option it seems we can't easily continue to use `/run/phpfpm` as a directory to store sockets, but instead would need to switch to something like `/run/phpfpm/${poolName}` so that each individual `phpfpm` service can own its own directory for sockets. By keeping `listen` we either have to determine that `listen` is a socket (and not tcp) and then create the required directories (and potentially even the socket file itself to account for permissions) *or* tell the user if they are using a non standard directory they have to ensure the appropriate permissions themselves. Regardless this ends up in a situation where existing code can break without much warning to the user, unless we go through what I would consider an unmatched amount of effort in module code for little reward.

Or maybe I just haven't considered all the options for keeping things working with little inconvenience (and no possibility of runtime breakage) to the user :thinking:
