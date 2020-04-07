From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Tue, 07 Apr 2020 22:43:05 +0000
Message-ID: <83896.rc405156130@nixpkgs.nixlore.dev>
In-Reply-To: <83896.patch.ca8b8a26e9b2@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.patch.ca8b8a26e9b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r405156130
X-GitHub-Login: flokli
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

@etu It seems this currently causes the phpBase  to be considered (and used) when patching shebangs in CLI tools - see `${arcanist}/bin/arcanist --help`.
