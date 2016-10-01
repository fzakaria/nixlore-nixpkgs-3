From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: build embedded, uwsgi: enable php plugin
Date: Sat, 01 Oct 2016 18:58:15 +0000
Message-ID: <19139.rc81456255@nixpkgs.nixlore.dev>
In-Reply-To: <19139.rc81454921@nixpkgs.nixlore.dev>
References: <19139@nixpkgs.nixlore.dev> <19139.rc81454921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19139#discussion_r81456255
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -261,13 +266,15 @@ let
> [...]
> +        if ${if (config.php.embed or false) == false then "true" else "false"}; then
> +          for i in main/build-defs.h.in scripts/php-config.in; do
> +            substituteInPlace $i \
> +              --replace '@CONFIGURE_COMMAND@' '(omitted)' \
> +              --replace '@CONFIGURE_OPTIONS@' "" \
> +              --replace '@PHP_LDFLAGS@' ""
> +          done
> +        fi

Use `(config.php.embed or false)`.
