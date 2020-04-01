From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 06:24:44 +0000
Message-ID: <83896.rc401381405@nixpkgs.nixlore.dev>
In-Reply-To: <83896.patch.ca8b8a26e9b2@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.patch.ca8b8a26e9b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r401381405
X-GitHub-Login: jtojnar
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

Would it make sense to mirror other language infrastructures like Python, which use `withPackages`?

There is also https://discourse.nixos.org/t/wip-rfc-a-new-nixpkgs-frontend-for-language-infrastructures/3447
