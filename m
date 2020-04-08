From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 08 Apr 2020 13:00:50 +0000
Message-ID: <83896.rc405505448@nixpkgs.nixlore.dev>
In-Reply-To: <83896.rc405156130@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.rc405156130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r405505448
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -243,57 +144,121 @@ let
> [...]
> +            name = "php-with-extensions-${version}";
> +            inherit (php) version dev;
> +            nativeBuildInputs = [ makeWrapper ];
> +            passthru = {
> +              inherit buildEnv withExtensions enabledExtensions;
> +              inherit (php-packages) packages extensions;
> +            };
> +            paths = [ php ];

It's because we inherit the `dev` output from the original php package. I'm working on a fix right now.
