From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: Fix packaging.
Date: Mon, 14 Jan 2019 12:23:08 +0000
Message-ID: <53923.rc247472491@nixpkgs.nixlore.dev>
In-Reply-To: <53923.patch.c6ecc653caff@nixpkgs.nixlore.dev>
References: <53923@nixpkgs.nixlore.dev> <53923.patch.c6ecc653caff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53923#discussion_r247472491
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
> @@ -24,6 +64,25 @@ vscode-utils.buildVscodeMarketplaceExtension {
>      sha256 = "1cf3yll2hfililcwq6avscgi35caccv8m8fdsvzqdfrggn5h41h4";
>    };
>  
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ languageServer icu openssl ];
> +  dontPatchELF = true;
> +
> +  buildPhase = ''

I would prefer if this phase happened in the python language server derivation.
Also I think it makes more sense for the installation here to be in the `installPhase` and the patching and wrapping to happen at `postFixup`.
