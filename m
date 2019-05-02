From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bemenu: init at 0.1.0
Date: Thu, 02 May 2019 00:21:31 +0000
Message-ID: <60661.rc280261242@nixpkgs.nixlore.dev>
In-Reply-To: <60661.patch.ed971d0d90bc@nixpkgs.nixlore.dev>
References: <60661@nixpkgs.nixlore.dev> <60661.patch.ed971d0d90bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60661#discussion_r280261242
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

Seems to build fine without the xorg dependencies for me though someone else should probably check this as I'm not actually running X (it does claim to be building the x11 backend though)
