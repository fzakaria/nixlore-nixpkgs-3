From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bemenu: init at 0.1.0
Date: Fri, 03 May 2019 07:44:59 +0000
Message-ID: <60661.rc280685490@nixpkgs.nixlore.dev>
In-Reply-To: <60661.rc280261242@nixpkgs.nixlore.dev>
References: <60661@nixpkgs.nixlore.dev> <60661.rc280261242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60661#discussion_r280685490
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bemenu/default.nix b/pkgs/applications/misc/bemenu/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    harfbuzz
> +    libxkbcommon
> +    pango
> +  ] ++ optionals ncursesSupport [ ncurses ]
> +    ++ optionals waylandSupport [ wayland ]
> +    ++ optionals x11Support [
> +      xlibs.libX11 xlibs.libXinerama xlibs.libXft
> +      xorg.libXdmcp xorg.libpthreadstubs xorg.libxcb

I'm still not being clear, I can remove the dependencies starting with xorg from the nix file and build it with x11 support
