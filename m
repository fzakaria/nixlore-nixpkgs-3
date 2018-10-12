From: "gesturbjarkason" <gesturbjarkason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avrgcc: rename to avrgcc-unwrapped; add wrappers
Date: Fri, 12 Oct 2018 18:39:23 +0000
Message-ID: <48278.rc224880473@nixpkgs.nixlore.dev>
In-Reply-To: <48278.patch.b9ec5c34411e@nixpkgs.nixlore.dev>
References: <48278@nixpkgs.nixlore.dev> <48278.patch.b9ec5c34411e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48278#discussion_r224880473
X-GitHub-Login: gesturbjarkason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/avr/gcc/wrapper.nix b/pkgs/development/misc/avr/gcc/wrapper.nix
> @@ -0,0 +1,21 @@
> +# Setup paths needed by avrgcc-unwrapped
> +{ stdenv, writeText, makeWrapper, avrgcc-unwrapped, avrlibc }:
> +stdenv.mkDerivation rec {
> +  name = "avr-gcc-wrapper-${version}";
> +  version = stdenv.lib.strings.getVersion avrgcc-unwrapped.name;
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ avrgcc-unwrapped avrlibc ];
> +  builder = writeText "builder.sh" ''

This can be simplified by using `buildCommand` (see https://github.com/NixOS/nixpkgs/issues/48205#issuecomment-429419972)
