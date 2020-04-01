From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 12:24:02 +0000
Message-ID: <83896.rc401573641@nixpkgs.nixlore.dev>
In-Reply-To: <83896.rc401381405@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.rc401381405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r401573641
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

I think a `withPackages` wrapper can be added later on after this PR as well. It's a quite small thing to add to make it simpler to use. But for now I'm fairly happy with all the progress we have here.

We have a bunch of small things we would like to improve after this PR. But we had enough changes already and tried to stick to "a minimal" amount of changes.

We (me and @talyz) were discussing how we possibly could break it down into several PRs and came to the conclusion that we can't.
