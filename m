From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 11:59:05 +0000
Message-ID: <83896.rc401560392@nixpkgs.nixlore.dev>
In-Reply-To: <83896.rc401381405@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.rc401381405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r401560392
X-GitHub-Login: aanderse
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

@FRidh ah, thanks for clarifying!
