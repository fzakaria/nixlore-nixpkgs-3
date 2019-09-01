From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RFC: Emacs 27 derivation
Date: Sun, 01 Sep 2019 13:54:45 +0000
Message-ID: <65300.rc319761096@nixpkgs.nixlore.dev>
In-Reply-To: <65300.patch.54b7a5490105@nixpkgs.nixlore.dev>
References: <65300@nixpkgs.nixlore.dev> <65300.patch.54b7a5490105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65300#discussion_r319761096
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/head.nix b/pkgs/applications/editors/emacs/head.nix
> @@ -0,0 +1,160 @@
> [...]
> +  CFLAGS = "-DMAC_OS_X_VERSION_MAX_ALLOWED=101200";
> +
> +  nativeBuildInputs = [ pkgconfig ]
> +    ++ lib.optionals srcRepo [ autoconf automake texinfo ]
> +    ++ lib.optional (withX && (withGTK3 || withXwidgets)) wrapGAppsHook;
> +
> +  buildInputs =
> +    [ ncurses gconf libxml2 gnutls alsaLib acl gpm gettext ]

Based off of the `NEWS` file, it looks like `gmp` and `jansson` should be added to `buildInputs`.
- `gmp`: The build now requires `gmp`, but will fallback to using the included `minigmp` if it's not available. I'm thinking it would be better to use `gmp` from nixpkgs.
- `jansson`: Emacs now uses `jansson` by default if it's available, for faster JSON parsing.
