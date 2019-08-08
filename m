From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/phpfpm: module cleanup
Date: Thu, 08 Aug 2019 19:52:22 +0000
Message-ID: <65706.rc312214632@nixpkgs.nixlore.dev>
In-Reply-To: <65706.rc309928692@nixpkgs.nixlore.dev>
References: <65706@nixpkgs.nixlore.dev> <65706.rc309928692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65706#discussion_r312214632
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

Seeing the new code now makes me think the `socket` option I originally had was better. The `socket` option provides a much smoother transition - seamless, in fact.

Looking for weigh in from @globin @etu @Ma27 @wmertens and @Mic92 - are you ok with the previous version of the code which added a `socket` option and provided a smooth transition for users, or are the points @globin mentioned above enough to stick to `listen`?

~~For reference [here](https://github.com/NixOS/nixpkgs/compare/master...aanderse:phpfpm-socket?expand=1) is the code as it was with the new `socket` option.~~
For reference [here](https://github.com/NixOS/nixpkgs/compare/master...aanderse:phpfpm-listen) is the code as it was with only the `listen` option.
