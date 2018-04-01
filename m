From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Sun, 01 Apr 2018 02:12:13 +0000
Message-ID: <38149.rc178446246@nixpkgs.nixlore.dev>
In-Reply-To: <38149.patch.365640a6f368@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev> <38149.patch.365640a6f368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#discussion_r178446246
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
> @@ -16,31 +16,34 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
>    outputs = [ "out" "dev" ];
>    outputBin = "dev";
>  
>    nativeBuildInputs = [
> -    pkgconfig perl bison flex python gobjectIntrospection makeWrapper
> +    meson ninja pkgconfig gettext bison flex python3 makeWrapper valgrind gtk3 gsl

Why id gtk3 in `nativeBuildInputs`? If it is for tests, could you please add a comment?
