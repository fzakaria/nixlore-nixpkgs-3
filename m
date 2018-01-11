From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pngpp: darwin support
Date: Thu, 11 Jan 2018 22:18:59 +0000
Message-ID: <33756.rc161092238@nixpkgs.nixlore.dev>
In-Reply-To: <33756.patch.ed559bf5d31e@nixpkgs.nixlore.dev>
References: <33756@nixpkgs.nixlore.dev> <33756.patch.ed559bf5d31e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33756#discussion_r161092238
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/png++/default.nix b/pkgs/development/libraries/png++/default.nix
> @@ -21,21 +21,25 @@ stdenv.mkDerivation rec {
> [...]
>    propagatedBuildInputs = [ libpng ];
>  
> -  makeFlags = [ "PREFIX=\${out}" ]
> -    ++ stdenv.lib.optional docSupport "docs";
> +  preConfigure = stdenv.lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace error.hpp --replace "#if (_POSIX_C_SOURCE >= 200112L || _XOPEN_SOURCE >= 600) && !_GNU_SOURCE" "#if (__clang__ || _POSIX_C_SOURCE >= 200112L || _XOPEN_SOURCE >= 600) && !_GNU_SOURCE"
> +  '' + ''
> +    sed "s|\(PNGPP := .\)|PREFIX := ''${out}\n\\1|" -i Makefile

makeFlags are quoted, did you try this? `makeFlags = [ "PREFIX=$(out)" ];`
