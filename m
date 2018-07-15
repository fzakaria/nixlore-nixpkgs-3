From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Synergy building on macOS
Date: Sun, 15 Jul 2018 17:08:32 +0000
Message-ID: <43523.rc202548330@nixpkgs.nixlore.dev>
In-Reply-To: <43523.rc202547322@nixpkgs.nixlore.dev>
References: <43523@nixpkgs.nixlore.dev> <43523.rc202547322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43523#discussion_r202548330
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -38,15 +52,19 @@ stdenv.mkDerivation rec {
> [...]
> -  + optionalString stdenv.isLinux ''
> +  + lib.optionalString stdenv.isLinux ''
>      sed -i -e '/HAVE_X11_EXTENSIONS_XRANDR_H/c \
>        set(HAVE_X11_EXTENSIONS_XRANDR_H true)
>      ' CMakeLists.txt
>    '';
>  
> +  cmakeFlags = lib.optionals stdenv.isDarwin [ "-DOSX_TARGET_MAJOR=10" "-DOSX_TARGET_MINOR=7" ];

Synergy's CMakeLists.txt expects these variables, and doesn't infer from `MACOSX_DEPLOYMENT_TARGET`.
