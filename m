From: "gesturbjarkason" <gesturbjarkason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avrgcc: rename to avrgcc-unwrapped; add wrappers
Date: Fri, 12 Oct 2018 19:20:33 +0000
Message-ID: <48278.rc224890769@nixpkgs.nixlore.dev>
In-Reply-To: <48278.patch.b9ec5c34411e@nixpkgs.nixlore.dev>
References: <48278@nixpkgs.nixlore.dev> <48278.patch.b9ec5c34411e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48278#discussion_r224890769
X-GitHub-Login: gesturbjarkason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/avr/gcc/wrapper.nix b/pkgs/development/misc/avr/gcc/wrapper.nix
> @@ -5,13 +5,12 @@ stdenv.mkDerivation rec {
>    version = stdenv.lib.strings.getVersion avrgcc-unwrapped.name;
>    nativeBuildInputs = [ makeWrapper ];
>    buildInputs = [ avrgcc-unwrapped avrlibc ];
> -  builder = writeText "builder.sh" ''
> -    source $stdenv/setup
> -    mkdir -p $out/bin $out/lib
> +  buildCommand = ''
> +    mkdir -p $out/bin $out

The extra `$out` is not needed. (But a bit of extra pedantry never hurts :wink:)
