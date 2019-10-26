From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MythTV 29.1 -> 30.0
Date: Sat, 26 Oct 2019 08:48:25 +0000
Message-ID: <71002.rc339292638@nixpkgs.nixlore.dev>
In-Reply-To: <71002.patch.6298195be6af@nixpkgs.nixlore.dev>
References: <71002@nixpkgs.nixlore.dev> <71002.patch.6298195be6af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71002#discussion_r339292638
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mythtv/default.nix b/pkgs/applications/video/mythtv/default.nix
> @@ -1,40 +1,38 @@
> [...]
> +    perl libsamplerate libbluray lzo alsaLib libpulseaudio fftwSinglePrec libX11 libXv libXrandr libXvMC
>      libXmu libXinerama libXxf86vm libXmu libuuid taglib exiv2
> -  ];
> +  ] ++ stdenv.lib.optional enable-xnvctrl libXNVCtrl;
>    nativeBuildInputs = [ pkgconfig which yasm libtool autoconf automake file ];
>  
> -  configureFlags = [ "--dvb-path=${linuxHeaders}/include" ];
> +  configureFlags = [ "--dvb-path=${linuxHeaders}/include" ] ++ stdenv.lib.optionals (!enable-xnvctrl) [  "--disable-xnvctrl" ];

```suggestion
  configureFlags =
    [ "--dvb-path=${linuxHeaders}/include" ]
    ++ stdenv.lib.optionals (!enable-xnvctrl) [  "--disable-xnvctrl" ];
```
