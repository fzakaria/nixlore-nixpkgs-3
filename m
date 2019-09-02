From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: fix rofi-theme-selector by setting $XDG_DATA_DIRS
Date: Mon, 02 Sep 2019 05:15:13 +0000
Message-ID: <67846.rc319808500@nixpkgs.nixlore.dev>
In-Reply-To: <67846.rc319751202@nixpkgs.nixlore.dev>
References: <67846@nixpkgs.nixlore.dev> <67846.rc319751202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67846#discussion_r319808500
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
> @@ -19,11 +19,16 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ autoreconfHook pkgconfig makeWrapper ];
>    buildInputs = [ libxkbcommon pango cairo git bison flex librsvg check
>      libstartup_notification libxcb xcbutil xcbutilwm xcbutilxrm which
>    ];
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/rofi-theme-selector \
> +      --set XDG_DATA_DIRS $out/share

:+1: This should be `--prefix`, It's very likely it discovers themes from `XDG_DATA_DIRS` so it won't be able to access others outside the package.
