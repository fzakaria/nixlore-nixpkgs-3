From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: 1.7.8.4 -> 1.8.1
Date: Sat, 16 Nov 2019 12:51:50 +0000
Message-ID: <73275.rc347090404@nixpkgs.nixlore.dev>
In-Reply-To: <73275.patch.677f7f5db426@nixpkgs.nixlore.dev>
References: <73275@nixpkgs.nixlore.dev> <73275.patch.677f7f5db426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73275#discussion_r347090404
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/default.nix b/pkgs/misc/emulators/retroarch/default.nix
> @@ -43,11 +45,13 @@ in stdenv.mkDerivation rec {
> [...]
> -                ++ optionals stdenv.isLinux [ alsaLib libpulseaudio libv4l libX11
> -                                              libXdmcp libXext libXxf86vm udev ];
> +                ++ optionals stdenv.isLinux [ alsaLib libdrm libpulseaudio libv4l libX11
> +                                              libXdmcp libXext libXxf86vm mesa udev ];
>  
>    enableParallelBuilding = true;
>  
> +  configureFlags = if stdenv.isLinux then [ "--enable-kms" ] else "";

@kolbycrouch for future reference please use `lib.optional` or `lib.optional`, as in:
```
configureFlags = lib.optional stdenv.isLinux "'-enable-kms";
```
or
```
configureFlags = lib.optionals stdenv.isLinux [ "--enable-kms" ];
```
