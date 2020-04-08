From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 08 Apr 2020 06:44:43 +0000
Message-ID: <83896.rc405292690@nixpkgs.nixlore.dev>
In-Reply-To: <83896.rc405156130@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.rc405156130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r405292690
X-GitHub-Login: etu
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

I'm thinking that this must be due to `symlinkJoin` that was introduced in https://github.com/NixOS/nixpkgs/pull/79377.

But the problem became visible now because of the slimmer base.

We also have some weird issue with `nix-shell -p php74`, we get `php74base` in reality. And it can be confirmed by looking into the `$PATH` of the shell, we don't get the `php-with-extensions` derivation that we would expect.
