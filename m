From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Mon, 18 Nov 2019 20:31:40 +0000
Message-ID: <73223.rc347594242@nixpkgs.nixlore.dev>
In-Reply-To: <73223.patch.67fc82e6cd42@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.patch.67fc82e6cd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r347594242
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -133,32 +128,38 @@ let
> [...]
> +        '';
>          description = ''
>            PHP-FPM global directives. Refer to the "List of global php-fpm.conf directives" section of
>            <link xlink:href="https://www.php.net/manual/en/install.fpm.configuration.php"/>
> -          for details. Note that settings names must be enclosed in quotes (e.g.
> -          <literal>"pm.max_children"</literal> instead of <literal>pm.max_children</literal>).
> -          You need not specify the options <literal>error_log</literal> or
> +          for details. You need not specify the options <literal>error_log</literal> or

it feels strange to say that while doing so in the example…?
