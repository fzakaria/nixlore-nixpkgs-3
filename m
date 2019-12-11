From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Wed, 11 Dec 2019 05:47:51 +0000
Message-ID: <75389.rc356412728@nixpkgs.nixlore.dev>
In-Reply-To: <75389.rc356409150@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.rc356409150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r356412728
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/slim/default.nix b/pkgs/applications/display-managers/slim/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  cmakeFlags = [ "-DUSE_PAM=1" ];
> +
> +  enableParallelBuilding = true;
> +
> +  buildInputs =
> +    [ cmake pkgconfig libjpeg libpng fontconfig freetype
> +      pam dbus
> +      xorg.libX11 xorg.libXext xorg.libXrandr xorg.libXrender xorg.libXmu xorg.libXft makeWrapper

if `makeWrapper` is used it should be in `nativeBuildInputs` as well.
