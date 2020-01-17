From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion: 3-2017050501 -> 3-2019050101
Date: Fri, 17 Jan 2020 12:17:32 +0000
Message-ID: <77855.rc367908341@nixpkgs.nixlore.dev>
In-Reply-To: <77855.patch.87394750e469@nixpkgs.nixlore.dev>
References: <77855@nixpkgs.nixlore.dev> <77855.patch.87394750e469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77855#discussion_r367908341
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/notion/default.nix b/pkgs/applications/window-managers/notion/default.nix
> @@ -1,45 +1,47 @@
> [...]
> +                  libXinerama libXrandr ];
>  
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [makeWrapper xlibsWrapper lua gettext mandoc which libXinerama libXrandr libX11 ] ++ stdenv.lib.optional enableXft libXft;
> +  buildFlags = [ "CC=cc" "LUA_DIR=${lua}" "X11_PREFIX=/no-such-path"
> +                 # A bug in the upstream prevents it to compile
> +                 # when PRELOAD_MODULES is 1.
> +                 "PRELOAD_MODULES=0" ];

I think this can be removed: `PRELOAD_MODULES=0` is already the default.
