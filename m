From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion: 3-2017050501 -> 3-2019050101
Date: Fri, 17 Jan 2020 11:33:07 +0000
Message-ID: <77855.rc367893143@nixpkgs.nixlore.dev>
In-Reply-To: <77855.rc367759733@nixpkgs.nixlore.dev>
References: <77855@nixpkgs.nixlore.dev> <77855.rc367759733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77855#discussion_r367893143
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/notion/default.nix b/pkgs/applications/window-managers/notion/default.nix
> @@ -1,45 +1,46 @@
> [...]
> +                  libX11 libXext libSM libXft xlibsWrapper
> +                   libXinerama libXrandr ];
>  
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [makeWrapper xlibsWrapper lua gettext mandoc which libXinerama libXrandr libX11 ] ++ stdenv.lib.optional enableXft libXft;
> +  preConfigure = ''cp ${./system-local-nixos.mk} system-local.mk'';
> +
> +  buildFlags = [ "LUA_DIR=${lua}" "PREFIX=\${out}" ];

Done
