From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: Fix packaging.
Date: Mon, 14 Jan 2019 12:11:07 +0000
Message-ID: <53923.rc247469153@nixpkgs.nixlore.dev>
In-Reply-To: <53923.patch.c6ecc653caff@nixpkgs.nixlore.dev>
References: <53923@nixpkgs.nixlore.dev> <53923.patch.c6ecc653caff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53923#discussion_r247469153
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
> @@ -14,6 +20,40 @@ assert ctagsUseFixed -> null != ctags;
> [...]
> +  # The arch tag comes from 'PlatformName' defined here:
> +  # https://github.com/Microsoft/vscode-python/blob/master/src/client/activation/types.ts
> +  archTag =
> +    if stdenv.isLinux && stdenv.isx86_64 then "linux-x64"
> +    else if stdenv.isDarwin then "osx-x64"
> +    else throw "Only x86_64 Linux and Darwin are supported.";
> +
> +  extractNuGet = { name, version, src, ... }:

Why not use https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchnuget/default.nix?
