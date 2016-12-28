From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android-studio: 2.1.3 -> 2.2.3
Date: Wed, 28 Dec 2016 12:25:35 +0000
Message-ID: <21040.rc94027121@nixpkgs.nixlore.dev>
In-Reply-To: <21040.patch.9fc7edc08031@nixpkgs.nixlore.dev>
References: <21040@nixpkgs.nixlore.dev> <21040.patch.9fc7edc08031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21040#discussion_r94027121
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
> @@ -75,11 +81,23 @@ let
> [...]
>          libpulseaudio
>          libX11
> +        libXext
> +        libXrender
> +        libXtst
> +        libXi
> +        freetype
> +        fontconfig

These libraries aren't "For Android emulator", they are needed during startup and should be marked as such.
(I'm doing that in https://github.com/NixOS/nixpkgs/pull/21462.)
