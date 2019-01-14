From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: Fix packaging.
Date: Mon, 14 Jan 2019 04:21:12 +0000
Message-ID: <53923.rc247382868@nixpkgs.nixlore.dev>
In-Reply-To: <53923.patch.c6ecc653caff@nixpkgs.nixlore.dev>
References: <53923@nixpkgs.nixlore.dev> <53923.patch.c6ecc653caff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53923#discussion_r247382868
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
> @@ -14,6 +20,40 @@ assert ctagsUseFixed -> null != ctags;
> [...]
> +      installPhase = ''
> +        mkdir -p "$out"
> +        chmod -R +w .
> +        find . -mindepth 1 -maxdepth 1 | xargs cp -a -t "$out"
> +      '';
> +    };
> +
> +  languageServer = extractNuGet rec {

Are other packages going to want to use this language server? Should it be packaged separately?
