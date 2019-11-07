From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion: 3-2019050101 -> 4.0.0
Date: Thu, 07 Nov 2019 09:50:28 +0000
Message-ID: <70610.rc343560073@nixpkgs.nixlore.dev>
In-Reply-To: <70610.patch.c0ef7406f124@nixpkgs.nixlore.dev>
References: <70610@nixpkgs.nixlore.dev> <70610.patch.c0ef7406f124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70610#discussion_r343560073
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/notion/default.nix b/pkgs/applications/window-managers/notion/default.nix
> @@ -1,39 +1,32 @@
> [...]
> -  postPatch = ''
> -    substituteInPlace system-autodetect.mk --replace '#PRELOAD_MODULES=1' 'PRELOAD_MODULES=1'
> -    substituteInPlace man/Makefile --replace "nroff -man -Tlatin1" "${mandoc}/bin/mandoc -T man"
> -  '';
> -
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [makeWrapper xlibsWrapper lua gettext mandoc which libXinerama libXrandr libX11 ] ++ stdenv.lib.optional enableXft libXft;
> +  buildInputs = [makeWrapper xlibsWrapper lua gettext mandoc which libXinerama libXrandr libX11 readline groff] ++ stdenv.lib.optional enableXft libXft;

Is `groff` needed at runtime? Otherwise please add it to `nativeBuildInputs`.
