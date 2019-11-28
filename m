From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: fix a segfault when changing profile picture
Date: Thu, 28 Nov 2019 14:35:36 +0000
Message-ID: <74472.rc351812528@nixpkgs.nixlore.dev>
In-Reply-To: <74472.patch.5a465b0b1446@nixpkgs.nixlore.dev>
References: <74472@nixpkgs.nixlore.dev> <74472.patch.5a465b0b1446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74472#discussion_r351812528
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
> @@ -67,39 +60,34 @@ let
> [...]
> -    rpath = stdenv.lib.makeLibraryPath [
> -      alsaLib at-spi2-atk atk cairo cups dbus expat fontconfig freetype
> -      gdk-pixbuf glib gtk3 hunspell libX11 libXScrnSaver libXcomposite
> -      libXcursor libXdamage libXext libXfixes libXi libXrandr libXrender
> -      libXtst libnotify libuuid nspr nss pango pciutils pulseaudio
> -      stdenv.cc.cc udev xdg_utils xorg.libxcb
> -    ];
> +    buildInputs = atomEnv.packages ;

```suggestion
    buildInputs = atomEnv.packages;
```
