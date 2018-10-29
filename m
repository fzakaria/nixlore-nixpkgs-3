From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bb: add Darwin compatibility
Date: Mon, 29 Oct 2018 10:54:24 +0000
Message-ID: <49079.rc228878263@nixpkgs.nixlore.dev>
In-Reply-To: <49079.rc228251672@nixpkgs.nixlore.dev>
References: <49079@nixpkgs.nixlore.dev> <49079.rc228251672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49079#discussion_r228878263
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmikmod/default.nix b/pkgs/development/libraries/libmikmod/default.nix
> @@ -11,10 +11,10 @@ in stdenv.mkDerivation rec {
> [...]
>    buildInputs = [ texinfo ]
> -    ++ optionals stdenv.isLinux [ alsaLib libpulseaudio ]
> -    ++ optional stdenv.isDarwin CoreAudio;
> +    ++ optional stdenv.isLinux alsaLib;
>    propagatedBuildInputs =
> -    optional stdenv.isLinux libpulseaudio;
> +    optional stdenv.isLinux libpulseaudio
> +    ++ optional stdenv.isDarwin CoreAudio;

👍 Dropped that commit.
