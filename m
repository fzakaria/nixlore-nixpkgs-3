From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 06:31:11 +0000
Message-ID: <83896.rc401383735@nixpkgs.nixlore.dev>
In-Reply-To: <83896.rc401381405@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.rc401381405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r401383735
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/php.section.md b/doc/languages-frameworks/php.section.md
> @@ -0,0 +1,72 @@
> [...]
> +##### Example setup for `phpfpm`
> +
> +Example to build a PHP with `imagick` and `opcache` enabled, and configure it for
> +the "foo" `phpfpm` pool:
> +
> +```nix
> +let
> +  myPhp = php.buildEnv { exts = pp: with pp; [ imagick exts.opcache ]; };

It would, `php.buildEnv` does more things than just adding packages though. And it's something that already exists in `master`. So just renaming it wouldn't make sense. But we can probably add a wrapper for `buildEnv` named `withPackages`. But it's not a super big thing and could be done later on as well.
