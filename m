From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Sat, 04 Apr 2020 05:03:17 +0000
Message-ID: <84232.rc403426346@nixpkgs.nixlore.dev>
In-Reply-To: <84232.patch.2b2de30bfcf5@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev> <84232.patch.2b2de30bfcf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#discussion_r403426346
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
> @@ -8,8 +8,9 @@ qtModule {
>    name = "qtmultimedia";
>    qtInputs = [ qtbase qtdeclarative ];
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ gstreamer gst-plugins-base libpulseaudio]
> -    ++ optional (stdenv.isLinux) alsaLib;
> +  buildInputs = [ gstreamer gst-plugins-base libpulseaudio ]
> +    ++ optional (stdenv.isLinux) alsaLib
> +    ++ optional (versionAtLeast qtbase.version "5.14.0") wayland;

```suggestion
    ++ optional (versionAtLeast qtbase.version "5.14.0" && stdenv.isLinux) wayland;
```

I think this should clear up the eval error.
