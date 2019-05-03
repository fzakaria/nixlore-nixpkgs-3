From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bemenu: init at 0.1.0
Date: Fri, 03 May 2019 11:30:15 +0000
Message-ID: <60661.c489065477@nixpkgs.nixlore.dev>
In-Reply-To: <60661@nixpkgs.nixlore.dev>
References: <60661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60661#issuecomment-489065477
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexaice Yeah, I know you can build with less dependencies, however you
get some warnings during build for missing libraries so I decided to be in
the safe side.

On Fri, May 3, 2019, 04:45 alexarice <notifications@github.com> wrote:

> *@alexarice* commented on this pull request.
> ------------------------------
>
> In pkgs/applications/misc/bemenu/default.nix
> <https://github.com/NixOS/nixpkgs/pull/60661#discussion_r280685490>:
>
> > +    sha256 = "11h55m9dx6ai12pqij52ydjm36dvrcc856pa834njihrp626pl4w";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig pcre ];
> +
> +  buildInputs = with stdenv.lib; [
> +    cairo
> +    fribidi
> +    harfbuzz
> +    libxkbcommon
> +    pango
> +  ] ++ optionals ncursesSupport [ ncurses ]
> +    ++ optionals waylandSupport [ wayland ]
> +    ++ optionals x11Support [
> +      xlibs.libX11 xlibs.libXinerama xlibs.libXft
> +      xorg.libXdmcp xorg.libpthreadstubs xorg.libxcb
>
> I'm still not being clear, I can remove the dependencies starting with
> xorg from the nix file and build it with x11 support
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/60661#discussion_r280685490>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAGOEN5IPJLQWTHRC63C4YDPTPUQFANCNFSM4HJVXEGA>
> .
>
