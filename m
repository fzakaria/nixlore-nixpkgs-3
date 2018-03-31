From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Sat, 31 Mar 2018 14:50:00 +0000
Message-ID: <38149.rc178433584@nixpkgs.nixlore.dev>
In-Reply-To: <38149.patch.365640a6f368@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev> <38149.patch.365640a6f368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#discussion_r178433584
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
> @@ -16,31 +16,34 @@ stdenv.mkDerivation rec {
> [...]
> +    meson ninja pkgconfig gettext bison flex python3 makeWrapper valgrind gtk3 gsl
>    ];
> -  buildInputs = stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.CoreServices;
> +  buildInputs = [ libcap libunwind ] ++ stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.CoreServices;
>  
>    propagatedBuildInputs = [ glib ];
>  
>    enableParallelBuilding = true;

This can be removed as well, meson does this by default.
