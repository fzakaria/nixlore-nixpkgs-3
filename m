From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: wayland support
Date: Wed, 01 Nov 2017 06:37:21 +0000
Message-ID: <30827.rc148190878@nixpkgs.nixlore.dev>
In-Reply-To: <30827.rc148145060@nixpkgs.nixlore.dev>
References: <30827@nixpkgs.nixlore.dev> <30827.rc148145060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30827#discussion_r148190878
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
> @@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
>  
>    # Since `libpulse*.la' contain `-lgdbm', PulseAudio must be propagated.
>    propagatedBuildInputs = lib.optionals x11Support [ libICE libXi libXScrnSaver libXcursor libXinerama libXext libXrandr libXxf86vm ] ++
> +    lib.optional waylandSupport [ wayland wayland-protocols libxkbcommon.dev ] ++

@dezgeg Indeed, thank you!
