From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk-wave-cleaner: init at 0.22-01
Date: Mon, 18 Mar 2019 23:24:35 +0000
Message-ID: <57870.rc266679797@nixpkgs.nixlore.dev>
In-Reply-To: <57870.patch.477ce3179001@nixpkgs.nixlore.dev>
References: <57870@nixpkgs.nixlore.dev> <57870.patch.477ce3179001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57870#discussion_r266679797
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gtk-wave-cleaner/default.nix b/pkgs/applications/audio/gtk-wave-cleaner/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ gnumake pkgconfig autoconf automake ];
> +  preConfigure = "autoreconf -i";
> +  configureFlags = stdenv.lib.optional pulseSupport "--enable-pa"
> +                   ++ stdenv.lib.optional (! alsaSupport) "--disable-alsa";
> +  buildInputs = with stdenv.lib; [ 
> +    libsndfile gtk2 fftw
> +  ] ++ optionals pulseSupport [ libpulseaudio pulseaudio pulseaudio.dev ]
> +    ++ optionals alsaSupport [ alsaLib alsaLib.dev ]

```suggestion
    ++ optionals alsaSupport [ alsaLib ]
```
