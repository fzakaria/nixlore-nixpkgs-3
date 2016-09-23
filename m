From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: qt5 development tools are not found
Date: Fri, 23 Sep 2016 11:52:03 +0000
Message-ID: <18871.rc80229866@nixpkgs.nixlore.dev>
In-Reply-To: <18871.patch.d18a8f9cf2fb@nixpkgs.nixlore.dev>
References: <18871@nixpkgs.nixlore.dev> <18871.patch.d18a8f9cf2fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18871#discussion_r80229866
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
>      expat
>      file xdg_utils boost libebml zlib
>      libmatroska libogg libvorbis flac
> -    (optional withGUI qt5.qtbase)
> +    (optional withGUI qt5.qtbase.dev)
>    ];

Actually you should just move it outside the list, like:

```
] ++ optional withGUI qt5.qtbase;
```

...because now you have a one-element list containing qt5.qtbase in buildInputs, which confuses mkDerivation.
