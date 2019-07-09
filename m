From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: 2.10.0 -> 2.10.1
Date: Tue, 09 Jul 2019 14:57:41 +0000
Message-ID: <64513.rc301634057@nixpkgs.nixlore.dev>
In-Reply-To: <64513.patch.f3381b53e1b3@nixpkgs.nixlore.dev>
References: <64513@nixpkgs.nixlore.dev> <64513.patch.f3381b53e1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64513#discussion_r301634057
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
> @@ -32,20 +32,20 @@ in stdenv.mkDerivation rec {
> [...]
>      # FreeType requires GNU Make, which is not part of stdenv on FreeBSD.
>      ++ optional (!stdenv.isLinux) gnumake;
>  
>    patches =
> -    [ ./enable-table-validation.patch
> -    ] ++
> -    optional useEncumberedCode ./enable-subpixel-rendering.patch;
> +    [ ./enable-table-validation.patch ] ++

If we are going to reformat this section, I would prefer that we conform to typical formatting for Nixpkgs here, i.e. keeping `optional` (on the next line) indented past `patches` above, and moving `++` onto the next line, ahead of `optional`.
